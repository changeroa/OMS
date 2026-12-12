output "public_ip" {
  description = "VM 공인 IP."
  value       = oci_core_instance.vm.public_ip
}

output "ssh_command" {
  description = "접속 명령."
  value       = "ssh ubuntu@${oci_core_instance.vm.public_ip}"
}

output "budget_id" {
  description = "과금 가드 예산 ID."
  value       = oci_budget_budget.guard.id
}
