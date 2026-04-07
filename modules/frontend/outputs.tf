output "bucket_name" {
  description = "The actual name of the created bucket (including random suffix)"
  value       = google_storage_bucket.static_website.name
}

output "website_url" {
  description = "The public URL to access the React application"
  value       = "https://storage.googleapis.com/${google_storage_bucket.static_website.name}/index.html"
}