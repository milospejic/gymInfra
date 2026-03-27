resource "google_sql_database_instance" "default" {
  name             = var.instance_name
  database_version = "SQLSERVER_2019_STANDARD"
  region           = var.gcp_region
  root_password    = var.db_root_password
  settings {
    tier = "db-custom-1-3840" 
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

resource "google_sql_database" "database" {
  name     = var.database_name
  instance = google_sql_database_instance.default.name
}

