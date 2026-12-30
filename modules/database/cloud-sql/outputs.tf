output "tooling_mysql_public_ip" {
  description = "Public IP address of the Tooling Cloud SQL instance"
  value       = google_sql_database_instance.tooling_mysql.public_ip_address
}

output "cloud_nat_static_ip" {
  description = "Reserved external IP used by private VMs for internet egress"
  value       = var.nat_static_ip
}
