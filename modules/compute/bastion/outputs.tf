output "instance_id" {
  description = "Bastion instance self-link"
  value       = try(google_compute_instance.bastion[0].self_link, null)
}

output "instance_name" {
  description = "Bastion instance name"
  value       = try(google_compute_instance.bastion[0].name, null)
}
