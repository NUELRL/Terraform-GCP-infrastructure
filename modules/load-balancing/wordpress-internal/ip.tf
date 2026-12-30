resource "google_compute_address" "wordpress_lb_ip" {
  name         = "nexus-wordpress-lb-ip"
  region       = var.region
  address_type = "INTERNAL"
  address      = "10.20.3.9"
  subnetwork   = var.subnet
  purpose      = "GCE_ENDPOINT"
}
