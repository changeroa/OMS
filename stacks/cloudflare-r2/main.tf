resource "cloudflare_r2_bucket" "storage" {
  account_id    = var.account_id
  name          = var.name
  storage_class = "Standard"
  force_destroy = false
}
output "bucket_name" { value = cloudflare_r2_bucket.storage.name }
