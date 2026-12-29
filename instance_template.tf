resource "google_compute_instance_template" "app_template" {
  name_prefix  = "nexus-app-template-"
  machine_type = "e2-micro"

  tags = ["nexus-app"]

  lifecycle {
    create_before_destroy = true
  }

  disk {
    source_image = lookup(local.instance_images, "app", "debian-cloud/debian-12")
    auto_delete  = true
    boot         = true

    disk_size_gb = 10
    disk_type    = "pd-balanced"
  }

  network_interface {
    subnetwork = google_compute_subnetwork.subnets[2].id
  }

  metadata = {
    ssh-keys = "${var.ssh_user}:${file(var.ssh_public_key_path)}"
  }

  metadata_startup_script = <<-EOF
    #!/bin/bash
    set -e

    apt-get update
    apt-get install -y nginx

    cat > /etc/nginx/sites-available/default <<'NGINX'
    # WordPress website
    server {
        listen 80 default_server;
        listen [::]:80 default_server;

        server_name nuelrl.site www.nuelrl.site;

        location = /health {
            default_type text/plain;
            return 200 "healthy";
        }

        location / {
            proxy_pass http://10.20.3.9;
            proxy_http_version 1.1;

            proxy_set_header Host $host;
            proxy_set_header X-Real-IP $remote_addr;
            proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
            proxy_set_header X-Forwarded-Proto $scheme;

            proxy_connect_timeout 10s;
            proxy_read_timeout 60s;
        }
    }

    # Tooling application
    server {
        listen 80;
        listen [::]:80;

        server_name tooling.nuelrl.site;

        location = /health {
            default_type text/plain;
            return 200 "healthy";
        }

        location / {
            proxy_pass http://10.20.3.10;
            proxy_http_version 1.1;

            proxy_set_header Host $host;
            proxy_set_header X-Real-IP $remote_addr;
            proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
            proxy_set_header X-Forwarded-Proto $scheme;

            proxy_connect_timeout 10s;
            proxy_read_timeout 60s;
        }
    }
    NGINX

    nginx -t
    systemctl enable nginx
    systemctl restart nginx
  EOF
}