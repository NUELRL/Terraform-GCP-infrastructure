resource "google_compute_firewall" "wordpress_health_check" {
  name      = "nexus-allow-wordpress-health-check"
  network   = google_compute_network.nexus_vpc.name
  direction = "INGRESS"

  source_ranges = [
    "35.191.0.0/16",
    "130.211.0.0/22"
  ]

  target_tags = ["nexus-wordpress"]

  allow {
    protocol = "tcp"
    ports    = ["80"]
  }
}

resource "google_compute_firewall" "wordpress_proxy" {
  name      = "nexus-allow-wordpress-proxy"
  network   = google_compute_network.nexus_vpc.name
  direction = "INGRESS"

  source_ranges = ["10.20.8.0/23"]
  target_tags   = ["nexus-wordpress"]

  allow {
    protocol = "tcp"
    ports    = ["80"]
  }
}

resource "google_compute_firewall" "wordpress_ssh_from_bastion" {
  name      = "nexus-allow-wordpress-ssh-from-bastion"
  network   = google_compute_network.nexus_vpc.name
  direction = "INGRESS"

  source_tags = ["nexus-bastion"]
  target_tags = ["nexus-wordpress"]

  allow {
    protocol = "tcp"
    ports    = ["22"]
  }
}
