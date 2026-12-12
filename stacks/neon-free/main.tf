resource "neon_project" "db" {
  name           = var.name
  org_id         = var.org_id
  region_id      = var.region_id
  store_password = "no"
  primary_compute {
    autoscaling_limit_min_cu = 0.25
    autoscaling_limit_max_cu = 0.25
    suspend_timeout_seconds  = 300
  }
}
output "project_id" { value = neon_project.db.id }
