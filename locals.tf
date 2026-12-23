
# Common labels for supported GCP resources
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
}
