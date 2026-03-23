variable "secret_id" {
  description = "The unique string ID for the secret."
  type        = string
}

variable "secret_data" {
  description = "The actual secret content."
  type        = string
  sensitive   = true
}