terraform {
  backend "gcs" {
    bucket = "nuelrl-dev-terraform-state-2026"
    prefix = "terraform/state"
  }
}