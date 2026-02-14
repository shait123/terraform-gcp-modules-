terraform {
  backend "gcs" {
    bucket = "tf-state-enterprise"
    prefix = "dev/platform"
  }
}

module "gke" {
  source = "git::https://github.com/<org>/terraform-gcp-modules.git//modules/gke?ref=v1.2.0"

  name       = "dev-gke"
  location   = var.region
  network    = "default"
  subnetwork = "default"
}

module "cloud_run" {
  source = "git::https://github.com/<org>/terraform-gcp-modules.git//modules/cloud-run?ref=v1.2.0"

  name     = "dev-api"
  location = var.region
  image    = "us-docker.pkg.dev/cloudrun/container/hello"
}

module "gcs" {
  source = "git::https://github.com/<org>/terraform-gcp-modules.git//modules/gcs?ref=v1.2.0"

  name     = "dev-app-data-bucket"
  location = "US"
}
