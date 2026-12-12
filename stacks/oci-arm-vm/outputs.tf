output "public_ip" {
  description = "VM 공인 IP."
  value       = oci_core_instance.vm.public_ip
}

output "ssh_command" {
  description = "접속 명령."
  value       = var.enable_public_ipv4 ? "ssh ubuntu@${oci_core_instance.vm.public_ip}" : null
}

output "budget_id" {
  description = "과금 가드 예산 ID."
  value       = oci_budget_budget.guard.id
}

output "private_ip" { value = oci_core_instance.vm.private_ip }
