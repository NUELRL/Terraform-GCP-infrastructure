resource "google_compute_region_target_http_proxy" "wordpress_target_proxy" {
  name    = "${var.resource_prefix}-wordpress-http-proxy"
  region  = var.region
  url_map = google_compute_region_url_map.wordpress_url_map.id
}
