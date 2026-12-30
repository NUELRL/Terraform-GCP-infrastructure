output "instance_group" {
  description = "Instance group managed by the Tooling MIG"
  value       = google_compute_region_instance_group_manager.tooling_mig.instance_group
}

output "mig_id" {
  description = "ID of the Tooling managed instance group"
  value       = google_compute_region_instance_group_manager.tooling_mig.id
}

output "health_check_id" {
  description = "Tooling health check resource ID"
  value       = google_compute_health_check.tooling_health_check.id
}
