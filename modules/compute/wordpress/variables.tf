variable "source_image" {
  description = "Boot image for WordPress instances"
  type        = string
}

variable "subnetwork" {
  description = "Private subnetwork for WordPress instances"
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
  description = "GCP region for the WordPress MIG"
  type        = string
}

variable "zones" {
  description = "Zones where WordPress instances will be distributed"
  type        = list(string)
}

variable "resource_prefix" {
  description = "Prefix used for WordPress resource names"
  type        = string
  default     = "nexus"
}
