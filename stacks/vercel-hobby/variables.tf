variable "name" {
  type        = string
  description = "새 리소스의 이름"
  nullable    = false
  validation {
    condition     = trimspace(var.name) != "" && !startswith(var.name, "<")
    error_message = "name: 예제 자리표시자를 실제 값으로 바꾸세요."
  }
}

variable "team_id" {
  type        = string
  description = "비상업용 Vercel Hobby 스코프의 ID"
  nullable    = false
  validation {
    condition     = trimspace(var.team_id) != "" && !startswith(var.team_id, "<")
    error_message = "team_id: 예제 자리표시자를 실제 값으로 바꾸세요."
  }
}
