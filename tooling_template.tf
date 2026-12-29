resource "google_compute_instance_template" "tooling_template" {
  name_prefix  = "nexus-tooling-template-"
  machine_type = "e2-micro"

  tags = [
    "nexus-tooling",
    "nexus-private-ssh"
  ]

  lifecycle {
    create_before_destroy = true
  }

  disk {
    source_image = lookup(local.instance_images, "tooling", "debian-cloud/debian-13")
    auto_delete  = true
    boot         = true
    disk_size_gb = 10
    disk_type    = "pd-standard"
  }

  network_interface {
    subnetwork = google_compute_subnetwork.subnets[2].id
  }

  metadata = {
    ssh-keys = "${var.ssh_user}:${file(var.ssh_public_key_path)}"
  }

  metadata_startup_script = <<-EOF
    #!/bin/bash
    set -Eeuo pipefail

    LOG_FILE="/var/log/nexus-tooling-setup.log"
    exec > >(tee -a "$LOG_FILE") 2>&1

    echo "===== NEXUS TOOLING SETUP STARTED ====="

    REPO_URL="https://github.com/NUELRL/tooling.git"
    APP_DIR="/opt/tooling"
    WEB_ROOT="/var/www/html"

    DB_HOST="${google_sql_database_instance.tooling_mysql.public_ip_address}"
    DB_NAME="tooling"
    DB_USER="tooling_app"
    DB_PASSWORD="$(printf '%s' '${base64encode(var.db_password)}' | base64 -d)"
    DB_PORT="3306"

    export DEBIAN_FRONTEND=noninteractive

    echo "Installing dependencies..."

    apt-get update

    apt-get install -y \
      apache2 \
      git \
      php \
      libapache2-mod-php \
      php-mysql \
      php-cli \
      python3 \
      rsync

    echo "Downloading Tooling application..."

    if [ ! -d "$APP_DIR/.git" ]; then
      git clone --depth 1 "$REPO_URL" "$APP_DIR"
    else
      git -C "$APP_DIR" pull --ff-only
    fi

    echo "Deploying application files..."

    mkdir -p "$WEB_ROOT"
    rsync -a --delete "$APP_DIR/html/" "$WEB_ROOT/"

    echo "Configuring Cloud SQL connection..."

    export DB_HOST DB_NAME DB_USER DB_PASSWORD DB_PORT

    python3 <<'PYTHON'
import os
from pathlib import Path

file = Path("/var/www/html/functions.php")

if not file.exists():
    raise SystemExit("functions.php not found. Deployment aborted.")

content = file.read_text()

old = "$db = mysqli_connect('mysql.tooling.svc.cluster.local', 'admin', 'admin', 'tooling');"

host = os.environ["DB_HOST"]
name = os.environ["DB_NAME"]
user = os.environ["DB_USER"]
password = os.environ["DB_PASSWORD"]
port = os.environ["DB_PORT"]

def php_string(value):
    return "'" + value.replace("\\", "\\\\").replace("'", "\\'") + "'"

new = f"""
// Cloud SQL connection configured by startup script
$db = mysqli_init();

if (!mysqli_real_connect(
    $db,
    {php_string(host)},
    {php_string(user)},
    {php_string(password)},
    {php_string(name)},
    {port}
)) {{
    error_log("Cloud SQL connection failed: " . mysqli_connect_error());
    exit("Database connection failed.");
}}

mysqli_set_charset($db, "utf8mb4");
"""

if old in content:
    content = content.replace(old, new.strip(), 1)
elif "// Cloud SQL connection configured by startup script" not in content:
    raise SystemExit("Original database connection not found. Aborting.")

file.write_text(content)
PYTHON

    unset DB_PASSWORD

    echo "Configuring Apache..."

    cat > /etc/apache2/sites-available/tooling.conf <<'APACHE'
    <VirtualHost *:80>
        ServerName tooling.nuelrl.site
        DocumentRoot /var/www/html

        <Directory /var/www/html>
            Options FollowSymLinks
            AllowOverride All
            Require all granted
        </Directory>

        ErrorLog $${APACHE_LOG_DIR}/tooling-error.log
        CustomLog $${APACHE_LOG_DIR}/tooling-access.log combined
    </VirtualHost>
APACHE

    a2enmod rewrite
    a2dissite 000-default.conf || true
    a2ensite tooling.conf

    chown -R www-data:www-data "$WEB_ROOT"

    echo "healthy" > "$WEB_ROOT/health"

    apache2ctl configtest

    systemctl enable apache2
    systemctl restart apache2

    echo "===== NEXUS TOOLING SETUP COMPLETED ====="
  EOF
}