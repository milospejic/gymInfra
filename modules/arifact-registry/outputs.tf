output "repository_name" {
  description = "The full name of the repository."
  value       = google_artifact_registry_repository.repo.name
}

output "repository_url" {
  description = "The base URL for pushing/pulling images."
  value       = "${google_artifact_registry_repository.repo.location}-docker.pkg.dev/${google_artifact_registry_repository.repo.project}/${google_artifact_registry_repository.repo.repository_id}"
}