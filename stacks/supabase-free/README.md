# Supabase Free

**실행 방식:** Terraform · **공식 정보 확인:** 2026-12-12

Free 조직에서 최대 활성 프로젝트 2개, DB 500MB/프로젝트. 비활동 1주일 후 일시정지 가능.

## 1딸깍 절차

1. 계정/프로젝트/조직과 플랜을 확인합니다. 신규 등록, 결제수단, 심사, 약관 동의는 사용자 단계입니다. 신청 또는 배포는 별도 승인 없이는 실행하지 않습니다.
2. 아래 공급자별 조건과 콘솔을 대조해서 자격·현재 할당량/잔액·만료·포함 SKU·지역·예상 초과금과 데이터 보관 조건을 기록합니다. 확인되지 않은 혜택은 0으로 놓고 계산합니다.
3. Free 조직·리전과 프로젝트 슬롯 확인. SUPABASE_ACCESS_TOKEN으로 인증. `TF_VAR_database_password`는 안전한 저장소에서 plan과 apply 양쪽 런타임에 전달합니다. Terraform write-only 필드 사용, 예제·plan·state에 암호를 남기지 않도록 검증하고 브라우저나 콘솔에서 retrieved keys를 공개하지 마세요. 프로젝트 삭제 시 DB 데이터는 별개로 백업해야 합니다.
4. 예제 변수 파일을 로컬 `terraform.tfvars`로 복사하고 자리표시자를 바꿉니다. 저장소 루트에서 `bash scripts/plan.sh supabase-free`로 plan만 만듭니다. 저장된 plan을 로컬에서 검토하고 비용·공개 범위·변경·정리 계획을 사용자에게 요약합니다.
5. 지금 본 plan에 대한 사용자의 명시적 승인이 있으면 동일한 폴더에서 `terraform apply oms.tfplan`으로 실행합니다. 결과는 콘솔, 실제 상태와 청구 미터로 확인합니다. 정리는 별도 `terraform plan -destroy -out=cleanup.tfplan` 검토와 삭제 승인 후 진행합니다.

## 공식 출처

- https://supabase.com/pricing
