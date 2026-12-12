# Upstash Redis Free

**실행 방식:** 콘솔 · **공식 정보 확인:** 2026-12-12

가격표 Free 250MB·전송 10GB·월 50만 명령. Free가 실제 선택 가능한 계정에서만.

## 1딸깍 절차

1. 계정/프로젝트/조직과 플랜을 확인합니다. 신규 등록, 결제수단, 심사, 약관 동의는 사용자 단계입니다. 신청 또는 배포는 별도 승인 없이는 실행하지 않습니다.
2. 아래 공급자별 조건과 콘솔을 대조해서 자격·현재 할당량/잔액·만료·포함 SKU·지역·예상 초과금과 데이터 보관 조건을 기록합니다. 확인되지 않은 혜택은 0으로 놓고 계산합니다.
3. 공식 콘솔에서 Free를 명시적으로 선택하고 auto-upgrade 및 Prod Pack을 켜지 않습니다. Free가 보이지 않으면 중단합니다. 현재 Terraform 공급자는 Free 플랜을 명시할 수 없고 API 기본값이 계정에 따라 유료가 될 수 있어, 이 저장소에서는 콘솔 체크리스트만 제공합니다.
4. 이 경로에는 Terraform plan/apply가 없습니다. CLI 변경 목록이나 신청서/콘솔 변경 미리보기를 먼저 보여주고, 승인된 범위에서만 제출 또는 배포합니다. 해당 공급자 Terraform 스택이 따로 있으면 승인·크레딧 활성화 확인 후 연결합니다.

## 공식 출처

- https://upstash.com/pricing
- https://upstash.com/docs/devops/developer-api/redis/create_database_global
