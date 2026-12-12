# 지출 알림: 월 예산 + 결제 알람. 과금은 차단하지 않습니다.
resource "aws_budgets_budget" "guard" {
  provider     = aws.billing
  name         = "oms-free-tier-guard"
  budget_type  = "COST"
  limit_amount = tostring(var.budget_usd)
  limit_unit   = "USD"
  time_unit    = "MONTHLY"

  notification {
    comparison_operator        = "GREATER_THAN"
    threshold                  = 1
    threshold_type             = "PERCENTAGE"
    notification_type          = "ACTUAL"
    subscriber_email_addresses = [var.budget_alert_email]
  }

  notification {
    comparison_operator        = "GREATER_THAN"
    threshold                  = 100
    threshold_type             = "PERCENTAGE"
    notification_type          = "FORECASTED"
    subscriber_email_addresses = [var.budget_alert_email]
  }
}

data "aws_ami" "al2023" {
  most_recent = true
  owners      = ["amazon"]
  filter {
    name   = "name"
    values = ["al2023-ami-*-x86_64"]
  }
}

resource "aws_key_pair" "this" {
  key_name   = "oms-key"
  public_key = var.ssh_public_key
}

resource "aws_security_group" "ssh" {
  name        = "oms-ssh"
  description = "SSH from one verified IPv4 address only"
  vpc_id      = data.aws_subnet.target.vpc_id

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.ssh_cidr]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_instance" "vm" {
  ami                    = data.aws_ami.al2023.id
  subnet_id              = data.aws_subnet.target.id
  instance_type          = var.instance_type
  key_name               = aws_key_pair.this.key_name
  vpc_security_group_ids = [aws_security_group.ssh.id]

  # T 계열 무제한 크레딧은 추가 과금될 수 있어 standard로 고정합니다.
  credit_specification {
    cpu_credits = "standard"
  }

  root_block_device {
    volume_size = var.root_volume_gb
    volume_type = "gp3"
  }

  # 공인 IPv4는 시간당 과금 대상이므로 무료 한도(750시간/월) 밖이면 비용이 납니다.
  associate_public_ip_address = var.assign_public_ip

  depends_on = [aws_budgets_budget.guard]

  tags = {
    Name = "oms-free"
  }
}

data "aws_subnet" "target" { id = var.subnet_id }
