# Neon Free

**실행 방식:** Terraform · **공식 정보 확인:** 2026-12-12

프로젝트당 100 CU-hours·1GB(계정 전체 20GB)·월 전송 5GB, 한도 초과 시 중단.

## 1딸깍 절차

1. 계정/프로젝트/조직과 플랜을 확인합니다. 신규 등록, 결제수단, 심사, 약관 동의는 사용자 단계입니다. 신청 또는 배포는 별도 승인 없이는 실행하지 않습니다.
2. 아래 공급자별 조건과 콘솔을 대조해서 자격·현재 할당량/잔액·만료·포함 SKU·지역·예상 초과금과 데이터 보관 조건을 기록합니다. 확인되지 않은 혜택은 0으로 놓고 계산합니다.
3. Free 조직·리전과 남은 저장량 확인. NEON_API_KEY를 런타임 제공, compute 0.25 CU·유휴 중지 구성. `store_password = "no"` 사용, 관리 콘솔에서 접속 정보 사용. DB 생성 권한과 승인된 클라이언트를 확인하고, 연결문자열은 공유하지 않습니다.
4. 예제 변수 파일을 로컬 `terraform.tfvars`로 복사하고 자리표시자를 바꿉니다. 저장소 루트에서 `bash scripts/plan.sh neon-free`로 plan만 만듭니다. 저장된 plan을 로컬에서 검토하고 비용·공개 범위·변경·정리 계획을 사용자에게 요약합니다.
5. 지금 본 plan에 대한 사용자의 명시적 승인이 있으면 동일한 폴더에서 `terraform apply oms.tfplan`으로 실행합니다. 결과는 콘솔, 실제 상태와 청구 미터로 확인합니다. 정리는 별도 `terraform plan -destroy -out=cleanup.tfplan` 검토와 삭제 승인 후 진행합니다.

## 공식 출처

- https://neon.com/docs/introduction/plans
