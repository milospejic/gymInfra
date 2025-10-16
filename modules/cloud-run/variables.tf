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

variable "db_connection_string" {
  description = "The connection string for the database."
  type        = string
  sensitive   = true
}

variable "network_name" {
  description = "The name of the VPC network."
  type        = string
}