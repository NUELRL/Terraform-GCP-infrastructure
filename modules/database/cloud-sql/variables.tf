variable "region" {
  description = "GCP region for the Cloud SQL instance"
  type        = string
}

variable "nat_static_ip" {
  description = "Static external IP address used by Cloud NAT"
  type        = string
}

variable "db_password" {
  description = "Password for the Tooling database user"
  type        = string
  sensitive   = true
}

variable "resource_prefix" {
  description = "Prefix used for Cloud SQL resource names"
  type        = string
  default     = "nexus"
}
