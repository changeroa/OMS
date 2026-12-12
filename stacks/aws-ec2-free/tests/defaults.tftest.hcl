mock_provider "aws" {}
mock_provider "aws" { alias = "billing" }

variables {
  region                = "us-east-1"
  account_id            = "123456789012"
  subnet_id             = "subnet-01234567890123456"
  instance_type         = "t3.micro"
  ssh_cidr              = "192.0.2.7/32"
  ssh_public_key        = "test-public-key"
  budget_alert_email    = "test@example.invalid"
  account_plan_verified = true
}

run "safe_defaults" {
  command = plan
  assert {
    condition     = aws_instance.vm.associate_public_ip_address == false
    error_message = "The default plan must not expose a public endpoint."
  }
}

run "guard_rejects_invalid_input" {
  command = plan
  variables {
    ssh_cidr = "0.0.0.0/0"
  }
  expect_failures = [var.ssh_cidr]
}
