# Common labels and machine image configuration
locals {
  common_labels = merge(
    var.default_labels,
    {
      environment = var.environment
      project     = var.project_name
      owner       = var.owner
      managed_by  = var.managed_by
    }
  )


  instance_images = {
    app       = "debian-cloud/debian-12"
    tooling   = "debian-cloud/debian-13"
    wordpress = "ubuntu-os-cloud/ubuntu-2404-lts-amd64"
  }
}