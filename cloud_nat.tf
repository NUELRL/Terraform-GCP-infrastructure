
# Configure Cloud NAT for private subnets
resource "google_compute_router_nat" "nexus_nat" {
  name   = "nexus-cloud-nat"
  router = google_compute_router.nexus_router.name
  region = var.region

  nat_ip_allocate_option = "AUTO_ONLY"

  source_subnetwork_ip_ranges_to_nat = "LIST_OF_SUBNETWORKS"

  subnetwork {
    name                    = google_compute_subnetwork.subnets[2].id
    source_ip_ranges_to_nat = ["ALL_IP_RANGES"]
  }

  subnetwork {
    name                    = google_compute_subnetwork.subnets[3].id
    source_ip_ranges_to_nat = ["ALL_IP_RANGES"]
  }

  subnetwork {
    name                    = google_compute_subnetwork.subnets[4].id
    source_ip_ranges_to_nat = ["ALL_IP_RANGES"]
  }

  subnetwork {
    name                    = google_compute_subnetwork.subnets[5].id
    source_ip_ranges_to_nat = ["ALL_IP_RANGES"]
  }
}
