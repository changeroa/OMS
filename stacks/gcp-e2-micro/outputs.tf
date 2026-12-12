output "public_ip" {
  description = "VM 외부 IP."
  value       = var.assign_public_ip ? google_compute_instance.vm.network_interface[0].access_config[0].nat_ip : null
}

output "ssh_command" {
  description = "접속 명령."
  value       = var.assign_public_ip ? "ssh ${var.ssh_user}@${google_compute_instance.vm.network_interface[0].access_config[0].nat_ip}" : "공인 IP 꺼짐: gcloud compute ssh --tunnel-through-iap 로 접속"
}

output "private_ip" {
  value = google_compute_instance.vm.network_interface[0].network_ip

}

output "budget_id" {
  description = "과금 가드 예산 ID."
  value       = google_billing_budget.guard.id
}
