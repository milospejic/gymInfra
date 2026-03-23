output "secret_id" {
  description = "The short ID of the secret."
  value       = google_secret_manager_secret.default.secret_id
}

output "secret_full_id" {
  description = "The full resource ID of the secret."
  value       = google_secret_manager_secret.default.id
}