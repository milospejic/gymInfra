resource "google_service_account" "cloud_run_sa" {
  account_id   = "${var.service_name}-sa"
  display_name = "Cloud Run SA for ${var.service_name}"
}

resource "google_secret_manager_secret_iam_member" "secret_access" {
  secret_id = var.db_secret_full_id
  role      = "roles/secretmanager.secretAccessor"
  member    = "serviceAccount:${google_service_account.cloud_run_sa.email}"
}

resource "google_secret_manager_secret_iam_member" "jwt_secret_access" {
  secret_id = var.jwt_secret_full_id
  role      = "roles/secretmanager.secretAccessor"
  member    = "serviceAccount:${google_service_account.cloud_run_sa.email}"
}


resource "google_cloud_run_v2_service" "default" {
  name     = var.service_name
  location = var.gcp_region

  deletion_protection = false

  lifecycle {
    ignore_changes = [
      template[0].containers[0].image,
      client,
      client_version
    ]
  }

  scaling {
    max_instance_count = var.max_instances
  }
  template {
    service_account = google_service_account.cloud_run_sa.email

    containers {
      image = var.image_name
      ports {
        container_port = var.container_port
      }

      env {
        name = "ConnectionStrings__GymDBConnection"
        value_source {
          secret_key_ref {
            secret  = var.db_secret_id
            version = "latest"
          }
        }
      }

      env {
        name  = "ASPNETCORE_ENVIRONMENT"
        value = var.environment
      }

      env {
        name = "Jwt__Key"
        value_source {
          secret_key_ref {
            secret  = var.jwt_secret_id
            version = "latest"
          }
        }
      }
    }
    vpc_access {
      network_interfaces {
        network    = var.network_name
        subnetwork = "${var.network_name}-subnetwork"
      }
      egress = "ALL_TRAFFIC"
    }
  }
}

/*
resource "google_cloud_run_service_iam_policy" "noauth" {
  location = google_cloud_run_v2_service.default.location
  project  = google_cloud_run_v2_service.default.project
  service  = google_cloud_run_v2_service.default.name
  policy_data = data.google_iam_policy.noauth.policy_data
}

data "google_iam_policy" "noauth" {
  binding {
    role = "roles/run.invoker"
    members = [
      "allUsers",
    ]
  }
}
*/