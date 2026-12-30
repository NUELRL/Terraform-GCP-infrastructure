resource "google_compute_region_url_map" "tooling_url_map" {
  name            = "nexus-tooling-url-map"
  region          = var.region
  default_service = google_compute_region_backend_service.tooling_backend.id
}
