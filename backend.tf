terraform {
  backend "gcs" {
    bucket = "gym-app-tfstate"
    prefix = "terraform/state"
  }
}