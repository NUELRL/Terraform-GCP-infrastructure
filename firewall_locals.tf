locals {
  app_internal_http_rules = [
    {
      protocol = "tcp"
      ports    = ["80"]
    }
  ]
}