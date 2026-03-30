output "secret_ids" {
  value       = { for k, v in google_secret_manager_secret.default : k => v.secret_id }
  description = "Map of secret names to their short IDs"
}

output "secret_full_ids" {
  value       = { for k, v in google_secret_manager_secret.default : k => v.id }
  description = "Map of secret names to their full resource IDs"
}