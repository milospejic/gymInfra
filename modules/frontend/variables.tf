variable "bucket_prefix" {
  description = "The prefix for the GCS bucket. A random suffix will be appended."
  type        = string
}

variable "gcp_region" {
  description = "The GCP region for the bucket"
  type        = string
}

variable "force_destroy" {
  description = "Allow Terraform to destroy the bucket even if it contains objects"
  type        = bool
  default     = true # Set to true for your frequent destroy workflow
}

variable "ci_cd_sa_email" {
  description = "The email of the Service Account used by GitHub Actions."
  type        = string
  default     = ""
}