output "repository_name" {
  description = "The full name of the Artifact Registry repository."
  value       = google_artifact_registry_repository.default.name
}