output "wordpress_internal_ip" {
  description = "Private IP address of the WordPress internal load balancer"
  value       = google_compute_address.wordpress_lb_ip.address
}
