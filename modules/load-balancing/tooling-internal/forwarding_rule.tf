resource "google_compute_forwarding_rule" "tooling_forwarding_rule" {
  name                  = "${var.resource_prefix}-tooling-forwarding-rule"
  region                = var.region
  network               = var.network
  subnetwork            = var.subnet
  ip_address            = google_compute_address.tooling_lb_ip.id
  ip_protocol           = "TCP"
  load_balancing_scheme = "INTERNAL_MANAGED"
  port_range            = "80"
  target                = google_compute_region_target_http_proxy.tooling_target_proxy.id
  allow_global_access   = false
}
