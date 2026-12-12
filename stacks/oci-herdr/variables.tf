variable "oci_region" {
  description = "기존 VM이 위치한 OCI 리전. OCI 콘솔에서 확인하세요."
  type        = string
  nullable    = false
}

variable "instance_ocid" {
  description = "기존 OCI VM의 인스턴스 OCID. 로컬 변수 파일에서만 설정하세요."
  type        = string
  nullable    = false
  sensitive   = true
}

variable "ssh_host" {
  description = "운영 인벤토리용 SSH 주소. 로컬에서만 설정하세요."
  type        = string
  default     = null
  sensitive   = true
}
