output "public_ip" {
  description = "인스턴스 공인 IP."
  value       = var.assign_public_ip ? aws_instance.vm.public_ip : null
}

output "ssh_command" {
  description = "접속 명령."
  value       = var.assign_public_ip ? "ssh ec2-user@${aws_instance.vm.public_ip}" : "공인 IP 꺼짐: SSM Session Manager 등으로 접속"
}

output "budget_name" {
  description = "과금 가드 예산 이름."
  value       = aws_budgets_budget.guard.name
}

output "private_ip" { value = aws_instance.vm.private_ip }
