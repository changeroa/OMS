variable "region" {
  description = "홈 리전 식별자(예: ap-seoul-1). Always Free 인스턴스는 홈 리전에만 만들 수 있고, 춘천(ap-chuncheon-1)에서는 A1을 만들 수 없습니다."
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
  description = "A1.Flex OCPU 수. Always Free 합계 한도는 2 OCPU(월 1,500 OCPU 시간)."
  type        = number
  default     = 1
  validation {
    condition     = var.ocpus >= 1 && var.ocpus <= 2
    error_message = "Always Free 한도(2 OCPU)를 넘을 수 없습니다."
  }
}

variable "memory_gb" {
  description = "A1.Flex 메모리(GB). Always Free 합계 한도는 12GB(월 9,000GB 시간)."
  type        = number
  default     = 6
  validation {
    condition     = var.memory_gb >= 1 && var.memory_gb <= 12
    error_message = "Always Free 한도(12GB)를 넘을 수 없습니다."
  }
}

variable "boot_volume_gb" {
  description = "부트 볼륨 크기(GB). Always Free 블록 스토리지 합계는 200GB."
  type        = number
  default     = 50
  validation {
    condition     = var.boot_volume_gb >= 50 && var.boot_volume_gb <= 200
    error_message = "50~200GB 사이로 지정하세요."
  }
}

variable "budget_alert_email" {
  description = "예산 경보를 받을 이메일."
  type        = string
}

variable "budget_amount" {
  description = "월 예산(계정 통화 단위). 실제 지출 경보는 지연될 수 있습니다."
  type        = number
  default     = 1
}

variable "account_plan_verified" {
  description = "실제 계정, 플랜, 지역, 합산 할당량과 부대요금을 콘솔에서 검증한 뒤에만 true. 승인이나 과금 상한이 아닙니다."
  type        = bool
  validation {
    condition     = var.account_plan_verified
    error_message = "계정·플랜·무료 한도·부대요금을 콘솔에서 확인하고 account_plan_verified를 명시하세요."
  }
}

variable "enable_public_ipv4" {
  description = "가격과 외부 공개를 검토해 승인받은 경우에만 공인 IPv4 활성화"
  type        = bool
  default     = false
}
variable "ssh_cidr" {
  description = "승인된 IPv4 /32 접속원. 미지정 시 SSH 인바운드 규칙 없음."
  type        = string
  default     = null
  validation {
    condition     = var.ssh_cidr == null ? true : can(cidrnetmask(var.ssh_cidr)) && endswith(var.ssh_cidr, "/32")
    error_message = "SSH를 열면 검증한 IPv4 /32를 지정하세요."
  }
}
