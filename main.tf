# Terraform configuration and provider requirements
terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 7.0"
    }
  }
  backend "gcs" {
    bucket = "nuelrl-dev-terraform-state-2026"
    prefix = "terraform/state"
  }
}

# Google Cloud provider configuration
provider "google" {
  project = var.project_id
  region  = var.region
}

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

# Look up available zones in the selected region
data "google_compute_zones" "available" {
  project = var.project_id
  region  = var.region
  status  = "UP"
}

# Expose the available zone names
output "available_zones" {
  description = "Available zones in our selected region"
  value       = data.google_compute_zones.available.names
}

module "wordpress_internal_lb" {
  source = "./wp-internal-lb"

  region        = var.region
  network       = google_compute_network.nexus_vpc.id
  subnet        = google_compute_subnetwork.subnets[2].id
  wordpress_mig = google_compute_region_instance_group_manager.wordpress_mig.instance_group
}
module "tooling_internal_lb" {
  source = "./tooling-internal-lb"

  region      = var.region
  network     = google_compute_network.nexus_vpc.id
  subnet      = google_compute_subnetwork.subnets[2].id
  tooling_mig = google_compute_region_instance_group_manager.tooling_mig.instance_group
}
