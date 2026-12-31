
resource "google_compute_subnetwork" "proxy_only_subnet" {
  name          = "${var.resource_prefix}-proxy-only-subnet"
  ip_cidr_range = var.proxy_subnet_cidr
  region        = var.region
  network       = google_compute_network.nexus_vpc.id

  purpose = "REGIONAL_MANAGED_PROXY"
  role    = "ACTIVE"
}

