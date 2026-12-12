# AWS Free Tier / DynamoDB

**실행 방식:** Terraform · **공식 정보 확인:** 2026-12-12

AWS 신규 고객 Free plan: 최대 $200·최대 6개월. DynamoDB Standard 프로비저닝 한도는 별도. 기존 계정은 신규 혜택 제외.

## 1딸깍 절차

1. 계정/프로젝트/조직과 플랜을 확인합니다. 신규 등록, 결제수단, 심사, 약관 동의는 사용자 단계입니다. 신청 또는 배포는 별도 승인 없이는 실행하지 않습니다.
2. 아래 공급자별 조건과 콘솔을 대조해서 자격·현재 할당량/잔액·만료·포함 SKU·지역·예상 초과금과 데이터 보관 조건을 기록합니다. 확인되지 않은 혜택은 0으로 놓고 계산합니다.
3. Free plan은 가입 $100+활동 최대 $100, 6개월 또는 잔액 소진 중 먼저 오는 때 종료. Paid plan 또는 예전 계정은 가입일·현재 플랜별 조건이 다를 수 있으므로 청구 콘솔의 실제 만료일을 확인하세요. DynamoDB Standard 테이블 1개(1 RCU/1 WCU), 복제·유료 백업 없음. 월 무료 한도는 리전·지급 계정 기준 25 RCU/25 WCU 및 25 GB이므로 다른 리소스와 합산하세요. AWS CLI SSO 또는 최소권한 역할 사용, STS로 대상 계정 확인. Activate 신청을 위해 Free에서 Paid로 자동 전환하지 마세요.
4. 예제 변수 파일을 로컬 `terraform.tfvars`로 복사하고 자리표시자를 바꿉니다. 저장소 루트에서 `bash scripts/plan.sh aws-free-tier`로 plan만 만듭니다. 저장된 plan을 로컬에서 검토하고 비용·공개 범위·변경·정리 계획을 사용자에게 요약합니다.
5. 지금 본 plan에 대한 사용자의 명시적 승인이 있으면 동일한 폴더에서 `terraform apply oms.tfplan`으로 실행합니다. 결과는 콘솔, 실제 상태와 청구 미터로 확인합니다. 정리는 별도 `terraform plan -destroy -out=cleanup.tfplan` 검토와 삭제 승인 후 진행합니다.

## 공식 출처

- https://aws.amazon.com/free/free-tier-faqs/
- https://aws.amazon.com/dynamodb/pricing/
