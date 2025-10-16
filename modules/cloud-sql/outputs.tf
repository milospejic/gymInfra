output "private_ip_address" {
  description = "The private IP address of the Cloud SQL instance."
  value       = google_sql_database_instance.default.private_ip_address
}

output "db_password" {
  description = "The password for the default database user."
  value       = random_password.db_password.result
  sensitive   = true
}

output "db_user" {
  description = "The default user for the database."
  value       = google_sql_user.default.name
}