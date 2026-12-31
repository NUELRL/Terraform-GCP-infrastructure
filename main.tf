
# Terraform configuration and provider requirements
terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 7.0"
    }
  }
}

# Google Cloud provider configuration
provider "google" {
  project = var.project_id
  region  = var.region
}

# Reusable network module
module "network" {
  source = "./modules/network"

  vpc_name          = var.vpc_name
  resource_prefix   = var.resource_prefix
  region            = var.region
  subnet_count      = var.subnet_count
  subnet_names      = var.subnet_names
  network_cidr      = var.network_cidr
  proxy_subnet_cidr = var.proxy_subnet_cidr
}

# Look up available zones
data "google_compute_zones" "available" {
  project = var.project_id
  region  = var.region
  status  = "UP"
}

output "available_zones" {
  description = "Available zones in our selected region"
  value       = data.google_compute_zones.available.names
}

# WordPress internal load balancer
module "wordpress_internal_lb" {
  source = "./modules/load-balancing/wordpress-internal"

  region          = var.region
  network         = module.network.network_id
  subnet          = module.network.subnet_ids[2]
  wordpress_mig   = module.wordpress.instance_group
  resource_prefix = var.resource_prefix
}

# Tooling internal load balancer
module "tooling_internal_lb" {
  source = "./modules/load-balancing/tooling-internal"

  region          = var.region
  network         = module.network.network_id
  subnet          = module.network.subnet_ids[2]
  tooling_mig     = module.tooling.instance_group
  resource_prefix = var.resource_prefix
}

# Bastion host module
module "bastion" {
  source = "./modules/compute/bastion"

  project_id          = var.project_id
  resource_prefix     = var.resource_prefix
  zone                = "africa-south1-a"
  subnetwork          = module.network.subnet_ids[0]
  create_bastion      = var.create_bastion
  ssh_user            = var.ssh_user
  ssh_public_key_path = var.ssh_public_key_path
}

# Nginx reverse proxy App module
module "app" {
  source          = "./modules/compute/app"
  resource_prefix = var.resource_prefix

  source_image        = lookup(local.instance_images, "app", "debian-cloud/debian-12")
  subnetwork          = module.network.subnet_ids[2]
  ssh_user            = var.ssh_user
  ssh_public_key_path = var.ssh_public_key_path
  region              = var.region

  zones = [
    "africa-south1-a",
    "africa-south1-b"
  ]
}

module "tooling" {
  source          = "./modules/compute/tooling"
  resource_prefix = var.resource_prefix

  source_image        = lookup(local.instance_images, "tooling", "debian-cloud/debian-13")
  subnetwork          = module.network.subnet_ids[2]
  ssh_user            = var.ssh_user
  ssh_public_key_path = var.ssh_public_key_path
  region              = var.region

  zones = [
    "africa-south1-a",
    "africa-south1-b"
  ]

  db_host     = module.cloud_sql.tooling_mysql_public_ip
  db_password = var.db_password

  depends_on = [
    module.cloud_sql,
    module.network
  ]
}



module "wordpress" {
  source          = "./modules/compute/wordpress"
  resource_prefix = var.resource_prefix

  source_image        = lookup(local.instance_images, "wordpress", "ubuntu-os-cloud/ubuntu-2404-lts-amd64")
  subnetwork          = module.network.subnet_ids[2]
  ssh_user            = var.ssh_user
  ssh_public_key_path = var.ssh_public_key_path
  region              = var.region

  zones = [
    "africa-south1-a",
    "africa-south1-b"
  ]
}


module "cloud_sql" {
  source          = "./modules/database/cloud-sql"
  resource_prefix = var.resource_prefix

  region        = var.region
  nat_static_ip = module.network.nat_static_ip
  db_password   = var.db_password
}



# Centralized firewall security module
module "firewall" {
  source = "./modules/security/firewall"

  network_name         = module.network.network_name
  admin_source_cidr    = var.admin_source_cidr
  internal_source_cidr = var.network_cidr
  proxy_source_cidr    = var.proxy_subnet_cidr
  resource_prefix      = var.resource_prefix
}

# Global external load balancer module
module "external_lb" {
  source = "./modules/load-balancing/external"

  app_instance_group = module.app.instance_group
  resource_prefix    = var.resource_prefix
}










