
# START: Project configuration
variable "project_id" {
  description = "The GCP project ID"
  type        = string
}

variable "region" {
  description = "The GCP region for the infrastructure"
  type        = string
}
# END: Project configuration

# START: VPC network settings
variable "vpc_name" {
  description = "The name of the custom VPC"
  type        = string
}
# END: VPC network settings

# START: Subnet configuration
variable "subnet_count" {
  description = "Number of subnets to create"
  type        = number
  default     = 6
}

variable "network_cidr" {
  description = "The overall IPv4 range allocated to the VPC subnets"
  type        = string
  default     = "10.20.0.0/16"
}

variable "proxy_subnet_cidr" {
  description = "IPv4 range allocated to the regional proxy-only subnet"
  type        = string
  default     = "10.20.8.0/23"
}

variable "subnet_names" {
  description = "Names of the subnets to create"
  type        = list(string)
}
# END: Subnet configuration

# START: Resource labeling configuration
variable "environment" {
  description = "Deployment environment"
  type        = string
}

variable "project_name" {
  description = "Name of the project"
  type        = string
}

variable "owner" {
  description = "Person or team responsible for the infrastructure"
  type        = string
}

variable "managed_by" {
  description = "Tool used to manage the infrastructure"
  type        = string
}

# START: Default labels
variable "default_labels" {
  description = "Common labels applied to supported GCP resources"
  type        = map(string)

  default = {
    environment = "development"
    project     = "nexus"
    managed_by  = "terraform"
  }
}
# END: Default labels
# END: Resource labeling configuration

# START: Bastion SSH configuration
variable "admin_source_cidr" {
  description = "IPv4 CIDR range allowed to access the bastion through SSH"
  type        = string
}

variable "ssh_user" {
  description = "Linux username used for SSH access"
  type        = string
  default     = "user"
}

variable "ssh_public_key_path" {
  description = "Path to the SSH public key"
  type        = string
  default     = "C:/Users/USER/.ssh/google_compute_engine.pub"
}
# END: Bastion SSH configuration
variable "db_password" {
  description = "Password for the Tooling Cloud SQL application user"
  type        = string
  sensitive   = true
}


variable "create_bastion" {
  description = "Whether to create the bastion host"
  type        = bool
  default     = true
}

variable "resource_prefix" {
  description = "Prefix used to distinguish resources belonging to each environment"
  type        = string
  default     = "nexus"
}
