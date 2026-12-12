variable "account_id" {
  description = "Cloudflare 계정 ID(대시보드 우측 사이드바)."
  type        = string
}

variable "name" {
  description = "Worker와 D1 데이터베이스 이름 접두사."
  type        = string
  default     = "oms"
}

variable "account_plan_verified" {
  description = "실제 계정, 플랜, 지역, 합산 할당량과 부대요금을 콘솔에서 검증한 뒤에만 true. 승인이나 과금 상한이 아닙니다."
  type        = bool
  validation {
    condition     = var.account_plan_verified
    error_message = "계정·플랜·무료 한도·부대요금을 콘솔에서 확인하고 account_plan_verified를 명시하세요."
  }
}

variable "enable_public_worker" {
  description = "공개 접근이 승인된 경우에만 workers.dev 엔드포인트 활성화"
  type        = bool
  default     = false
}
