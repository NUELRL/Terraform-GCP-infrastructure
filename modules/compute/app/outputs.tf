output "instance_group" {
  description = "Instance group managed by the App MIG"
  value       = google_compute_region_instance_group_manager.app_mig.instance_group
}

output "mig_id" {
  description = "ID of the App managed instance group"
  value       = google_compute_region_instance_group_manager.app_mig.id
}

output "health_check_id" {
  description = "App health check resource ID"
  value       = google_compute_health_check.app_health_check.id
}
