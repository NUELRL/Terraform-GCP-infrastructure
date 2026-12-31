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
  name      = "${var.resource_prefix}-allow-bastion-ssh"
  network   = var.network_name
  direction = "INGRESS"
  priority  = 1000

  source_ranges = [var.admin_source_cidr]
  target_tags   = ["${var.resource_prefix}-bastion"]

  allow {
    protocol = "tcp"
    ports    = ["22"]
  }
}

# App SSH from Bastion
resource "google_compute_firewall" "allow_internal_ssh" {
  name      = "${var.resource_prefix}-allow-internal-ssh"
  network   = var.network_name
  direction = "INGRESS"
  priority  = 1000

  source_tags = ["${var.resource_prefix}-bastion"]
  target_tags = ["${var.resource_prefix}-app"]

  allow {
    protocol = "tcp"
    ports    = ["22"]
  }
}

# Internal App HTTP
resource "google_compute_firewall" "allow_internal_http" {
  name      = "${var.resource_prefix}-allow-internal-http"
  network   = var.network_name
  direction = "INGRESS"
  priority  = 1000

  source_ranges = [var.internal_source_cidr]
  target_tags   = ["${var.resource_prefix}-app"]

  allow {
    protocol = "tcp"
    ports    = ["80"]
  }
}

# App health checks using a dynamic block
resource "google_compute_firewall" "allow_health_check" {
  name      = "${var.resource_prefix}-allow-health-check"
  network   = var.network_name
  direction = "INGRESS"
  priority  = 1000

  source_ranges = [
    "35.191.0.0/16",
    "130.211.0.0/22"
  ]

  target_tags = ["${var.resource_prefix}-app"]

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
  name      = "${var.resource_prefix}-allow-tooling-health-check"
  network   = var.network_name
  direction = "INGRESS"

  source_ranges = [
    "35.191.0.0/16",
    "130.211.0.0/22"
  ]

  target_tags = ["${var.resource_prefix}-tooling"]

  allow {
    protocol = "tcp"
    ports    = ["80"]
  }
}

# Tooling proxy access
resource "google_compute_firewall" "tooling_proxy" {
  name      = "${var.resource_prefix}-allow-tooling-proxy"
  network   = var.network_name
  direction = "INGRESS"

  source_ranges = [var.proxy_source_cidr]
  target_tags   = ["${var.resource_prefix}-tooling"]

  allow {
    protocol = "tcp"
    ports    = ["80"]
  }
}

# Tooling SSH from Bastion
resource "google_compute_firewall" "tooling_ssh_from_bastion" {
  name      = "${var.resource_prefix}-allow-tooling-ssh-from-bastion"
  network   = var.network_name
  direction = "INGRESS"

  source_tags = ["${var.resource_prefix}-bastion"]
  target_tags = ["${var.resource_prefix}-tooling"]

  allow {
    protocol = "tcp"
    ports    = ["22"]
  }
}

# WordPress health checks
resource "google_compute_firewall" "wordpress_health_check" {
  name      = "${var.resource_prefix}-allow-wordpress-health-check"
  network   = var.network_name
  direction = "INGRESS"

  source_ranges = [
    "35.191.0.0/16",
    "130.211.0.0/22"
  ]

  target_tags = ["${var.resource_prefix}-wordpress"]

  allow {
    protocol = "tcp"
    ports    = ["80"]
  }
}

# WordPress proxy access
resource "google_compute_firewall" "wordpress_proxy" {
  name      = "${var.resource_prefix}-allow-wordpress-proxy"
  network   = var.network_name
  direction = "INGRESS"

  source_ranges = [var.proxy_source_cidr]
  target_tags   = ["${var.resource_prefix}-wordpress"]

  allow {
    protocol = "tcp"
    ports    = ["80"]
  }
}

# WordPress SSH from Bastion
resource "google_compute_firewall" "wordpress_ssh_from_bastion" {
  name      = "${var.resource_prefix}-allow-wordpress-ssh-from-bastion"
  network   = var.network_name
  direction = "INGRESS"

  source_tags = ["${var.resource_prefix}-bastion"]
  target_tags = ["${var.resource_prefix}-wordpress"]

  allow {
    protocol = "tcp"
    ports    = ["22"]
  }
}
