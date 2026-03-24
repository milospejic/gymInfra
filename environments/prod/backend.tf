terraform {
  backend "gcs" {
    bucket = "gym-app-tfstate-01"
    prefix = "terraform/state/prod"
  }
}