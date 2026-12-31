resource "google_compute_region_target_http_proxy" "tooling_target_proxy" {
  name    = "${var.resource_prefix}-tooling-http-proxy"
  region  = var.region
  url_map = google_compute_region_url_map.tooling_url_map.id
}
