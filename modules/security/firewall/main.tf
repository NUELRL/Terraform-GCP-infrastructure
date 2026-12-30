locals {
  app_internal_http_rules = [
    {
      protocol = "tcp"
      ports    = ["80"]
    }
  ]
}

# Bastion SSH access
resource "google_compute_firewall" "allow_bastion_ssh" {
  name      = "nexus-allow-bastion-ssh"
  network   = var.network_name
  direction = "INGRESS"
  priority  = 1000

  source_ranges = [var.admin_source_cidr]
  target_tags   = ["nexus-bastion"]

  allow {
    protocol = "tcp"
    ports    = ["22"]
  }
}

# App SSH from Bastion
resource "google_compute_firewall" "allow_internal_ssh" {
  name      = "nexus-allow-internal-ssh"
  network   = var.network_name
  direction = "INGRESS"
  priority  = 1000

  source_tags = ["nexus-bastion"]
  target_tags = ["nexus-app"]

  allow {
    protocol = "tcp"
    ports    = ["22"]
  }
}

# Internal App HTTP
resource "google_compute_firewall" "allow_internal_http" {
  name      = "nexus-allow-internal-http"
  network   = var.network_name
  direction = "INGRESS"
  priority  = 1000

  source_ranges = ["10.20.0.0/16"]
  target_tags   = ["nexus-app"]

  allow {
    protocol = "tcp"
    ports    = ["80"]
  }
}

# App health checks using a dynamic block
resource "google_compute_firewall" "allow_health_check" {
  name      = "nexus-allow-health-check"
  network   = var.network_name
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

# Tooling health checks
resource "google_compute_firewall" "tooling_health_check" {
  name      = "nexus-allow-tooling-health-check"
  network   = var.network_name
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

# Tooling proxy access
resource "google_compute_firewall" "tooling_proxy" {
  name      = "nexus-allow-tooling-proxy"
  network   = var.network_name
  direction = "INGRESS"

  source_ranges = ["10.20.8.0/23"]
  target_tags   = ["nexus-tooling"]

  allow {
    protocol = "tcp"
    ports    = ["80"]
  }
}

# Tooling SSH from Bastion
resource "google_compute_firewall" "tooling_ssh_from_bastion" {
  name      = "nexus-allow-tooling-ssh-from-bastion"
  network   = var.network_name
  direction = "INGRESS"

  source_tags = ["nexus-bastion"]
  target_tags = ["nexus-tooling"]

  allow {
    protocol = "tcp"
    ports    = ["22"]
  }
}

# WordPress health checks
resource "google_compute_firewall" "wordpress_health_check" {
  name      = "nexus-allow-wordpress-health-check"
  network   = var.network_name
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

# WordPress proxy access
resource "google_compute_firewall" "wordpress_proxy" {
  name      = "nexus-allow-wordpress-proxy"
  network   = var.network_name
  direction = "INGRESS"

  source_ranges = ["10.20.8.0/23"]
  target_tags   = ["nexus-wordpress"]

  allow {
    protocol = "tcp"
    ports    = ["80"]
  }
}

# WordPress SSH from Bastion
resource "google_compute_firewall" "wordpress_ssh_from_bastion" {
  name      = "nexus-allow-wordpress-ssh-from-bastion"
  network   = var.network_name
  direction = "INGRESS"

  source_tags = ["nexus-bastion"]
  target_tags = ["nexus-wordpress"]

  allow {
    protocol = "tcp"
    ports    = ["22"]
  }
}
