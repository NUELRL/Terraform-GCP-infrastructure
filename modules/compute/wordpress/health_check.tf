resource "google_compute_health_check" "wordpress_health_check" {
  name                = "${var.resource_prefix}-wordpress-health-check"
  check_interval_sec  = 10
  timeout_sec         = 5
  healthy_threshold   = 2
  unhealthy_threshold = 3

  http_health_check {
    port         = 80
    request_path = "/health"
  }
}

