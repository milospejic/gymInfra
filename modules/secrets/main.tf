
resource "google_secret_manager_secret" "default" {
  for_each  = toset(nonsensitive(keys(var.secrets)))
  secret_id = each.key

  replication {
    auto {}
  }
}

resource "google_secret_manager_secret_version" "default" {
  for_each    = toset(nonsensitive(keys(var.secrets)))
  secret      = google_secret_manager_secret.default[each.key].id
  
  secret_data = var.secrets[each.key]
}