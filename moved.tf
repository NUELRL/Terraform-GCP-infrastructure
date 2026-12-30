moved {
  from = google_compute_instance.bastion
  to   = google_compute_instance.bastion[0]
}

# Move the VPC into the network module
moved {
  from = google_compute_network.nexus_vpc
  to   = module.network.google_compute_network.nexus_vpc
}

# Move all six subnetworks into the network module
moved {
  from = google_compute_subnetwork.subnets
  to   = module.network.google_compute_subnetwork.subnets
}

# Move the proxy-only subnet
moved {
  from = google_compute_subnetwork.proxy_only_subnet
  to   = module.network.google_compute_subnetwork.proxy_only_subnet
}

# Move Cloud Router
moved {
  from = google_compute_router.nexus_router
  to   = module.network.google_compute_router.nexus_router
}

# Move Cloud NAT
moved {
  from = google_compute_router_nat.nexus_nat
  to   = module.network.google_compute_router_nat.nexus_nat
}

# Move the static NAT IP
moved {
  from = google_compute_address.nat_static_ip
  to   = module.network.google_compute_address.nat_static_ip
}

# Move the bastion instance into its dedicated compute module
moved {
  from = google_compute_instance.bastion[0]
  to   = module.bastion.google_compute_instance.bastion[0]
}

# Move App instance template into the App module
moved {
  from = google_compute_instance_template.app_template
  to   = module.app.google_compute_instance_template.app_template
}

# Move App health check into the App module
moved {
  from = google_compute_health_check.app_health_check
  to   = module.app.google_compute_health_check.app_health_check
}

# Move App MIG into the App module
moved {
  from = google_compute_region_instance_group_manager.app_mig
  to   = module.app.google_compute_region_instance_group_manager.app_mig
}

# Move App autoscaler into the App module
moved {
  from = google_compute_region_autoscaler.app_autoscaler
  to   = module.app.google_compute_region_autoscaler.app_autoscaler
}

# Move Tooling resources into the compute module
moved {
  from = google_compute_instance_template.tooling_template
  to   = module.tooling.google_compute_instance_template.tooling_template
}

moved {
  from = google_compute_health_check.tooling_health_check
  to   = module.tooling.google_compute_health_check.tooling_health_check
}

moved {
  from = google_compute_region_instance_group_manager.tooling_mig
  to   = module.tooling.google_compute_region_instance_group_manager.tooling_mig
}

# Move WordPress resources into the compute module
moved {
  from = google_compute_instance_template.wordpress_template
  to   = module.wordpress.google_compute_instance_template.wordpress_template
}

moved {
  from = google_compute_health_check.wordpress_health_check
  to   = module.wordpress.google_compute_health_check.wordpress_health_check
}

moved {
  from = google_compute_region_instance_group_manager.wordpress_mig
  to   = module.wordpress.google_compute_region_instance_group_manager.wordpress_mig
}

# Move Cloud SQL resources into the database module
moved {
  from = google_sql_database_instance.tooling_mysql
  to   = module.cloud_sql.google_sql_database_instance.tooling_mysql
}

moved {
  from = google_sql_database.tooling_database
  to   = module.cloud_sql.google_sql_database.tooling_database
}

moved {
  from = google_sql_user.tooling_app
  to   = module.cloud_sql.google_sql_user.tooling_app
}



# Move firewall resources into the security module
moved {
  from = google_compute_firewall.allow_bastion_ssh
  to   = module.firewall.google_compute_firewall.allow_bastion_ssh
}

moved {
  from = google_compute_firewall.allow_internal_ssh
  to   = module.firewall.google_compute_firewall.allow_internal_ssh
}

moved {
  from = google_compute_firewall.allow_internal_http
  to   = module.firewall.google_compute_firewall.allow_internal_http
}

moved {
  from = google_compute_firewall.allow_health_check
  to   = module.firewall.google_compute_firewall.allow_health_check
}

moved {
  from = google_compute_firewall.tooling_health_check
  to   = module.firewall.google_compute_firewall.tooling_health_check
}

moved {
  from = google_compute_firewall.tooling_proxy
  to   = module.firewall.google_compute_firewall.tooling_proxy
}

moved {
  from = google_compute_firewall.tooling_ssh_from_bastion
  to   = module.firewall.google_compute_firewall.tooling_ssh_from_bastion
}

moved {
  from = google_compute_firewall.wordpress_health_check
  to   = module.firewall.google_compute_firewall.wordpress_health_check
}

moved {
  from = google_compute_firewall.wordpress_proxy
  to   = module.firewall.google_compute_firewall.wordpress_proxy
}

moved {
  from = google_compute_firewall.wordpress_ssh_from_bastion
  to   = module.firewall.google_compute_firewall.wordpress_ssh_from_bastion
}

# Move external load balancer resources into the external LB module
moved {
  from = google_compute_global_address.nexus_lb_ip
  to   = module.external_lb.google_compute_global_address.nexus_lb_ip
}

moved {
  from = google_compute_health_check.nexus_lb_health_check
  to   = module.external_lb.google_compute_health_check.nexus_lb_health_check
}

moved {
  from = google_compute_backend_service.nexus_backend
  to   = module.external_lb.google_compute_backend_service.nexus_backend
}

moved {
  from = google_compute_url_map.nexus_url_map
  to   = module.external_lb.google_compute_url_map.nexus_url_map
}

moved {
  from = google_compute_target_http_proxy.nexus_http_proxy
  to   = module.external_lb.google_compute_target_http_proxy.nexus_http_proxy
}

moved {
  from = google_compute_global_forwarding_rule.nexus_http_forwarding
  to   = module.external_lb.google_compute_global_forwarding_rule.nexus_http_forwarding
}
