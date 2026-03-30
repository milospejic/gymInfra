variable "secrets" {
  description = "A map of secrets where the key is the secret_id and the value is the secret_data"
  type        = map(string)
  sensitive   = true
}