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
  default     = 2
  validation {
    condition     = var.ocpus >= 1 && var.ocpus <= 2
    error_message = "Always Free 한도(2 OCPU)를 넘을 수 없습니다."
  }
}

variable "memory_gb" {
  description = "A1.Flex 메모리(GB). Always Free 합계 한도는 12GB(월 9,000GB 시간)."
  type        = number
  default     = 12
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
