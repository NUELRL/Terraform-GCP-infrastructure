
output "network_id" {
  description = "ID of the Nexus VPC"
  value       = google_compute_network.nexus_vpc.id
}

output "network_name" {
  description = "Name of the Nexus VPC"
  value       = google_compute_network.nexus_vpc.name
}

output "subnet_ids" {
  description = "IDs of the six subnetworks"
  value       = google_compute_subnetwork.subnets[*].self_link
}

output "proxy_subnet_id" {
  description = "ID of the proxy-only subnet"
  value       = google_compute_subnetwork.proxy_only_subnet.id
}

output "nat_static_ip" {
  description = "Static external IP address used by Cloud NAT"
  value       = google_compute_address.nat_static_ip.address
}
