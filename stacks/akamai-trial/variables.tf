variable "name" {
  type        = string
  description = "새 리소스의 이름"
  nullable    = false
  validation {
    condition     = trimspace(var.name) != "" && !startswith(var.name, "<")
    error_message = "name: 예제 자리표시자를 실제 값으로 바꾸세요."
  }
}

variable "region" {
  type        = string
  description = "콘솔에서 확인한 리전 코드"
  nullable    = false
  validation {
    condition     = trimspace(var.region) != "" && !startswith(var.region, "<")
    error_message = "region: 예제 자리표시자를 실제 값으로 바꾸세요."
  }
}

variable "instance_type" {
  type        = string
  description = "클라우드 콘솔 견적에서 확인한 Linode 크기"
  nullable    = false
  validation {
    condition     = trimspace(var.instance_type) != "" && !startswith(var.instance_type, "<")
    error_message = "instance_type: 예제 자리표시자를 실제 값으로 바꾸세요."
  }
}

variable "ssh_public_key" {
  type        = string
  description = "사용자 승인 SSH 공개 키. 개인 키는 넣지 않음"
  nullable    = false
  validation {
    condition     = trimspace(var.ssh_public_key) != "" && !startswith(var.ssh_public_key, "<")
    error_message = "ssh_public_key: 예제 자리표시자를 실제 값으로 바꾸세요."
  }
}

variable "ssh_cidr" {
  type        = string
  description = "신뢰할 수 있는 접속자 IPv4 단일 주소의 /32 CIDR"
  nullable    = false
  validation {
    condition     = trimspace(var.ssh_cidr) != "" && !startswith(var.ssh_cidr, "<")
    error_message = "ssh_cidr: 예제 자리표시자를 실제 값으로 바꾸세요."
  }
}
