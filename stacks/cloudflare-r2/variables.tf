variable "account_id" {
  type        = string
  description = "R2를 사용할 Cloudflare 계정 ID"
  nullable    = false
  validation {
    condition     = trimspace(var.account_id) != "" && !startswith(var.account_id, "<")
    error_message = "account_id: 예제 자리표시자를 실제 값으로 바꾸세요."
  }
}

variable "name" {
  type        = string
  description = "새 리소스의 이름"
  nullable    = false
  validation {
    condition     = trimspace(var.name) != "" && !startswith(var.name, "<")
    error_message = "name: 예제 자리표시자를 실제 값으로 바꾸세요."
  }
}
