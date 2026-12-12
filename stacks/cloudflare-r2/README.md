# Cloudflare R2 Standard

**실행 방식:** Terraform · **공식 정보 확인:** 2026-12-12

월 Standard 10GB-month·Class A 100만·Class B 1,000만 무료량. 인터넷 egress 무료, 초과 저장·요청 유료.

## 1딸깍 절차

1. 계정/프로젝트/조직과 플랜을 확인합니다. 신규 등록, 결제수단, 심사, 약관 동의는 사용자 단계입니다. 신청 또는 배포는 별도 승인 없이는 실행하지 않습니다.
2. 아래 공급자별 조건과 콘솔을 대조해서 자격·현재 할당량/잔액·만료·포함 SKU·지역·예상 초과금과 데이터 보관 조건을 기록합니다. 확인되지 않은 혜택은 0으로 놓고 계산합니다.
3. R2 활성화 화면에서 결제 조건을 확인하고 별도 동의를 받은 후 진행. 계정 범위 R2 쓰기용 API 토큰은 CLOUDFLARE_API_TOKEN으로 주입. private Standard 버킷만 생성하고 public access·자동 삭제 옵션은 켜지 않습니다. 총 사용량과 오브젝트 버전·삭제 실패 시 남는 비용을 확인하세요.
4. 예제 변수 파일을 로컬 `terraform.tfvars`로 복사하고 자리표시자를 바꿉니다. 저장소 루트에서 `bash scripts/plan.sh cloudflare-r2`로 plan만 만듭니다. 저장된 plan을 로컬에서 검토하고 비용·공개 범위·변경·정리 계획을 사용자에게 요약합니다.
5. 지금 본 plan에 대한 사용자의 명시적 승인이 있으면 동일한 폴더에서 `terraform apply oms.tfplan`으로 실행합니다. 결과는 콘솔, 실제 상태와 청구 미터로 확인합니다. 정리는 별도 `terraform plan -destroy -out=cleanup.tfplan` 검토와 삭제 승인 후 진행합니다.

## 공식 출처

- https://developers.cloudflare.com/r2/pricing/
