resource "google_sql_database_instance" "default" {
  name             = var.instance_name
  database_version = "SQLSERVER_2019_STANDARD"
  region           = var.gcp_region
  root_password    = var.db_root_password
  settings {
    tier = "db-custom-1-3840" # 1 vCPU, 3.75GB RAM
    ip_configuration {
      ipv4_enabled    = false
      private_network = var.network_id
    }
  }

  depends_on = [
    var.private_service_connection
  ]
  deletion_protection = false
}

resource "google_sql_user" "default" {
  name     = var.db_user
  instance = google_sql_database_instance.default.name
  password = var.db_root_password
}