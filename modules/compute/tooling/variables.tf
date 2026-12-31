variable "source_image" {
  description = "Boot image for Tooling instances"
  type        = string
}

variable "subnetwork" {
  description = "Private subnetwork for Tooling instances"
  type        = string
}

variable "ssh_user" {
  description = "Linux username for SSH access"
  type        = string
}

variable "ssh_public_key_path" {
  description = "Path to the administrator SSH public key"
  type        = string
}

variable "region" {
  description = "GCP region for the Tooling MIG"
  type        = string
}

variable "zones" {
  description = "Zones where Tooling instances will be distributed"
  type        = list(string)
}

variable "db_host" {
  description = "Public IP address of the Tooling Cloud SQL instance"
  type        = string
}

variable "db_password" {
  description = "Password for the Tooling database user"
  type        = string
  sensitive   = true
}

variable "resource_prefix" {
  description = "Prefix used for Tooling resource names"
  type        = string
  default     = "nexus"
}
