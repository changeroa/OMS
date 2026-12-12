terraform {
  required_version = ">= 1.6"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.0, < 7.0"
    }
  }
}

provider "aws" {
  region = var.region
}

# 결제 지표와 Budgets는 us-east-1에서만 제공됩니다.
provider "aws" {
  alias  = "billing"
  region = "us-east-1"
}
