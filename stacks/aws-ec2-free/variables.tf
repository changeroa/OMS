variable "region" {
  description = "인스턴스를 만들 리전(예: ap-northeast-2)."
  type        = string
}

variable "instance_type" {
  description = "무료 대상 인스턴스 타입. 계정·리전마다 다르니 EC2 콘솔의 'Free tier eligible' 표시로 확인하세요."
  type        = string
  validation {
    condition     = contains(["t3.micro", "t3.small", "t2.micro"], var.instance_type)
    error_message = "x86 마이크로/스몰 지원 유형을 콘솔에서 확인하세요. 이 검사는 무료 자격을 보장하지 않습니다."
  }
}

variable "ssh_public_key" {
  description = "SSH 공개 키 내용."
  type        = string
}

variable "ssh_cidr" {
  description = "SSH를 허용할 신뢰된 IPv4 단일 주소(/32). 사설 접속이면 그 접속원의 주소."
  type        = string
  validation {
    condition     = can(cidrnetmask(var.ssh_cidr)) && endswith(var.ssh_cidr, "/32")
    error_message = "SSH에는 검증한 IPv4 /32를 지정하세요."
  }
}

variable "root_volume_gb" {
  description = "루트 EBS 크기(GB). 무료 한도 30GB 이하."
  type        = number
  default     = 20
  validation {
    condition     = var.root_volume_gb >= 8 && var.root_volume_gb <= 30 && floor(var.root_volume_gb) == var.root_volume_gb
    error_message = "EBS 무료 한도(30GB)를 넘을 수 없습니다."
  }
}

variable "budget_alert_email" {
  description = "과금 경보를 받을 이메일."
  type        = string
}

variable "budget_usd" {
  description = "월 예산(USD). 이 금액의 실제/예측 지출이 생기면 메일을 보냅니다."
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

variable "account_id" {
  type        = string
  description = "실제 AWS 대상 계정 ID"
}
variable "subnet_id" {
  type        = string
  description = "대상 계정 및 리전 내 검토한 기존 서브넷 ID"
}
