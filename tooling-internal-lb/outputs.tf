output "tooling_internal_ip" {
  description = "Private IP address of the Tooling internal load balancer"
  value       = google_compute_address.tooling_lb_ip.address
}
