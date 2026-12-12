variable "instance_ocid" {
  description = "조회할 기존 OCI Compute 인스턴스의 OCID."
  type        = string
  sensitive   = true
  nullable    = false

  validation {
    condition     = startswith(var.instance_ocid, "ocid1.instance.")
    error_message = "OCI 콘솔에서 기존 Compute 인스턴스의 OCID를 확인해 입력하세요."
  }
}

data "oci_core_instance" "existing" {
  instance_id = var.instance_ocid
}

output "instance" {
  description = "기존 인스턴스의 표시 이름, 형태 및 상태."
  sensitive   = true
  value = {
    display_name = data.oci_core_instance.existing.display_name
    shape        = data.oci_core_instance.existing.shape
    state        = data.oci_core_instance.existing.state
  }
}
