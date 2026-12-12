resource "vercel_project" "site" {
  name    = var.name
  team_id = var.team_id
}
data "vercel_project_directory" "site" { path = "${path.module}/site" }
resource "vercel_deployment" "site" {
  project_id        = vercel_project.site.id
  team_id           = var.team_id
  production        = true
  files             = data.vercel_project_directory.site.files
  path_prefix       = data.vercel_project_directory.site.path
  delete_on_destroy = true
}
output "site_url" { value = vercel_deployment.site.url }
