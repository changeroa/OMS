# Oracle Cloud (OCI)
조사일: 2026-12-12

## 항상 무료 / 무료 한도
Always Free는 기간 제한이 없습니다. Compute는 AMD 기반 VM.Standard.E2.1.Micro 인스턴스 최대 2대, Arm 기반 Ampere A1(VM.Standard.A1.Flex)은 월 1,500 OCPU 시간과 9,000GB 시간으로 2 OCPU, 12GB 메모리에 해당합니다. 블록 볼륨은 200GB이고, 부트 볼륨은 인스턴스당 최소 47GB입니다. 이 밖에 Object Storage, Archive Storage, Flexible Load Balancer, Autonomous Database 계열, HeatWave, NoSQL Database(Phoenix 리전만), Vault, Email Delivery 등이 Always Free 목록에 있습니다.

## 체험 크레딧
30일 동안 모든 OCI 서비스에 쓸 수 있는 300달러 크레딧입니다. 일부 국가에서만 제공됩니다. 30일이 지나거나 크레딧을 다 쓰면 끝납니다.

## 스타트업 프로그램
Oracle for Startups 공식 페이지는 크레딧 프로그램이 아니라 Free Tier로 시작하라고 안내하고, Developer Center, 비용 비교 자료, 스타트업 레퍼런스 아키텍처를 소개합니다. 별도 스타트업 크레딧의 금액, 자격, 신청 양식은 이 페이지에 없어 확인 못 함.

신청 체크리스트
- Oracle Cloud Free Tier 계정 (페이지가 안내하는 시작점)
- 별도 신청 양식은 확인 못 함
- 안내 페이지: https://www.oracle.com/cloud/oracle-for-startups/

## 주의할 점
가입할 때 신원 확인용으로 신용카드 또는 신용카드처럼 쓰이는 직불카드가 필요하고, PIN 직불카드, 가상 카드, 일회용 카드, 선불카드는 받지 않습니다. 카드에 임시 승인 보류가 걸릴 수 있습니다. 30일 뒤에 아무것도 하지 않으면 Always Free만 남고 자동으로 유료 전환되지 않습니다. 사람당 계정은 하나만 허용됩니다. 30일 넘게 쓰지 않은 계정은 정지되거나 해지될 수 있습니다. 유휴 인스턴스는 회수되는데, 7일 동안 CPU 95번째 백분위 사용률, 네트워크 사용률, 메모리 사용률(A1만)이 모두 20% 미만이면 유휴로 봅니다. Always Free 인스턴스는 홈 리전에만 만들 수 있고, 용량이 부족하면 out of host capacity 오류가 납니다. 춘천 리전에서는 A1을 만들 수 없습니다.

## 출처
- https://www.oracle.com/cloud/free/ : 300달러, 30일, Always Free 목록, 카드 요구, 계정 정책
- https://docs.oracle.com/en-us/iaas/Content/FreeTier/freetier_topic-Always_Free_Resources.htm : Compute 셰이프와 수량, 블록 볼륨, 유휴 회수 기준, 춘천 제외
- https://www.oracle.com/cloud/oracle-for-startups/ : Oracle for Startups 안내 (크레딧 금액 없음)
