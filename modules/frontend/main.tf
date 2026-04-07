# Generates a random 4-byte hex string (e.g., "8f2a9c1b")
resource "random_id" "bucket_suffix" {
  byte_length = 4
}

resource "google_storage_bucket" "static_website" {
  name          = "${var.bucket_prefix}-${random_id.bucket_suffix.hex}"
  location      = var.gcp_region
  force_destroy = var.force_destroy 

  uniform_bucket_level_access = true

  website {
    main_page_suffix = "index.html"
    not_found_page   = "index.html" 
  }

  cors {
    origin          = ["*"]
    method          = ["GET", "HEAD", "OPTIONS"]
    response_header = ["*"]
    max_age_seconds = 3600
  }
}

resource "google_storage_bucket_iam_member" "public_read" {
  bucket = google_storage_bucket.static_website.name
  role   = "roles/storage.objectViewer"
  member = "allUsers"
}

resource "google_storage_bucket_iam_member" "github_actions_upload" {
  count  = var.ci_cd_sa_email != "" ? 1 : 0
  bucket = google_storage_bucket.static_website.name
  role   = "roles/storage.objectAdmin"
  member = "serviceAccount:${var.ci_cd_sa_email}"
}