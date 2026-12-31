resource "google_compute_region_url_map" "wordpress_url_map" {
  name            = "${var.resource_prefix}-wordpress-url-map"
  region          = var.region
  default_service = google_compute_region_backend_service.wordpress_backend.id
}
