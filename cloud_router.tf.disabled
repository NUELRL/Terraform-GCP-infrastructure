
# Create Cloud Router for Nexus VPC
resource "google_compute_router" "nexus_router" {
  name    = "nexus-cloud-router"
  region  = var.region
  network = google_compute_network.nexus_vpc.id
}
