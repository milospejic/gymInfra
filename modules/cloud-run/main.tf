resource "google_vpc_access_connector" "default" {
  name          = "${var.service_name}-con"
  region        = var.gcp_region
  network       = var.network_name
  ip_cidr_range = "10.8.0.0/28"
  min_throughput = 200
  max_throughput = 300
}

resource "google_cloud_run_v2_service" "default" {
  name     = var.service_name
  location = var.gcp_region

  template {
    containers {
      image = var.image_name
      ports {
        container_port = var.container_port
      }
      env {
        name  = "ConnectionStrings__GymDBConnection"
        value = var.db_connection_string
      }
    }
    vpc_access {
      connector = google_vpc_access_connector.default.id
      egress    = "all-traffic"
    }
  }
}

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