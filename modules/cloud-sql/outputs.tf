output "private_ip_address" {
  description = "The private IP address of the Cloud SQL instance."
  value       = google_sql_database_instance.default.private_ip_address
}

output "db_user" {
  description = "The name of the database user."
  value       = google_sql_user.default.name
  sensitive   = true
}

output "db_password" {
  description = "The password for the database user."
  value       = google_sql_user.default.password
  sensitive   = true
}