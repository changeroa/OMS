# Cloudflare
조사일: 2026-12-12

## 항상 무료 / 무료 한도
Workers Free 플랜은 하루 100,000 요청, 요청당 CPU 10ms, 메모리 128MB입니다. Pages 사이트는 무료 플랜에서 파일 20,000개까지이고, 파일 하나는 최대 25MiB입니다. R2는 Standard 스토리지 기준 월 10GB-월, Class A 100만 회, Class B 1,000만 회가 무료이고, egress는 모든 스토리지 클래스에서 무료입니다. D1은 하루 읽기 500만 행, 쓰기 100,000행, 총 저장 5GB, 데이터베이스 10개입니다. KV는 하루 읽기 100,000회, 쓰기, 삭제, 목록 조회가 각각 1,000회, 저장 1GB, 네임스페이스 1,000개입니다.

## 체험 크레딧
따로 정해진 체험 크레딧은 이번에 가져온 페이지에서 확인 못 함.

## 스타트업 프로그램
Cloudflare for Startups는 세 단계입니다. Tier 3는 외부 투자 없이 자기 자금으로 운영하거나 투자 100만 달러 미만인 회사에 10,000달러를 줍니다. Tier 2는 투자 500만 달러 미만이면서 제휴 파트너에게 투자받은 회사에 100,000달러를 줍니다. Tier 1은 500만 달러 넘게 투자받고 제휴 파트너가 투자한 회사에 350,000달러, 계정 매니저, 우선 기술 지원을 줍니다. 크레딧은 사용량 기반 기능에 자동으로 차감됩니다. R2는 단계별로 2,500달러, 5,000달러, 10,000달러가 상한이고, PlanetScale에도 별도 상한이 있으며, Workers AI에는 12월 1일부터 새 규칙이 적용됩니다.

신청 체크리스트
- 투자 규모 증빙과 제휴 파트너 여부 (Tier 2, Tier 1)
- Cloudflare 계정
- 신청 링크: https://www.cloudflare.com/forstartups/

## 주의할 점
Workers Free에서 하루 요청 한도를 넘으면 과금되지 않고 Error 1027을 돌려주며, 한도는 매일 자정(UTC)에 초기화됩니다. 라우트별로 Fail open(Worker를 건너뛰고 원래 요청 처리)과 Fail closed(1027 오류 페이지)를 고를 수 있습니다. D1, KV, R2의 무료 한도 초과 시 동작은 이번 발췌에서 확인 못 함. R2 무료 한도는 Infrequent Access에는 적용되지 않고, R2 Standard 저장 단가가 GB-월당 0.015달러에서 0.0185달러로 바뀐다고 공지되어 있습니다. 예전 상한으로 가입한 스타트업 회원의 상향은 개별 심사입니다. 무료 플랜 가입에 카드가 필요한지는 가져온 공식 페이지에 나오지 않아 확인 못 함.

## 출처
- https://developers.cloudflare.com/workers/platform/limits/ : Workers Free 한도, Error 1027, UTC 자정 초기화, Fail open과 Fail closed
- https://developers.cloudflare.com/workers/platform/pricing/ : Workers Free 포함 범위
- https://developers.cloudflare.com/pages/platform/limits/ : Pages 파일 수와 크기
- https://developers.cloudflare.com/r2/pricing/ : R2 무료 한도, egress 무료, 단가 변경
- https://developers.cloudflare.com/d1/platform/pricing/ : D1 무료 한도
- https://developers.cloudflare.com/kv/platform/pricing/ : KV 무료 한도
- https://www.cloudflare.com/forstartups/ : 스타트업 단계, 조건, 상한
