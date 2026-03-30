variable "service_name" {
  description = "The name of the Cloud Run service."
  type        = string
}

variable "gcp_region" {
  description = "The GCP region to deploy the service to."
  type        = string
}

variable "image_name" {
  description = "The name of the Docker image to deploy."
  type        = string
}

variable "container_port" {
  description = "The port the container listens on."
  type        = number
  default     = 7151
}

variable "network_name" {
  description = "The name of the VPC network."
  type        = string
}

variable "db_secret_id" {
  description = "The short ID of the DB Connection String secret."
  type        = string
}

variable "db_secret_full_id" {
  description = "The full resource ID of the DB Connection String secret."
  type        = string
}

variable "max_instances" {
  description = "The maximum number of container instances for the Cloud Run service."
  type        = number
  default     = 2
}

variable "environment" {
  description = "The environment the app is running in (e.g., Development, Production)"
  type        = string
}

variable "jwt_secret_id" {
  description = "The ID of the JWT secret in Secret Manager"
  type        = string
}

variable "jwt_secret_full_id" {
  description = "The full resource ID of the JWT secret in Secret Manager"
  type        = string
}