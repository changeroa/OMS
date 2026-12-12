# OMS · 오마이쌀먹

클라우드 무료 티어와 스타트업 크레딧 프로그램을 한곳에 모으고, 무료로 띄울 수 있는 리소스는 과금 가드가 붙은 Terraform 스택으로 제공합니다. 에이전트에게 `이 레포 읽고 <provider> 무료로 세팅해줘`라고 하면 [AGENTS.md](AGENTS.md) 절차대로 세팅합니다.

## 무료 티어·스타트업 프로그램 요약 (조사일 2026-12-12)

| 제공자 | 항상 무료 핵심 | 체험 크레딧 | 스타트업 프로그램 | 카드 필요 | 문서 |
|---|---|---|---|---|---|
| AWS | Lambda 월 100만 요청, DynamoDB 25GB 등 30개 넘음 | 최대 200달러, Free 플랜 6개월 | Activate 최대 200,000달러 | 대부분 불필요 | [aws.md](catalog/aws.md) |
| Google Cloud | e2-micro 1대, Cloud Run 월 200만 요청 | 300달러, 90일 | 최대 350,000달러, 2년 | 필요 | [gcp.md](catalog/gcp.md) |
| Azure | B1S 등 VM 월 750시간(12개월) | 200달러, 30일 | 최대 150,000달러 | 필요 | [azure.md](catalog/azure.md) |
| Oracle | A1 2 OCPU 12GB, Micro VM 2대, 블록 200GB | 300달러, 30일 | Free Tier 안내만 (크레딧 확인 못 함) | 필요 | [oracle.md](catalog/oracle.md) |
| Cloudflare | Workers 하루 10만 요청, R2 10GB, D1, KV | 확인 못 함 | 10,000~350,000달러 | 확인 못 함 | [cloudflare.md](catalog/cloudflare.md) |
| Vercel | Hobby 전송 100GB, 함수 100만 회 (비상업용) | 확인 못 함 | 최대 30,000달러 | 확인 못 함 | [vercel.md](catalog/vercel.md) |
| Netlify | 월 300 크레딧 | 확인 못 함 | 확인 못 함 | 확인 못 함 | [netlify.md](catalog/netlify.md) |
| Supabase | DB 500MB, MAU 50,000, 프로젝트 2개 | 확인 못 함 | 무료 프로그램 확인 못 함 | 확인 못 함 | [supabase.md](catalog/supabase.md) |
| Neon | 프로젝트 100개, 프로젝트당 100 CU-시간과 1GB | 확인 못 함 | 최대 100,000달러 | 불필요 | [neon.md](catalog/neon.md) |
| Fly.io | 월 5달러어치 (카드 등록 시) | 1달러 (카드 없이) | 있음 (금액 확인 못 함) | 5달러는 필요 | [flyio.md](catalog/flyio.md) |
| Render | 월 750시간, Postgres 30일 만료 | 확인 못 함 | 500~100,000달러, 1년 | 확인 못 함 | [render.md](catalog/render.md) |
| GitHub | Actions 월 12달러어치, Codespaces 120시간 | 확인 못 함 | Startups 10,000달러, 12개월 | Startups는 필요 | [github.md](catalog/github.md) |
| DigitalOcean | 정적 사이트 3개 | 5달러, 90일 | Startups 12개월 (신청 중단) | 필요 | [digitalocean.md](catalog/digitalocean.md) |
| IBM Cloud | Lite 상품 40개 넘음 | 200달러, 30일 | 확인 못 함 | 확인 못 함 | [ibm.md](catalog/ibm.md) |
| Alibaba Cloud | 확인 못 함 | 확인 못 함 | 최대 120,000달러 + 토큰 | 확인 못 함 | [alibaba.md](catalog/alibaba.md) |
| Hetzner | 무료 등급 없음 | 확인 못 함 | 확인 못 함 | 해당 없음 | [hetzner.md](catalog/hetzner.md) |

각 제공자 문서(`catalog/<provider>.md`)에 무료 한도, 체험 크레딧, 스타트업 프로그램 신청 체크리스트, 주의할 점, 공식 출처가 있습니다. 공식 페이지에서 확인하지 못한 항목은 "확인 못 함"으로 표시했습니다. 조건은 자주 바뀌니 적용 전에 출처 링크를 다시 확인하세요.

## Terraform 스택

| 경로 | 만드는 것 | 과금 가드 |
| --- | --- | --- |
| `stacks/oci-arm-vm/` | OCI Always Free Ampere A1 VM(최대 2 OCPU, 12GB) + VCN | OCI 예산 + 실지출 1% 경보 |
| `stacks/aws-ec2-free/` | 무료 대상 EC2(t3.micro 기본, 30GB 이하 gp3), SSH 보안 그룹 | AWS Budgets 실지출·예측 경보 |
| `stacks/gcp-e2-micro/` | 무료 리전 e2-micro VM + 30GB 표준 디스크 | Cloud Billing 예산 경보 |
| `stacks/cloudflare-workers-d1/` | Workers 스크립트 + D1 데이터베이스 | Free 플랜은 한도 초과 시 요청이 거부되고 과금되지 않음 |

각 스택은 무료 한도를 넘는 값을 변수 검증으로 막고, 과금 가드를 다른 리소스보다 먼저 만듭니다. 스타트업 프로그램은 Terraform 대상이 아니므로 카탈로그의 신청 체크리스트를 따르세요.

```sh
cd stacks/<스택>
cp terraform.tfvars.example terraform.tfvars   # 값 채우기, 커밋 금지
terraform init
terraform plan                                 # 확인 후에만 apply
```

## 기여

새 스택은 `stacks/<provider>-<resource>/`에 만들고 `terraform fmt -recursive -check`와 `terraform validate`를 통과시키세요. 카탈로그 항목에는 조사일과 공식 출처를 남기세요.
