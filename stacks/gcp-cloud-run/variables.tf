variable "name" {
  type        = string
  description = "새 리소스의 이름"
  nullable    = false
  validation {
    condition     = trimspace(var.name) != "" && !startswith(var.name, "<")
    error_message = "name: 예제 자리표시자를 실제 값으로 바꾸세요."
  }
}

variable "project_id" {
  type        = string
  description = "활성 결제 계정과 연결된 Google Cloud 프로젝트 ID"
  nullable    = false
  validation {
    condition     = trimspace(var.project_id) != "" && !startswith(var.project_id, "<")
    error_message = "project_id: 예제 자리표시자를 실제 값으로 바꾸세요."
  }
}

variable "region" {
  type        = string
  description = "콘솔에서 확인한 리전 코드"
  nullable    = false
  validation {
    condition     = trimspace(var.region) != "" && !startswith(var.region, "<")
    error_message = "region: 예제 자리표시자를 실제 값으로 바꾸세요."
  }
}

variable "container_image" {
  type        = string
  description = "검토한 이미지의 다이제스트 포함 전체 이름"
  nullable    = false
  validation {
    condition     = trimspace(var.container_image) != "" && !startswith(var.container_image, "<")
    error_message = "container_image: 예제 자리표시자를 실제 값으로 바꾸세요."
  }
}

variable "runtime_service_account" {
  type        = string
  description = "최소 권한만 부여된 기존 런타임 서비스 계정 이메일"
  nullable    = false
  validation {
    condition     = can(regex("^[^@]+@[^@]+[.]gserviceaccount[.]com$", var.runtime_service_account))
    error_message = "기존 Google 서비스 계정 이메일을 지정하세요."
  }
}
