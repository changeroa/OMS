output "public_ip" {
  description = "인스턴스 공인 IP."
  value       = aws_instance.vm.public_ip
}

output "ssh_command" {
  description = "접속 명령."
  value       = "ssh ec2-user@${aws_instance.vm.public_ip}"
}

output "budget_name" {
  description = "과금 가드 예산 이름."
  value       = aws_budgets_budget.guard.name
}
