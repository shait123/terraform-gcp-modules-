terraform {
  backend "gcs" {
    bucket = "tf-state-enterprise"
    prefix = "staging/platform"
  }
}

module "gke" {
  source = "git::https://github.com/<org>/terraform-gcp-modules.git//modules/gke?ref=v1.2.0"

  name       = "staging-gke"
  location   = var.region
  network    = "default"
  subnetwork = "default"
}
