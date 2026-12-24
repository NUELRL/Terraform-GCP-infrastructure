resource "google_compute_firewall" "tooling_health_check" {
  name      = "nexus-allow-tooling-health-check"
  network   = google_compute_network.nexus_vpc.name
  direction = "INGRESS"

  source_ranges = [
    "35.191.0.0/16",
    "130.211.0.0/22"
  ]

  target_tags = ["nexus-tooling"]

  allow {
    protocol = "tcp"
    ports    = ["80"]
  }
}

resource "google_compute_firewall" "tooling_proxy" {
  name      = "nexus-allow-tooling-proxy"
  network   = google_compute_network.nexus_vpc.name
  direction = "INGRESS"

  source_ranges = ["10.20.8.0/23"]
  target_tags   = ["nexus-tooling"]

  allow {
    protocol = "tcp"
    ports    = ["80"]
  }
}

resource "google_compute_firewall" "tooling_ssh_from_bastion" {
  name      = "nexus-allow-tooling-ssh-from-bastion"
  network   = google_compute_network.nexus_vpc.name
  direction = "INGRESS"

  source_tags = ["nexus-bastion"]
  target_tags = ["nexus-tooling"]

  allow {
    protocol = "tcp"
    ports    = ["22"]
  }
}
