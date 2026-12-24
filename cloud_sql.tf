resource "google_sql_database_instance" "tooling_mysql" {
  name                = "nexus-tooling-mysql"
  database_version    = "MYSQL_8_4"
  region              = var.region
  deletion_protection = false

  settings {
    tier              = "db-custom-1-3840"
    edition           = "ENTERPRISE"
    disk_type         = "PD_HDD"
    disk_size         = 10
    disk_autoresize   = true
    availability_type = "ZONAL"

    ip_configuration {
      ipv4_enabled = true
      ssl_mode     = "ALLOW_UNENCRYPTED_AND_ENCRYPTED"

      authorized_networks {
        name  = "nexus-cloud-nat"
        value = "${google_compute_address.nat_static_ip.address}/32"
      }
    }
  }
}

resource "google_sql_database" "tooling_database" {
  name     = "tooling"
  instance = google_sql_database_instance.tooling_mysql.name
}

resource "google_sql_user" "tooling_app" {
  name     = "tooling_app"
  instance = google_sql_database_instance.tooling_mysql.name
  password = var.db_password
}

output "tooling_mysql_public_ip" {
  description = "Public IP address of the Tooling Cloud SQL instance"
  value       = google_sql_database_instance.tooling_mysql.public_ip_address
}

output "cloud_nat_static_ip" {
  description = "Reserved external IP used by private VMs for internet egress"
  value       = google_compute_address.nat_static_ip.address
}

