resource "google_compute_region_autoscaler" "app_autoscaler" {
  name   = "${var.resource_prefix}-app-autoscaler"
  region = var.region
  target = google_compute_region_instance_group_manager.app_mig.id

  autoscaling_policy {
    min_replicas    = 2
    max_replicas    = 4
    cooldown_period = 60

    cpu_utilization {
      target = 0.60
    }
  }
}

