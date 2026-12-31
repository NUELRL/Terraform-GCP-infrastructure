variable "app_instance_group" {
  description = "Instance group managed by the App MIG"
  type        = string
}

variable "resource_prefix" {
  description = "Prefix used for resource names"
  type        = string
  default     = "nexus"
}
