output "network_id" {
  description = "The ID of the VPC network."
  value       = google_compute_network.default.id
}

output "network_name" {
  description = "The name of the VPC network."
  value       = google_compute_network.default.name
}
output "private_vpc_connection" {
  value = google_service_networking_connection.default
}