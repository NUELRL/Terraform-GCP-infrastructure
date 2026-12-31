resource "google_compute_region_backend_service" "tooling_backend" {
  name                  = "${var.resource_prefix}-tooling-backend"
  region                = var.region
  protocol              = "HTTP"
  load_balancing_scheme = "INTERNAL_MANAGED"
  port_name             = "http"

  health_checks = [
    google_compute_region_health_check.tooling_lb_health_check.id
  ]

  backend {
    group           = var.tooling_mig
    balancing_mode  = "UTILIZATION"
    capacity_scaler = 1.0
  }
}
