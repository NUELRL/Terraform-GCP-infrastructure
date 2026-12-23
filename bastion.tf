resource "google_compute_instance" "bastion" {
  name         = "nexus-bastion-a"
  machine_type = "e2-micro"
  zone         = "africa-south1-a"

  tags = ["nexus-bastion"]

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-12"
      size  = 10
      type  = "pd-balanced"
    }
  }

  network_interface {
    subnetwork = google_compute_subnetwork.subnets[0].id

    access_config {
      // Assign an ephemeral external IP
    }
  }

  metadata = {
    ssh-keys = "${var.ssh_user}:${file(var.ssh_public_key_path)}"
  }
}