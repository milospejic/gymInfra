terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "7.24.0"
    }
    google-beta = {
      source  = "hashicorp/google-beta"
      version = "~>4"
    }
  }
}

provider "google" {
  project = var.gcp_project_id
  region  = var.gcp_region
}

provider "google-beta" {
  project = var.gcp_project_id
  region  = var.gcp_region
}

module "network" {
  source         = "../../modules/network"
  network_name   = "gym-app-vpc-v2-prod" 
  gcp_region     = var.gcp_region
  gcp_project_id = var.gcp_project_id
}

module "cloud_sql_instance" {
  source                     = "../../modules/cloud-sql"
  instance_name              = "gym-app-db-instance-private-prod" 
  gcp_region                 = var.gcp_region
  network_id                 = module.network.network_id
  db_root_password           = var.db_password
  db_user                    = var.db_user
  private_service_connection = module.network.private_vpc_connection
}

module "db_secret" {
  source      = "../../modules/secrets"
  secret_id   = "gym-db-connection-string-prod" 
  secret_data = "Server=${module.cloud_sql_instance.private_ip_address};Database=GymDB;User ID=${module.cloud_sql_instance.db_user};Password=${module.cloud_sql_instance.db_password};TrustServerCertificate=True"
}

module "cloud_run_service" {
  source       = "../../modules/cloud-run"
  service_name = "gym-backend-service-prod"
  gcp_region   = var.gcp_region
  image_name   = "us-docker.pkg.dev/cloudrun/container/hello" 

  network_name      = module.network.network_name
  db_secret_id      = module.db_secret.secret_id
  db_secret_full_id = module.db_secret.secret_full_id
  
  environment       = "Production" # 
}

module "artifact_registry" {
  source        = "../../modules/artifact-registry"
  location      = var.gcp_region
  repository_id = "gym-app-images-prod"
}