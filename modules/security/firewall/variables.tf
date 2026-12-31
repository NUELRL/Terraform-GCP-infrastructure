variable "network_name" {
  description = "Name of the VPC where firewall rules are created"
  type        = string
}

variable "admin_source_cidr" {
  description = "Administrator CIDR allowed to access the Bastion host"
  type        = string
}

variable "internal_source_cidr" {
  description = "VPC CIDR allowed to reach internal application services"
  type        = string
}

variable "proxy_source_cidr" {
  description = "Proxy-only subnet CIDR allowed to reach application services"
  type        = string
}

variable "resource_prefix" {
  description = "Prefix used for resource names"
  type        = string
  default     = "nexus"
}
