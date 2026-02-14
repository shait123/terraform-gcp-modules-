terraform {
  backend "gcs" {
    bucket = "tf-state-enterprise"
    prefix = "prod/platform"
  }
}

module "gke" {
  source = "git::https://github.com/<org>/terraform-gcp-modules.git//modules/gke?ref=v1.2.0"

  name       = "prod-gke"
  location   = var.region
  network    = "default"
  subnetwork = "default"
}
