variable "region" {
  description = "홈 리전 식별자(예: ap-chuncheon-1). Always Free A1은 홈 리전에서만 무료입니다."
  type        = string
}

variable "tenancy_ocid" {
  description = "테넌시 OCID (OCI 콘솔 > 프로필 > Tenancy)."
  type        = string
}

variable "compartment_ocid" {
  description = "리소스를 만들 컴파트먼트 OCID. 루트를 쓰려면 tenancy_ocid와 같은 값."
  type        = string
}

variable "ssh_public_key" {
  description = "VM 접속용 SSH 공개 키 내용."
  type        = string
}

variable "ocpus" {
  description = "A1.Flex OCPU 수. Always Free 합계 한도는 4 OCPU."
  type        = number
  default     = 4
  validation {
    condition     = var.ocpus >= 1 && var.ocpus <= 4
    error_message = "Always Free 한도(4 OCPU)를 넘을 수 없습니다."
  }
}

variable "memory_gb" {
  description = "A1.Flex 메모리(GB). Always Free 합계 한도는 24GB."
  type        = number
  default     = 24
  validation {
    condition     = var.memory_gb >= 1 && var.memory_gb <= 24
    error_message = "Always Free 한도(24GB)를 넘을 수 없습니다."
  }
}

variable "boot_volume_gb" {
  description = "부트 볼륨 크기(GB). Always Free 블록 스토리지 합계는 200GB."
  type        = number
  default     = 50
  validation {
    condition     = var.boot_volume_gb >= 47 && var.boot_volume_gb <= 200
    error_message = "47~200GB 사이로 지정하세요."
  }
}

variable "budget_alert_email" {
  description = "예산 경보를 받을 이메일."
  type        = string
}

variable "budget_amount" {
  description = "월 예산(계정 통화 단위). 1이면 아주 작은 과금도 바로 알립니다."
  type        = number
  default     = 1
}
