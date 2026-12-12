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

variable "image" {
  type        = string
  description = "Render에서 접근 가능한 컨테이너 이미지 경로 (태그 제외)"
  nullable    = false
  validation {
    condition     = trimspace(var.image) != "" && !startswith(var.image, "<")
    error_message = "image: 예제 자리표시자를 실제 값으로 바꾸세요."
  }
}

variable "digest" {
  type        = string
  description = "읽고 검토한 이미지의 sha256 다이제스트"
  nullable    = false
  validation {
    condition     = trimspace(var.digest) != "" && !startswith(var.digest, "<")
    error_message = "digest: 예제 자리표시자를 실제 값으로 바꾸세요."
  }
}
