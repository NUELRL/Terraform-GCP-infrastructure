
variable "vpc_name" {
  description = "Name of the custom VPC"
  type        = string
}

variable "region" {
  description = "GCP region for the network"
  type        = string
}

variable "subnet_count" {
  description = "Number of subnetworks to create"
  type        = number
}

variable "subnet_names" {
  description = "Names of the subnetworks"
  type        = list(string)
}

variable "network_cidr" {
  description = "Overall IPv4 range allocated to the subnetworks"
  type        = string
}

variable "proxy_subnet_cidr" {
  description = "IPv4 range allocated to the regional proxy-only subnet"
  type        = string
}

variable "resource_prefix" {
  description = "Prefix used for network resource names"
  type        = string
  default     = "nexus"
}
