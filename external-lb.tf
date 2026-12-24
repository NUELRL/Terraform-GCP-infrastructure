# --------------------------------------------------
# NEXUS GLOBAL EXTERNAL APPLICATION LOAD BALANCER
# --------------------------------------------------

# 1. Reserve a global public IP address
resource "google_compute_global_address" "nexus_lb_ip" {
  name         = "nexus-global-lb-ip"
  address_type = "EXTERNAL"
  ip_version   = "IPV4"
}

# 2. Health check for the load balancer
resource "google_compute_health_check" "nexus_lb_health_check" {
  name = "nexus-lb-health-check"

  check_interval_sec  = 5
  timeout_sec         = 5
  healthy_threshold   = 2
  unhealthy_threshold = 2

  http_health_check {
    port         = 80
    request_path = "/health"
  }
}

# 3. Backend service connects the load balancer to the MIG
resource "google_compute_backend_service" "nexus_backend" {
  name                  = "nexus-app-backend"
  protocol              = "HTTP"
  port_name             = "http"
  load_balancing_scheme = "EXTERNAL_MANAGED"

  health_checks = [
    google_compute_health_check.nexus_lb_health_check.id
  ]

  backend {
    group           = google_compute_region_instance_group_manager.app_mig.instance_group
    balancing_mode  = "UTILIZATION"
    max_utilization = 0.8
    capacity_scaler = 1.0
  }
}

# 4. URL map defines where incoming requests are routed
resource "google_compute_url_map" "nexus_url_map" {
  name            = "nexus-app-url-map"
  default_service = google_compute_backend_service.nexus_backend.id
}

# 5. HTTP target proxy receives and processes HTTP requests
resource "google_compute_target_http_proxy" "nexus_http_proxy" {
  name    = "nexus-http-proxy"
  url_map = google_compute_url_map.nexus_url_map.id
}

# 6. Forwarding rule exposes the load balancer on port 80
resource "google_compute_global_forwarding_rule" "nexus_http_forwarding" {
  name                  = "nexus-http-forwarding-rule"
  ip_address            = google_compute_global_address.nexus_lb_ip.address
  ip_protocol           = "TCP"
  port_range            = "80"
  target                = google_compute_target_http_proxy.nexus_http_proxy.id
  load_balancing_scheme = "EXTERNAL_MANAGED"
}
