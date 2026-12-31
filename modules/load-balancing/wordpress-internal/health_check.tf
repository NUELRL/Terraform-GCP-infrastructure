resource "google_compute_region_health_check" "wordpress_lb_health_check" {
  name                = "${var.resource_prefix}-wordpress-lb-health-check"
  region              = var.region
  check_interval_sec  = 10
  timeout_sec         = 5
  healthy_threshold   = 2
  unhealthy_threshold = 3

  http_health_check {
    port         = 80
    request_path = "/health"
  }
}
