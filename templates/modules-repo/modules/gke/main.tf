resource "google_container_cluster" "this" {
  name     = var.name
  location = var.location

  remove_default_node_pool = true
  initial_node_count       = 1

  network    = var.network
  subnetwork = var.subnetwork
}

resource "google_container_node_pool" "default" {
  name       = "default-pool"
  cluster    = google_container_cluster.this.name
  location   = var.location
  node_count = var.node_count

  node_config {
    machine_type = var.machine_type
  }
}
