resource "google_compute_region_instance_group_manager" "wordpress_mig" {
  name               = "${var.resource_prefix}-wordpress-mig"
  region             = var.region
  base_instance_name = "${var.resource_prefix}-wordpress"

  distribution_policy_zones = var.zones

  version {
    instance_template = google_compute_instance_template.wordpress_template.id
  }

  named_port {
    name = "http"
    port = 80
  }

  auto_healing_policies {
    health_check      = google_compute_health_check.wordpress_health_check.id
    initial_delay_sec = 300
  }

  update_policy {
    type                  = "PROACTIVE"
    minimal_action        = "REPLACE"
    max_surge_fixed       = 2
    max_unavailable_fixed = 0
    replacement_method    = "SUBSTITUTE"
  }

  target_size = 2
}

