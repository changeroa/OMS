variable "region" {
  description = "인스턴스를 만들 리전(예: ap-northeast-2)."
  type        = string
}

variable "instance_type" {
  description = "무료 대상 인스턴스 타입. 계정·리전마다 다르니 EC2 콘솔의 'Free tier eligible' 표시로 확인하세요."
  type        = string
  default     = "t3.micro"
}

variable "ssh_public_key" {
  description = "SSH 공개 키 내용."
  type        = string
}

variable "ssh_cidr" {
  description = "SSH를 허용할 내 IP 대역(예: 203.0.113.4/32). 0.0.0.0/0은 피하세요."
  type        = string
}

variable "root_volume_gb" {
  description = "루트 EBS 크기(GB). 무료 한도 30GB 이하."
  type        = number
  default     = 20
  validation {
    condition     = var.root_volume_gb <= 30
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
