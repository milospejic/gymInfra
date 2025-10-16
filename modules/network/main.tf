resource "google_compute_network" "default" {
  name                    = var.network_name
  auto_create_subnetworks = false
}

resource "google_compute_subnetwork" "default" {
  name          = "${var.network_name}-subnetwork"
  ip_cidr_range = "10.0.0.0/24"
  region        = var.gcp_region
  network       = google_compute_network.default.id
}

resource "google_private_service_access" "private_service_connection" {
  network_id       = google_compute_network.default.id
  reserved_range   = "10.0.1.0/24"
  service_project_id = var.gcp_project_id
}