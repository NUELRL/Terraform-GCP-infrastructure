
# Create the main custom VPC network
resource "google_compute_network" "nexus_vpc" {
  name                    = var.vpc_name
  auto_create_subnetworks = false
  routing_mode            = "REGIONAL"
}

# Create subnetworks from configured names and CIDR ranges
resource "google_compute_subnetwork" "subnets" {
  count = min(var.subnet_count, length(var.subnet_names))

  name          = var.subnet_names[count.index]
  ip_cidr_range = cidrsubnet(var.network_cidr, 8, count.index + 1)
  region        = var.region
  network       = google_compute_network.nexus_vpc.id
}

