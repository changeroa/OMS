provider "google" { project = var.project_id }
resource "google_cloud_run_v2_service" "app" {
  name                 = var.name
  location             = var.region
  deletion_protection  = false
  invoker_iam_disabled = false
  ingress              = "INGRESS_TRAFFIC_ALL"
  template {
    service_account = var.runtime_service_account
    scaling {
      min_instance_count = 0
      max_instance_count = 1
    }
    containers {
      image = var.container_image
      resources {
        cpu_idle          = true
        startup_cpu_boost = false
        limits            = { cpu = "1", memory = "512Mi" }
      }
    }
  }
  lifecycle {
    precondition {
      condition     = can(regex("@sha256:[0-9a-f]{64}$", var.container_image))
      error_message = "검토한 컨테이너 이미지의 SHA256 다이제스트를 지정하세요."
    }
  }
}
output "service_url" { value = google_cloud_run_v2_service.app.uri }
