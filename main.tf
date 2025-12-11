resource "random_id" "bucket_suffix" {
  byte_length = 4
}

resource "google_storage_bucket" "my_bucket" {
  name          = "${var.bucket_name_prefix}-${random_id.bucket_suffix.hex}"
  location      = var.region
  force_destroy = true

  uniform_bucket_level_access = true

  versioning {
    enabled = true
  }

  lifecycle_rule {
    condition {
      age = 30
    }
    action {
      type = "Delete"
    }
  }

  lifecycle_rule {
    condition {
      num_newer_versions = 3
    }
    action {
      type = "Delete"
    }
  }
}

# Upload a sample object
resource "google_storage_bucket_object" "text_file" {
  name    = "sample.txt"
  bucket  = google_storage_bucket.my_bucket.name
  content = "Hello from Terraform!"
}
