output "instance_group" {
  description = "Instance group managed by the WordPress MIG"
  value       = google_compute_region_instance_group_manager.wordpress_mig.instance_group
}

output "mig_id" {
  description = "ID of the WordPress managed instance group"
  value       = google_compute_region_instance_group_manager.wordpress_mig.id
}

output "health_check_id" {
  description = "WordPress health check resource ID"
  value       = google_compute_health_check.wordpress_health_check.id
}
