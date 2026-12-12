resource "render_web_service" "app" {
  name              = var.name
  plan              = "free"
  region            = var.region
  num_instances     = 1
  health_check_path = "/"
  runtime_source = {
    image = {
      image_url = var.image
      digest    = var.digest
    }
  }
  lifecycle {
    precondition {
      condition     = can(regex("^sha256:[0-9a-f]{64}$", var.digest))
      error_message = "검토한 이미지의 sha256 다이제스트를 사용하세요."
    }
  }
}
output "service_id" { value = render_web_service.app.id }
