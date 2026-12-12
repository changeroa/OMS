output "public_ip" {
  description = "VM 외부 IP."
  value       = google_compute_instance.vm.network_interface[0].access_config[0].nat_ip
}

output "ssh_command" {
  description = "접속 명령."
  value       = "ssh ${var.ssh_user}@${google_compute_instance.vm.network_interface[0].access_config[0].nat_ip}"
}

output "budget_id" {
  description = "과금 가드 예산 ID."
  value       = google_billing_budget.guard.id
}
