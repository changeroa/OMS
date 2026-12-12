variable "name" {
  type        = string
  description = "새 리소스의 이름"
  nullable    = false
  validation {
    condition     = trimspace(var.name) != "" && !startswith(var.name, "<")
    error_message = "name: 예제 자리표시자를 실제 값으로 바꾸세요."
  }
}

variable "location" {
  type        = string
  description = "재고 및 가격을 확인한 Hetzner 위치 코드"
  nullable    = false
  validation {
    condition     = trimspace(var.location) != "" && !startswith(var.location, "<")
    error_message = "location: 예제 자리표시자를 실제 값으로 바꾸세요."
  }
}

variable "server_type" {
  type        = string
  description = "견적에서 확인한 서버 타입"
  nullable    = false
  validation {
    condition     = trimspace(var.server_type) != "" && !startswith(var.server_type, "<")
    error_message = "server_type: 예제 자리표시자를 실제 값으로 바꾸세요."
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
