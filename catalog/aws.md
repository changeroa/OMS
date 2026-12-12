# AWS
조사일: 2026-12-12

## 항상 무료 / 무료 한도
30개 넘는 서비스가 Free 플랜과 Paid 플랜 모두에서 월 한도 안에서 항상 무료입니다. 대표적으로 Lambda는 월 100만 요청과 400,000GB-초, DynamoDB는 Standard 테이블 기준 저장 25GB와 25 WCU, 25 RCU입니다. 그 밖의 서비스 한도는 Free Tier 페이지의 필터에서 서비스별로 확인하도록 안내하는데, 이번에 가져온 텍스트에는 카드 목록이 렌더링되지 않았습니다. 한도를 넘거나 유료 기능을 쓰면 크레딧이 자동으로 차감됩니다.

예전 방식(Legacy Free Tier)으로 가입한 고객은 가입일부터 12개월 동안 12개월 무료 상품을 쓰고, 그 뒤에는 종량제 요금으로 넘어갑니다. EC2 월 750시간 같은 상품별 수치와 새 제도로 바뀐 날짜(2025-07-15)는 가져온 공식 페이지에 나오지 않아 확인 못 함.

## 체험 크레딧
새 고객은 Free 플랜이든 Paid 플랜이든 가입하면 100달러 크레딧을 받고, 콘솔에서 활동을 마치면 최대 100달러를 더 받아 합계 최대 200달러입니다. Free 플랜 계정은 계정을 연 지 6개월이 지나거나 크레딧을 다 쓰면 끝나며, 둘 중 먼저 오는 쪽이 기준입니다. 크레딧의 유효 기간은 Free Tier 약관에 계정 개설일부터 12개월로 적혀 있습니다. 다만 같은 FAQ 페이지 안에 6개월과 12개월 문구가 함께 있어 공식 자료끼리도 일치하지 않습니다. 약관 쪽인 12개월을 기준으로 보는 편이 안전합니다.

Free 플랜은 서비스 일부만 쓸 수 있고 요금이 붙지 않습니다. 기간이 끝나면 계정에 접근할 수 없게 되며, 만료 통지 후 90일 안에 Paid 플랜으로 올리지 않으면 계정을 닫고 데이터와 리소스를 영구 삭제합니다. Paid 플랜은 모든 서비스를 쓰고 크레딧을 넘는 사용량을 종량제로 내며, 크레딧을 다 써도 계정이 닫히지 않습니다. 단기 체험(Short-term trial)은 Paid 플랜에만 있습니다. Paid 플랜에서 Free 플랜으로 내릴 수는 없습니다.

## 스타트업 프로그램
AWS Activate는 세 단계입니다. Activate Founders는 외부 투자 없이 자기 자금으로 운영하는 회사가 직접 신청하며, 1,000달러로 시작해 선정되면 최대 5,000달러까지 받습니다. Activate Portfolio는 시리즈 B 이전 회사가 대상이고, 액셀러레이터, 엔젤, VC 같은 Activate Provider의 Org ID가 있어야 하며 최대 200,000달러입니다. AWS Credits for AI Startups는 Portfolio 이후 초대제로 운영되고 200,000달러 이상이며, 담당 Account Manager를 통해 진행합니다.

신청 체크리스트
- Paid 플랜 AWS 계정 (Free 플랜 계정은 다른 프로모션 크레딧을 받을 수 없음)
- 자기 자금 운영이면 Founders, 투자사가 있으면 Activate Provider의 Org ID
- 신청 링크: https://aws.amazon.com/startups/credits

## 주의할 점
대부분의 신규 고객은 가입할 때 결제 수단이 필요 없습니다. 다만 신원 확인을 위해 결제 수단을 요구할 수 있습니다. AWS Organizations에 가입하면 Free 플랜이 Paid 플랜으로 자동 전환되고, Free Tier 크레딧을 더는 쓰거나 받을 수 없습니다. Control Tower, APN 가입 등도 자동 전환 조건입니다. Free 플랜은 평가용이라 민감한 데이터를 처리하면 안 됩니다. 무료 제공 리소스를 3개월 동안 쓰지 않으면 30일 통지 후 회수할 수 있습니다. 쓰지 않은 월 한도는 다음 달로 넘어가지 않고, 사용량은 모든 리전을 합산합니다. 크레딧은 계정 하나에만 줍니다.

## 출처
- https://aws.amazon.com/free/ : 200달러 크레딧, 6개월, 상시 무료 30개 넘음, 플랜 비교
- https://aws.amazon.com/free/terms/ : 크레딧 12개월 만료, Free 플랜 종료와 90일 후 삭제, Organizations 자동 전환, 3개월 미사용 회수
- https://aws.amazon.com/free/free-tier-faqs/ : 결제 수단 대부분 불필요, Paid에서 Free로 내릴 수 없음, 6개월과 12개월 문구 혼재
- https://docs.aws.amazon.com/awsaccountbilling/latest/aboutv2/free-tier-plans.html : Free와 Paid 플랜 동작 비교
- https://docs.aws.amazon.com/awsaccountbilling/latest/aboutv2/free-tier.html : 플랜별 무료 상품 종류, 단기 체험은 Paid만
- https://aws.amazon.com/lambda/pricing/ : Lambda 무료 한도
- https://aws.amazon.com/dynamodb/pricing/on-demand/ : DynamoDB 무료 한도
- https://aws.amazon.com/free/legacy/ : Legacy Free Tier 12개월 상품
- https://aws.amazon.com/startups/credits : Activate 단계별 금액과 조건
