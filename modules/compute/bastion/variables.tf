variable "project_id" {
  description = "GCP project ID"
  type        = string
}

variable "zone" {
  description = "Zone where the bastion instance will run"
  type        = string
}

variable "subnetwork" {
  description = "Subnetwork used by the bastion instance"
  type        = string
}

variable "create_bastion" {
  description = "Whether to create the bastion host"
  type        = bool
}

variable "ssh_user" {
  description = "Linux username for SSH access"
  type        = string
}

variable "ssh_public_key_path" {
  description = "Path to the administrator's SSH public key"
  type        = string
}

variable "resource_prefix" {
  description = "Prefix used for Bastion resource names"
  type        = string
  default     = "nexus"
}
