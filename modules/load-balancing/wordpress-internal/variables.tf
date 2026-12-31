variable "region" {
  description = "GCP region for the WordPress internal load balancer"
  type        = string
}

variable "network" {
  description = "VPC network ID"
  type        = string
}

variable "subnet" {
  description = "Private application subnet ID"
  type        = string
}

variable "wordpress_mig" {
  description = "Instance group managed by the WordPress MIG"
  type        = string
}

variable "resource_prefix" {
  description = "Prefix used for resource names"
  type        = string
  default     = "nexus"
}
