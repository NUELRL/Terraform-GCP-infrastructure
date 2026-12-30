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
    app       = "projects/debian-cloud/global/images/family/debian-12"
    tooling   = "projects/debian-cloud/global/images/family/debian-13"
    wordpress = "projects/ubuntu-os-cloud/global/images/family/ubuntu-2404-lts-amd64"
  }
}