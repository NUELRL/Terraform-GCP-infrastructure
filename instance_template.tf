resource "google_compute_instance_template" "app_template" {
  name_prefix  = "nexus-app-template-"
  machine_type = "e2-micro"

  tags = ["nexus-app"]

  lifecycle {
    create_before_destroy = true
  }
  disk {
    source_image = "debian-cloud/debian-12"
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
    apt-get update
    apt-get install -y nginx
    systemctl enable nginx
    systemctl start nginx

    echo "<h1>Nexus Application Server</h1>" > /var/www/html/index.html
  EOF
}