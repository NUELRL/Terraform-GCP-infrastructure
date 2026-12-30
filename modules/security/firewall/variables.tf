variable "network_name" {
  description = "Name of the VPC where firewall rules are created"
  type        = string
}

variable "admin_source_cidr" {
  description = "Administrator CIDR allowed to access the Bastion host"
  type        = string
}
