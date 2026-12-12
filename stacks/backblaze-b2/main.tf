resource "b2_bucket" "storage" {
  bucket_name = var.name
  bucket_type = "allPrivate"
}
output "bucket_name" { value = b2_bucket.storage.bucket_name }
