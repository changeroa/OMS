terraform {
  required_version = ">= 1.6"
  required_providers {
    cloudflare = {
      source  = "cloudflare/cloudflare"
      version = ">= 5.0, < 6.0"
    }
  }
}

# 토큰은 CLOUDFLARE_API_TOKEN 환경 변수로 넘깁니다. 파일에 적지 마세요.
provider "cloudflare" {}
