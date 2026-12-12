variable "database_password" {
  description = "보안 저장소에서 런타임에 전달하는 데이터베이스 암호"
  type        = string
  sensitive   = true
  ephemeral   = true
  nullable    = false
  validation {
    condition     = length(var.database_password) >= 20
    error_message = "데이터베이스 암호는 무작위 20자 이상으로 생성하세요."
  }
}
resource "supabase_project" "db" {
  organization_id              = var.organization_id
  name                         = var.name
  region                       = var.region
  database_password_wo         = var.database_password
  database_password_wo_version = 1
  force_destroy                = false
}
output "project_ref" { value = supabase_project.db.id }
