resource "google_artifact_registry_repository" "default" {
  location      = var.gcp_region
  repository_id = var.repository_id
  description   = "Docker repository for gym-app images"
  format        = "DOCKER"
}