
resource "google_compute_subnetwork" "proxy_only_subnet" {
  name          = "nexus-proxy-only-subnet"
  ip_cidr_range = "10.20.8.0/23"
  region        = var.region
  network       = google_compute_network.nexus_vpc.id

  purpose = "REGIONAL_MANAGED_PROXY"
  role    = "ACTIVE"
}
