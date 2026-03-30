variable "gcp_project_id" {
  description = "Your GCP Project ID."
  type        = string
}

variable "gcp_region" {
  description = "The GCP region for resources."
  type        = string
  default     = "europe-west1"
}

variable "gcp_zone" {
  description = "The GCP zone for resources."
  type        = string
  default     = "europe-west1-b"
}

variable "prefix" {
  description = "A prefix for all resource names."
  type        = string
  default     = "gym-app"
}

variable "db_user" {
  description = "The name of the database user."
  type        = string
  sensitive   = true
}

variable "db_password" {
  description = "The root password for the SQL Server instance."
  type        = string
  sensitive   = true
}

variable "database_name" {
  description = "The name of the database"
  type        = string
  sensitive   = true
}


variable "jwt_secret_key" {
  description = "The secret key used for signing JWTs in Prod"
  type        = string
  sensitive   = true
}