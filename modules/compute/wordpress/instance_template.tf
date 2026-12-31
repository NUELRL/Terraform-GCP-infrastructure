resource "google_compute_instance_template" "wordpress_template" {
  name_prefix  = "${var.resource_prefix}-wordpress-template-"
  machine_type = "e2-micro"

  tags = [
    "${var.resource_prefix}-wordpress",
    "${var.resource_prefix}-private-ssh"
  ]

  lifecycle {
    create_before_destroy = true
  }

  disk {
    source_image = var.source_image
    auto_delete  = true
    boot         = true
    disk_size_gb = 10
    disk_type    = "pd-balanced"
  }

  network_interface {
    subnetwork = var.subnetwork
  }

  metadata = {
    ssh-keys = "${var.ssh_user}:${file(var.ssh_public_key_path)}"
  }

  metadata_startup_script = <<-EOF
    #!/bin/bash
    set -eux

    apt-get update

    DEBIAN_FRONTEND=noninteractive apt-get install -y \
      apache2 \
      php \
      libapache2-mod-php \
      php-mysql \
      php-curl \
      php-gd \
      php-mbstring \
      php-xml \
      php-zip \
      php-intl \
      curl \
      tar

    systemctl enable apache2
    systemctl start apache2

    curl -fsSL https://wordpress.org/latest.tar.gz -o /tmp/wordpress.tar.gz

    tar -xzf /tmp/wordpress.tar.gz \
      --strip-components=1 \
      -C /var/www/html

    chown -R www-data:www-data /var/www/html

    a2enmod rewrite
    systemctl restart apache2

    echo "healthy" > /var/www/html/health
  EOF
}


