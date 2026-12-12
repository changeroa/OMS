variable "name" {
  type        = string
  description = "새 리소스의 이름"
  nullable    = false
  validation {
    condition     = trimspace(var.name) != "" && !startswith(var.name, "<")
    error_message = "name: 예제 자리표시자를 실제 값으로 바꾸세요."
  }
}

variable "organization_id" {
  type        = string
  description = "Free 플랜 Supabase 조직 ID"
  nullable    = false
  validation {
    condition     = trimspace(var.organization_id) != "" && !startswith(var.organization_id, "<")
    error_message = "organization_id: 예제 자리표시자를 실제 값으로 바꾸세요."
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
