variable "name" {
  type        = string
  description = "새 리소스의 이름"
  nullable    = false
  validation {
    condition     = trimspace(var.name) != "" && !startswith(var.name, "<")
    error_message = "name: 예제 자리표시자를 실제 값으로 바꾸세요."
  }
}

variable "subscription_id" {
  type        = string
  description = "크레딧/무료 자격이 적용된 구독 ID"
  nullable    = false
  validation {
    condition     = trimspace(var.subscription_id) != "" && !startswith(var.subscription_id, "<")
    error_message = "subscription_id: 예제 자리표시자를 실제 값으로 바꾸세요."
  }
}

variable "location" {
  type        = string
  description = "B1s 제공 Azure 리전 코드"
  nullable    = false
  validation {
    condition     = trimspace(var.location) != "" && !startswith(var.location, "<")
    error_message = "location: 예제 자리표시자를 실제 값으로 바꾸세요."
  }
}

variable "ssh_public_key" {
  type        = string
  description = "사용자 승인 SSH 공개 키. 개인 키는 넣지 않음"
  nullable    = false
  validation {
    condition     = trimspace(var.ssh_public_key) != "" && !startswith(var.ssh_public_key, "<")
    error_message = "ssh_public_key: 예제 자리표시자를 실제 값으로 바꾸세요."
  }
}
