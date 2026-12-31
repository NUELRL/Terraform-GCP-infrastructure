resource "google_compute_address" "tooling_lb_ip" {
  name         = "${var.resource_prefix}-tooling-lb-ip"
  region       = var.region
  address_type = "INTERNAL"
  address      = "10.20.3.10"
  subnetwork   = var.subnet
  purpose      = "GCE_ENDPOINT"
}
