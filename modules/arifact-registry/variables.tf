variable "location" {
  description = "The GCP region where the repository will be created."
  type        = string
}

variable "repository_id" {
  description = "The name of the repository (e.g., gym-app-images)."
  type        = string
}

variable "description" {
  description = "Description of the repository."
  type        = string
  default     = "Docker repository for the Gym application"
}

variable "immutable_tags" {
  description = "Whether to prevent tags from being overwritten (good for production stability)."
  type        = bool
  default     = false
}