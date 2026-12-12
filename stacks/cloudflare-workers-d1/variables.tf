variable "account_id" {
  description = "Cloudflare 계정 ID(대시보드 우측 사이드바)."
  type        = string
}

variable "name" {
  description = "Worker와 D1 데이터베이스 이름 접두사."
  type        = string
  default     = "oms"
}
