variable "name" {
  type        = string
  description = "새 리소스의 이름"
  nullable    = false
  validation {
    condition     = trimspace(var.name) != "" && !startswith(var.name, "<")
    error_message = "name: 예제 자리표시자를 실제 값으로 바꾸세요."
  }
}

variable "org_id" {
  type        = string
  description = "Free 플랜 Neon 조직 ID"
  nullable    = false
  validation {
    condition     = trimspace(var.org_id) != "" && !startswith(var.org_id, "<")
    error_message = "org_id: 예제 자리표시자를 실제 값으로 바꾸세요."
  }
}

variable "region_id" {
  type        = string
  description = "Neon 콘솔에서 확인한 리전 ID"
  nullable    = false
  validation {
    condition     = trimspace(var.region_id) != "" && !startswith(var.region_id, "<")
    error_message = "region_id: 예제 자리표시자를 실제 값으로 바꾸세요."
  }
}
