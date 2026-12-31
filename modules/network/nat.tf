
# Create Cloud Router for Nexus VPC
resource "google_compute_router" "nexus_router" {
  name    = "${var.resource_prefix}-cloud-router"
  region  = var.region
  network = google_compute_network.nexus_vpc.id
}

# Static external IP for Cloud NAT
resource "google_compute_address" "nat_static_ip" {
  name         = "${var.resource_prefix}-nat-static-ip"
  region       = var.region
  address_type = "EXTERNAL"
  network_tier = "PREMIUM"
}

# Configure Cloud NAT for private subnets
resource "google_compute_router_nat" "nexus_nat" {
  name   = "${var.resource_prefix}-cloud-nat"
  router = google_compute_router.nexus_router.name
  region = var.region

  nat_ip_allocate_option = "MANUAL_ONLY"

  nat_ips = [
    google_compute_address.nat_static_ip.self_link
  ]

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

