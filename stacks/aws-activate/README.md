# AWS Activate

**실행 방식:** 신청 · **공식 정보 확인:** 2026-12-12

창업 10년 이내·Pre-Series B·Paid plan. Founders $1k부터(일부 최대 $5k), Portfolio 추천 Org ID 최대 $200k.

## 1딸깍 절차

1. 계정/프로젝트/조직과 플랜을 확인합니다. 신규 등록, 결제수단, 심사, 약관 동의는 사용자 단계입니다. 신청 또는 배포는 별도 승인 없이는 실행하지 않습니다.
2. 아래 공급자별 조건과 콘솔을 대조해서 자격·현재 할당량/잔액·만료·포함 SKU·지역·예상 초과금과 데이터 보관 조건을 기록합니다. 확인되지 않은 혜택은 0으로 놓고 계산합니다.
3. 창업일, 투자 단계, 기존 Activate 수령액 및 희망 트랙을 확인하세요. Founders는 직접, Portfolio는 승인된 파트너의 Org ID로 신청. 승인 후 Billing Credits에서 확정 잔액·유효기간·제외 상품을 확인한 뒤 [DynamoDB 예제](../aws-free-tier/)를 사용할 수 있습니다. Paid 전환과 초과금은 별도 승인 대상입니다.
4. 이 경로에는 Terraform plan/apply가 없습니다. CLI 변경 목록이나 신청서/콘솔 변경 미리보기를 먼저 보여주고, 승인된 범위에서만 제출 또는 배포합니다. 해당 공급자 Terraform 스택이 따로 있으면 승인·크레딧 활성화 확인 후 연결합니다.

## 공식 출처

- https://aws.amazon.com/startups/credits/
- https://aws.amazon.com/free/free-tier-faqs/
