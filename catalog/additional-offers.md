# 추가 프로그램 및 설치 템플릿

2026-12-12 공식 문서 확인. [기존 공급자 표](README-table.md) 및 가입 안내는 별도로 유지합니다. 실제 혜택/잔액과 비용은 실행 시 다시 확인합니다.

| 프로그램 | 실행 | 무료 범위·자격·주의점 |
| --- | --- | --- |
| [AWS Free Tier / DynamoDB](../stacks/aws-free-tier/) | Terraform | AWS 신규 고객 Free plan: 최대 $200·최대 6개월. DynamoDB Standard 프로비저닝 한도는 별도. 기존 계정은 신규 혜택 제외. |
| [AWS Activate](../stacks/aws-activate/) | 신청 | 창업 10년 이내·Pre-Series B·Paid plan. Founders $1k부터(일부 최대 $5k), Portfolio 추천 Org ID 최대 $200k. |
| [Google Cloud Run](../stacks/gcp-cloud-run/) | Terraform | 무료 할당량이 있는 요청 기반 컨테이너 호스팅(월 요청 200만 건 포함). CPU·메모리·전송 등은 별도 한도. |
| [Google for Startups Cloud Program](../stacks/gcp-startups/) | 신청 | Start 최대 $2k/1년. 적격 투자 유치 Scale 최대 $200k, AI-first 최대 $350k/2년. 2년 차는 20% 적용. |
| [Azure Free Account](../stacks/azure-free-account/) | Terraform | 신규 고객 $200/30일과 일부 서비스 12개월 무료량. 사용 계속하려면 유료 종량제 전환 필요. |
| [Microsoft for Startups](../stacks/azure-startups/) | 신청 | 승인된 스타트업: 사업 검증으로 최대 $5k, 실사용·성장으로 최대 $150k 단계적 잠금 해제. 투자자 추천 혜택 별도. |
| [Cloudflare R2 Standard](../stacks/cloudflare-r2/) | Terraform | 월 Standard 10GB-month·Class A 100만·Class B 1,000만 무료량. 인터넷 egress 무료, 초과 저장·요청 유료. |
| [Cloudflare for Startups](../stacks/cloudflare-startups/) | 신청 | 단계별 $10k/$100k/최대 $350k, 최대 1년. 적격 서비스·상한 별도, 신규 지원 Workers AI 제외. |
| [Railway Free](../stacks/railway-free/) | CLI | 신규 $5/30일 체험 뒤 Free 월 $5, 카드 불필요. 휴면과 프로젝트·리소스 제한. |
| [Render Free Web Service](../stacks/render-free/) | Terraform | 워크스페이스 월 750 무료 인스턴스 시간, 15분 유휴 시 절전. 운영·영구 디스크에는 부적합. |
| [Render for Startups](../stacks/render-startups/) | 신청 | 신규 적격 기업 대상 1년 크레딧. Prototype $500, 파트너/투자/AI 트랙 최대 $100k. |
| [Vercel Hobby](../stacks/vercel-hobby/) | Terraform | 무료 정적/프런트 호스팅, 개인·비상업용. 한도 초과 시 사용 제한. |
| [Vercel for Startups](../stacks/vercel-startups/) | 신청 | 심사 대상에 Enterprise 접근과 최대 $30k Flexible Commitment Amount. Hobby와 별개이며 계약 유형 확인 필요. |
| [Netlify Free](../stacks/netlify-free/) | CLI | 신규 크레딧형 Free는 월 300 크레딧 하드 한도. 빌드·트래픽 등 공유. |
| [Hetzner Cloud](../stacks/hetzner-cloud/) | Terraform | 무료 아님. 저가 종량제 VPS, 서버·리전·재고·IPv4·부가세 따라 달라짐. |
| [DigitalOcean Startups](../stacks/digitalocean-startups/) | Terraform | 신규 접수 중단(2027년 초 개편 예정). 기존 승인 팀 전용 Droplet 예제. |
| [Scaleway Startup Program](../stacks/scaleway-startups/) | 신청 | Founders 최대 €1k/1년, Early Stage €9k/6개월, Growth €36k/12개월. 단계별 지급. |
| [OVHcloud Startup Program](../stacks/ovhcloud-startups/) | 신청 | 글로벌 페이지 Start €10k·Scale 최대 €100k/12개월. 현지 포털·심사별 바우처 상이. |
| [Vultr Free Tier](../stacks/vultr-free-tier/) | 신청 | 승인 후 무료 1 vCPU·512MB·10GB·IPv4. 조기 액세스 및 Miami·Seattle·Frankfurt 제한. |
| [Akamai Cloud / Linode 체험](../stacks/akamai-trial/) | Terraform | 신규 적격 고객 $100 크레딧. 결제수단 필요, GPU 제외, 초과·만료 후 표준 요금. |
| [NAVER Cloud 신규 / Greenhouse](../stacks/naver-cloud/) | 신청 | 신규 최대 30만원, 제휴 ACC/VC 등 적격 스타트업 Greenhouse 최대 1억원 분할 지급. |
| [NHN Cloud 스타트업 성장 지원](../stacks/nhn-startups/) | 신청 | 선정 시 첫 만남 1,000만원 또는 성장 단계별 최대 5,400만원. 지원 한도 소진 시 종료 가능. |
| [카카오클라우드 신규 / PoC / 이전](../stacks/kakao-cloud/) | 신청 | 신규 가입 3개월 내 신청 시 30만원 상당. PoC·마이그레이션은 별도 심사. |
| [Alibaba Cloud Startup Catalyst](../stacks/alibaba-startups/) | 신청 | 창업 10년 내 투자 유치 기업, $1k/$20k/$100k 단계, 누적 최대 $120k. 마켓플레이스·선불 등 제외. |
| [Tencent Cloud Startup Program](../stacks/tencent-startups/) | 신청 | VC 후원 스타트업 대상 심사형 할인·재정 지원, 공개 일괄 금액 없음. |
| [Supabase Free](../stacks/supabase-free/) | Terraform | Free 조직에서 최대 활성 프로젝트 2개, DB 500MB/프로젝트. 비활동 1주일 후 일시정지 가능. |
| [Neon Free](../stacks/neon-free/) | Terraform | 프로젝트당 100 CU-hours·1GB(계정 전체 20GB)·월 전송 5GB, 한도 초과 시 중단. |
| [Upstash Redis Free](../stacks/upstash-free/) | 콘솔 | 가격표 Free 250MB·전송 10GB·월 50만 명령. Free가 실제 선택 가능한 계정에서만. |
| [Backblaze B2](../stacks/backblaze-b2/) | Terraform | 처음 10GB 저장 무료, 월평균 저장량 3배까지 egress 무료. 이후 종량제. |
| [Firebase Spark](../stacks/firebase-spark/) | CLI | 카드 없이 Spark, 무료 Hosting 저장 10GB 등 제품별 무료량. 일부 기능은 Blaze 필요. |
| [GitHub Pages](../stacks/github-pages/) | 콘솔 | GitHub Free는 공개 저장소에서 정적 Pages. 1GB 사이트·월 100GB 소프트 한도, 상업 SaaS/거래 용도 금지. |
| [Azure for Students / GitHub Student Pack](../stacks/student-programs/) | 신청 | 적격 18세 이상 Azure 학생 $100/12개월, 카드 불필요. GitHub Pack은 학생 인증 및 항목별 조건. |
| [Runpod Startup Program](../stacks/runpod-startups/) | 신청 | 적격 AI 스타트업 Starter $1k, 검증 VC Venture $5k. Growth는 선수금 약정으로 무료 아님. |
| [NVIDIA Inception](../stacks/nvidia-inception/) | 신청 | 스타트업 가입/파트너 혜택. 일정액의 클라우드 GPU 크레딧을 모든 회원에게 보장하지 않음. |
| [K-Startup 국내 모집 공고](../stacks/k-startup-watchlist/) | 탐색 | 국내 정부/기관 공고 탐색. 공고별 모집기간·자격·자부담이 달라 상시 크레딧 아님. |
| [Alibaba Cloud Free Trial](../stacks/alibaba-free-trial/) | 콘솔 | 신규 대상 제품/솔루션별 체험, 지원 결제수단 필요. ECS 등은 신규 컴퓨팅 사용자 조건. |
| [Tencent Cloud Free Tier](../stacks/tencent-free-tier/) | 콘솔 | 공식 포털에 30개 이상 제품별 체험, Lighthouse/CVM 최대 3개월 상품 표기. 실제 자격과 한도는 상품별. |
