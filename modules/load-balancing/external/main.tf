# Reserve the existing global public IP
resource "google_compute_global_address" "nexus_lb_ip" {
  name         = "${var.resource_prefix}-global-lb-ip"
  address_type = "EXTERNAL"
  ip_version   = "IPV4"
}

# Health check for the external load balancer
resource "google_compute_health_check" "nexus_lb_health_check" {
  name = "${var.resource_prefix}-lb-health-check"

  check_interval_sec  = 5
  timeout_sec         = 5
  healthy_threshold   = 2
  unhealthy_threshold = 2

  http_health_check {
    port         = 80
    request_path = "/health"
  }
}

# Connect the load balancer to the existing App MIG
resource "google_compute_backend_service" "nexus_backend" {
  name                  = "${var.resource_prefix}-app-backend"
  protocol              = "HTTP"
  port_name             = "http"
  load_balancing_scheme = "EXTERNAL_MANAGED"

  health_checks = [
    google_compute_health_check.nexus_lb_health_check.id
  ]

  backend {
    group           = var.app_instance_group
    balancing_mode  = "UTILIZATION"
    max_utilization = 0.8
    capacity_scaler = 1.0
  }
}

# Route incoming requests
resource "google_compute_url_map" "nexus_url_map" {
  name            = "${var.resource_prefix}-app-url-map"
  default_service = google_compute_backend_service.nexus_backend.id
}

# HTTP target proxy
resource "google_compute_target_http_proxy" "nexus_http_proxy" {
  name    = "${var.resource_prefix}-http-proxy"
  url_map = google_compute_url_map.nexus_url_map.id
}

# Expose the load balancer on port 80
resource "google_compute_global_forwarding_rule" "nexus_http_forwarding" {
  name                  = "${var.resource_prefix}-http-forwarding-rule"
  ip_address            = google_compute_global_address.nexus_lb_ip.address
  ip_protocol           = "TCP"
  port_range            = "80"
  target                = google_compute_target_http_proxy.nexus_http_proxy.id
  load_balancing_scheme = "EXTERNAL_MANAGED"
}
