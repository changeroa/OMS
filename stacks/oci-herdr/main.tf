provider "oci" {
  region = var.oci_region
}

module "existing_vm" {
  source        = "../../modules/oci-existing-instance"
  instance_ocid = var.instance_ocid
}

output "instance" {
  description = "OCI 콘솔에서 관리하는 기존 인스턴스의 조회 결과."
  value       = module.existing_vm.instance
  sensitive   = true
}

output "inventory" {
  description = "운영 인벤토리. SSH 접속 확인이나 OCI 설정 변경은 하지 않습니다."
  sensitive   = true
  value = {
    machine  = "oracle"
    alias    = "oracle-1"
    service  = "herdr-core"
    ssh_user = "ubuntu"
    ssh_port = 22
    ssh_host = var.ssh_host
  }
}
