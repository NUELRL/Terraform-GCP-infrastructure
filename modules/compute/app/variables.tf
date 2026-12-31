variable "source_image" {
  description = "Boot image family or image self-link for the App instances"
  type        = string
}

variable "subnetwork" {
  description = "Private subnetwork used by the App instances"
  type        = string
}

variable "ssh_user" {
  description = "Linux username for SSH access"
  type        = string
}

variable "ssh_public_key_path" {
  description = "Path to the administrator's SSH public key"
  type        = string
}

variable "region" {
  description = "GCP region for the App MIG and autoscaler"
  type        = string
}

variable "zones" {
  description = "Zones where App instances will be distributed"
  type        = list(string)
}

variable "resource_prefix" {
  description = "Prefix used for App resource names"
  type        = string
  default     = "nexus"
}
