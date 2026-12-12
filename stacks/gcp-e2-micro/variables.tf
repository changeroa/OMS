variable "project_id" {
  description = "GCP 프로젝트 ID."
  type        = string
}

variable "billing_account_id" {
  description = "결제 계정 ID(XXXXXX-XXXXXX-XXXXXX). 예산 생성에 필요합니다."
  type        = string
}

variable "region" {
  description = "무료 e2-micro는 us-west1, us-central1, us-east1에서만 무료입니다."
  type        = string
  default     = "us-central1"
  validation {
    condition     = contains(["us-west1", "us-central1", "us-east1"], var.region)
    error_message = "무료 리전(us-west1, us-central1, us-east1) 중 하나여야 합니다."
  }
}

variable "zone" {
  description = "region 안의 존(예: us-central1-a)."
  type        = string
  default     = "us-central1-a"
}

variable "disk_gb" {
  description = "표준 영구 디스크 크기(GB). 무료 한도 30GB."
  type        = number
  default     = 10
  validation {
    condition     = var.disk_gb >= 10 && var.disk_gb <= 30 && floor(var.disk_gb) == var.disk_gb
    error_message = "무료 한도(30GB)를 넘을 수 없습니다."
  }
}

variable "budget_currency" {
  description = "결제 계정 통화(예: USD, KRW). 결제 계정 통화와 같아야 합니다."
  type        = string
  default     = "USD"
}

variable "budget_amount" {
  description = "월 예산(정수, budget_currency 단위)."
  type        = number
  default     = 1
}

variable "assign_public_ip" {
  description = "공인 IPv4를 붙일지. 공인 IPv4는 무료 한도 밖에서 과금될 수 있어 기본은 끔. SSH가 필요하면 true로 켜고 요금표를 먼저 확인할 것."
  type        = bool
  default     = false
}

variable "account_plan_verified" {
  description = "실제 계정, 플랜, 지역, 합산 할당량과 부대요금을 콘솔에서 검증한 뒤에만 true. 승인이나 과금 상한이 아닙니다."
  type        = bool
  validation {
    condition     = var.account_plan_verified
    error_message = "계정·플랜·무료 한도·부대요금을 콘솔에서 확인하고 account_plan_verified를 명시하세요."
  }
}

variable "subnetwork" {
  type        = string
  description = "검토한 기존 사설 서브넷의 전체 경로 (projects/.../regions/.../subnetworks/...)"
}
