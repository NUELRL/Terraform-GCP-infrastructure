resource "google_compute_instance" "bastion" {
  count        = var.create_bastion ? 1 : 0
  name         = "${var.resource_prefix}-bastion-a"
  machine_type = "e2-micro"
  zone         = var.zone
  project      = var.project_id

  tags = ["${var.resource_prefix}-bastion"]

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-12"
      size  = 10
      type  = "pd-balanced"
    }
  }

  network_interface {
    subnetwork = var.subnetwork

    access_config {
      // Assign an ephemeral external IP
    }
  }

  metadata = {
    ssh-keys = "${var.ssh_user}:${file(var.ssh_public_key_path)}"
  }
}

