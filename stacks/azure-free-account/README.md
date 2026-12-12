# Azure Free Account

**실행 방식:** Terraform · **공식 정보 확인:** 2026-12-12

신규 고객 $200/30일과 일부 서비스 12개월 무료량. 사용 계속하려면 유료 종량제 전환 필요.

## 1딸깍 절차

1. 계정/프로젝트/조직과 플랜을 확인합니다. 신규 등록, 결제수단, 심사, 약관 동의는 사용자 단계입니다. 신청 또는 배포는 별도 승인 없이는 실행하지 않습니다.
2. 아래 공급자별 조건과 콘솔을 대조해서 자격·현재 할당량/잔액·만료·포함 SKU·지역·예상 초과금과 데이터 보관 조건을 기록합니다. 확인되지 않은 혜택은 0으로 놓고 계산합니다.
3. Azure CLI 등으로 적격 구독에 로그인하고 Microsoft.Compute·Microsoft.Network 사전 등록과 B1s 재고를 확인합니다. 사설 Linux B1s, Premium SSD 30GiB OS 디스크, 네트워크만 생성합니다. 배포 전 무료 서비스 미터에서 Linux VM·해당 디스크 각각의 포함 여부 확인, 불명확하면 디스크까지 비용 견적에 포함. 공인 IP·Bastion·NAT·자동 outbound 없음. 사설 접속 경로가 없으면 접속을 보장하지 않습니다. 계정·구독을 유료로 전환하지 마세요.
4. 예제 변수 파일을 로컬 `terraform.tfvars`로 복사하고 자리표시자를 바꿉니다. 저장소 루트에서 `bash scripts/plan.sh azure-free-account`로 plan만 만듭니다. 저장된 plan을 로컬에서 검토하고 비용·공개 범위·변경·정리 계획을 사용자에게 요약합니다.
5. 지금 본 plan에 대한 사용자의 명시적 승인이 있으면 동일한 폴더에서 `terraform apply oms.tfplan`으로 실행합니다. 결과는 콘솔, 실제 상태와 청구 미터로 확인합니다. 정리는 별도 `terraform plan -destroy -out=cleanup.tfplan` 검토와 삭제 승인 후 진행합니다.

## 공식 출처

- https://azure.microsoft.com/en-us/pricing/purchase-options/azure-account
- https://learn.microsoft.com/en-us/azure/cost-management-billing/manage/create-free-services
- https://azure.microsoft.com/en-us/pricing/free-services
