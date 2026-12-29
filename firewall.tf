# Allow SSH access from the administrator source CIDR to the bastion host
resource "google_compute_firewall" "allow_bastion_ssh" {
  name      = "nexus-allow-bastion-ssh"
  network   = google_compute_network.nexus_vpc.name
  direction = "INGRESS"
  priority  = 1000

  # Source and target network tags
  source_ranges = [var.admin_source_cidr]
  target_tags   = ["nexus-bastion"]

  # Permit SSH traffic
  allow {
    protocol = "tcp"
    ports    = ["22"]
  }
}

# Allow SSH access from the bastion host to application instances
resource "google_compute_firewall" "allow_internal_ssh" {
  name      = "nexus-allow-internal-ssh"
  network   = google_compute_network.nexus_vpc.name
  direction = "INGRESS"
  priority  = 1000

  # Source and target network tags
  source_tags = ["nexus-bastion"]
  target_tags = ["nexus-app"]

  # Permit SSH traffic
  allow {
    protocol = "tcp"
    ports    = ["22"]
  }
}
resource "google_compute_firewall" "allow_internal_http" {
  name      = "nexus-allow-internal-http"
  network   = google_compute_network.nexus_vpc.name
  direction = "INGRESS"
  priority  = 1000

  source_ranges = ["10.20.0.0/16"]
  target_tags   = ["nexus-app"]

  allow {
    protocol = "tcp"
    ports    = ["80"]
  }
}

resource "google_compute_firewall" "allow_health_check" {
  name      = "nexus-allow-health-check"
  network   = google_compute_network.nexus_vpc.name
  direction = "INGRESS"
  priority  = 1000

  source_ranges = [
    "35.191.0.0/16",
    "130.211.0.0/22"
  ]

  target_tags = ["nexus-app"]

  dynamic "allow" {
    for_each = local.app_internal_http_rules

    content {
      protocol = allow.value.protocol
      ports    = allow.value.ports
    }
  }
}