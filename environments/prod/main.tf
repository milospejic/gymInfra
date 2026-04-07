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
  database_name              = var.database_name
}
module "app_secrets" {
  source = "../../modules/secrets"
  
  secrets = {
    "gym-db-connection-string-prod" = "Server=${module.cloud_sql_instance.private_ip_address};Database=GymDB;User ID=${var.db_user};Password=${var.db_password};Encrypt=True;TrustServerCertificate=True;"
    "gym-jwt-secret-key-prod" = var.jwt_secret_key
  }
}

module "frontend" {
  source         = "../../modules/frontend"
  
  bucket_prefix  = "gym-app-ui-prod"
  gcp_region     = var.gcp_region
  force_destroy  = false 

  ci_cd_sa_email = "gym-app-sa@${var.gcp_project_id}.iam.gserviceaccount.com"
}

module "cloud_run_service" {
  source       = "../../modules/cloud-run"
  service_name = "gym-backend-service-prod"
  gcp_region   = var.gcp_region
  image_name   = "us-docker.pkg.dev/cloudrun/container/hello" 

  network_name      = module.network.network_name
  
  db_secret_id      = module.app_secrets.secret_ids["gym-db-connection-string-prod"]
  db_secret_full_id = module.app_secrets.secret_full_ids["gym-db-connection-string-prod"]
  
  jwt_secret_id      = module.app_secrets.secret_ids["gym-jwt-secret-key-prod"]
  jwt_secret_full_id = module.app_secrets.secret_full_ids["gym-jwt-secret-key-prod"]
  
  environment       = "Production" 
}

module "artifact_registry" {
  source        = "../../modules/artifact-registry"
  location      = var.gcp_region
  repository_id = "gym-app-images-prod"
}