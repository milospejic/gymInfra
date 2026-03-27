variable "instance_name" {
  description = "The name of the Cloud SQL instance."
  type        = string
}

variable "database_name" {
  description = "The name of the Cloud SQL database."
  type        = string
}

variable "gcp_region" {
  description = "The GCP region to deploy the instance to."
  type        = string
}

variable "network_id" {
  description = "The ID of the VPC network to connect the instance to."
  type        = string
}

variable "db_root_password" {
  description = "The root password for the SQL Server instance."
  type        = string
  sensitive   = true
}

variable "db_user" {
  description = "The name of the database user."
  type        = string
  sensitive   = true
}

variable "private_service_connection" {
  description = "Dependency for the private service connection"
  type        = any
}