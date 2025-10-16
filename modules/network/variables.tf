variable "network_name" {
  description = "The name of the VPC network."
  type        = string
}

variable "gcp_region" {
  description = "The GCP region for the network."
  type        = string
}

variable "gcp_project_id" {
  description = "The GCP project ID."
  type        = string
}