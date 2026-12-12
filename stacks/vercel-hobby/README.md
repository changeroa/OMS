# Vercel Hobby

**실행 방식:** Terraform · **공식 정보 확인:** 2026-12-12

무료 정적/프런트 호스팅, 개인·비상업용. 한도 초과 시 사용 제한.

## 1딸깍 절차

1. 계정/프로젝트/조직과 플랜을 확인합니다. 신규 등록, 결제수단, 심사, 약관 동의는 사용자 단계입니다. 신청 또는 배포는 별도 승인 없이는 실행하지 않습니다.
2. 아래 공급자별 조건과 콘솔을 대조해서 자격·현재 할당량/잔액·만료·포함 SKU·지역·예상 초과금과 데이터 보관 조건을 기록합니다. 확인되지 않은 혜택은 0으로 놓고 계산합니다.
3. Hobby scope 및 비상업 용도를 확인. VERCEL_API_TOKEN 사용. 포함된 정적 샘플을 공개 배포하므로 사용자 승인 후에만 진행하고, 사용자 저장소나 커스텀 도메인은 연결하지 않습니다. 배포 후 사용자 데이터 없는 샘플인지 확인합니다.
4. 예제 변수 파일을 로컬 `terraform.tfvars`로 복사하고 자리표시자를 바꿉니다. 저장소 루트에서 `bash scripts/plan.sh vercel-hobby`로 plan만 만듭니다. 저장된 plan을 로컬에서 검토하고 비용·공개 범위·변경·정리 계획을 사용자에게 요약합니다.
5. 지금 본 plan에 대한 사용자의 명시적 승인이 있으면 동일한 폴더에서 `terraform apply oms.tfplan`으로 실행합니다. 결과는 콘솔, 실제 상태와 청구 미터로 확인합니다. 정리는 별도 `terraform plan -destroy -out=cleanup.tfplan` 검토와 삭제 승인 후 진행합니다.

## 공식 출처

- https://vercel.com/docs/plans/hobby
- https://vercel.com/legal/terms
- https://vercel.com/docs/limits/fair-use-guidelines
