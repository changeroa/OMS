# 클라우드/호스팅 가입 요구사항 매트릭스

> 조사일: 2026-12-12. 실제 브라우저로 각 사이트의 가입 페이지를 열어 확인했다. 계정 생성, 데이터 입력, 결제 단계 진입은 하지 않았다.
>
> **증거 등급 표기**
> - **[관찰]**: 가입 첫 화면(비로그인 상태)에서 직접 확인한 항목.
> - **[공식]**: 공식 페이지/문서에 명시된 항목. 출처 URL을 함께 적는다.
> - **[미확인]**: 이메일 인증이나 OAuth 로그인 뒤에만 보이는 단계라 확인하지 못한 항목. 추정으로 채우지 않았다.
>
> **역할: 이 문서가 첫 화면 관찰 필드의 기준(canonical)이다.** 공식 문서 기준의 후속 단계(카드 임시 승인, 본인 확인, 1인 1계정 규정)는 보충 자료인 `catalog/signup-requirements.md`를 본다.
>
> **조사 범위 공개**: 라이브 카탈로그(`catalog/`) 16개 제공자 전부 + 카탈로그 대기 중인 3개(Backblaze, Akamai/Linode, Railway) = 총 19개 가입 페이지를 열었다. GitHub은 첫 시도에서 봇 차단(DataDome)으로 막혀 두 번째 환경에서 확인했다. 어떤 사이트도 첫 화면 이후(이메일 인증/OAuth 이후 단계)는 들어가지 않았으므로, 그 단계의 요구사항은 전부 [미확인]이다.

## 한눈에 보는 표

| 서비스 | 가입 페이지 | 첫 화면에서 요구하는 것 [관찰] | 카드 (가입 중) | 이메일 인증 | 전화/SMS | OAuth 옵션 [관찰] |
|---|---|---|---|---|---|---|
| Oracle Cloud | https://signup.cloud.oracle.com/ | 결제 국가/지역, 이름, 성, 이메일 | [미확인] 후속 단계. 카탈로그는 "필요" 표기 (`catalog/oracle.md`) | [관찰] "Verify my email" 버튼 | [미확인] | 없음 |
| AWS | https://portal.aws.amazon.com/billing/signup | 루트 사용자 이메일, 계정 이름 | [미확인] 후속 단계. 카탈로그는 "대부분 불필요" 표기 (`catalog/aws.md`) | [관찰] "Verify email address" 버튼 | [미확인] | 없음 |
| Google Cloud | https://console.cloud.google.com/freetrial | Google 계정 로그인이 먼저 | [미확인] 결제 프로필 단계. 카탈로그는 "필요" 표기 (`catalog/gcp.md`) | Google 계정이 대체 [공식: 로그인 강제 관찰] | [미확인] | Google 계정 자체가 수단 |
| Microsoft Azure | https://signup.azure.com/ | Microsoft 계정 또는 GitHub 로그인이 먼저 | [미확인] 후속 단계. 카탈로그는 "필요" 표기 (`catalog/azure.md`) | Microsoft 계정이 대체 | [미확인] | GitHub |
| Cloudflare | https://dash.cloudflare.com/sign-up | 이메일 + 비밀번호 | 첫 화면에 카드 입력 없음 [관찰]. 이후 단계 [미확인] | [미확인] | [미확인] | Google, Apple, GitHub |
| Hetzner | https://accounts.hetzner.com/signUp | 이메일 + 비밀번호(+확인), 약관 동의 체크박스 | 첫 화면에 카드 입력 없음 [관찰]. 이후 [미확인] | [미확인] | [미확인] | 없음 |
| DigitalOcean | https://cloud.digitalocean.com/registrations/new | (이메일 경로) 이름, 이메일, 비밀번호 + 약관 동의 체크박스 | 첫 화면에 없음 [관찰]. 카탈로그는 "필요" 표기 (`catalog/digitalocean.md`) | [미확인] | [미확인] | Google, GitHub |
| Render | https://dashboard.render.com/register | 이메일, 또는 OAuth | 첫 화면에 없음 [관찰]. 이후 [미확인] | [미확인] | [미확인] | GitHub, Google, 기타("More options") |
| Vercel | https://vercel.com/signup | OAuth 또는 "Continue with Email" | 첫 화면에 없음 [관찰] | [미확인] | [미확인] | Google, GitHub, ChatGPT, Apple |
| Netlify | https://app.netlify.com/signup | OAuth 또는 "Sign up with email" | 첫 화면에 없음 [관찰] | [미확인] | [미확인] | Google, GitHub, GitLab, Bitbucket |
| GitHub | https://github.com/signup | 이메일, 비밀번호, 사용자명, 국가/지역(필수) | 첫 화면에 없음 [관찰]. 카탈로그는 Startups 프로그램에 "필요" 표기 (`catalog/github.md`) | [미확인] | [미확인] | Google, Apple |
| Neon | https://console.neon.tech/signup | 이메일 + 비밀번호, 또는 OAuth | 첫 화면에 없음 [관찰]. 카탈로그는 "불필요" 표기 (`catalog/neon.md`) | [미확인] | [미확인] | Google, GitHub, ChatGPT |
| Supabase | https://supabase.com/dashboard/sign-up | 이메일 + 비밀번호, 또는 OAuth | 첫 화면에 없음 [관찰] | [미확인] | [미확인] | GitHub, ChatGPT, SSO |
| IBM Cloud | https://cloud.ibm.com/registration | 이메일 + 비밀번호, 또는 Google/Red Hat SSO | 첫 화면에 없음 [관찰] | [관찰] 단계 표시줄에 "Verify email" 단계가 명시 | [미확인] | Google, Red Hat |
| Alibaba Cloud | https://account.alibabacloud.com/register/intl_register.htm | 계정 유형(Enterprise/Individual) 선택이 먼저 | 첫 화면에 없음 [관찰] | [미확인] (다음 단계가 이메일 입력) | [미확인] | Google, GitHub |
| Fly.io | https://fly.io/app/sign-up | Google/GitHub OAuth 또는 이메일 | 첫 화면에 없음 [관찰]. 카탈로그: 월 $5 무료 한도는 카드 등록 시, $1 체험은 카드 없이 (`catalog/flyio.md`) | [미확인] | [미확인] | Google, GitHub |
| Backblaze (B2) | https://www.backblaze.com/sign-up/cloud-storage | 이메일(iframe 폼, 단일 입력란) | **불필요 명시 [관찰]**: 페이지에 "No credit card required" | [미확인] | [미확인] | 없음 |
| Akamai (Linode) | https://login.linode.com/signup | 이메일, 사용자명, 비밀번호, 또는 OAuth | 단계 표시줄에 **Billing 단계가 명시 [관찰]** (Account → Verification → Billing → Success). 카드가 유일한 결제수단인지는 [미확인] | 단계 표시줄에 Verification 단계 [관찰] | [미확인] | Google, GitHub |
| Railway | https://railway.com/login | GitHub/Google OAuth 또는 이메일 | 첫 화면에 없음 [관찰]. 이후 [미확인] | [미확인] | [미확인] | GitHub, Google |

## 사이트별 메모

### Oracle Cloud
첫 화면: 결제 국가/지역, 이름, 성, 이메일 + "Verify my email". 페이지 상단에 "1인당 1개의 무료 계정만 허용, 연락처·결제 정보는 정확하고 본인 동의 하에 사용, 위반 시 계정 정지/해지" 경고 [관찰]. 이메일 인증 이후 단계는 미확인.

### AWS
첫 화면: 루트 사용자 이메일 + AWS 계정 이름 + "Verify email address" [관찰]. 상단에 "최대 6개월 무 비용, $100 크레딧 + 활동으로 최대 $100 추가" 프로모션 배너 [관찰]. 신규 사용자용 Builder ID 가입과 고급(기존 방식) 가입 두 경로가 갈림 [관찰]. 이후 단계는 미확인.

### Google Cloud
진입점이 Google 계정 로그인 [관찰]. 로그인 전에는 가입 폼을 볼 수 없다. 무료 등급 상품 목록은 https://cloud.google.com/free 에 명시(20개 이상 무료 등급 제품, e2-micro 월 1개) [공식]. 무료 체험 활성화의 결제 프로필 단계는 미확인.

### Microsoft Azure
signup.azure.com 은 곧바로 Microsoft 계정 로그인으로 리다이렉트 [관찰]. 계정이 없으면 생성 링크, GitHub 로그인 버튼도 있다 [관찰]. 이후 Azure 프로필 단계는 미확인.

### Cloudflare
이메일 + 비밀번호 폼 [관찰]. 비밀번호 규칙: 8자 이상 + 숫자 1 + 특수문자 1, 앞뒤 공백 불가 [관찰]. 사람 확인(Turnstile) 위젯 있음 [관찰]. 카드/전화 항목은 첫 화면에 없고 이후 단계는 미확인.

### Hetzner
가입 페이지 진입 전 자동 봇 검사(Heray)를 통과해야 한다(수 초 대기 후 자동 리다이렉트) [관찰]. 폼: 이메일 + 비밀번호 2회 입력 + 약관 동의 체크박스 [관찰]. 비밀번호 규칙이 가장 빡빡하다: 12자 이상 + 대소문자 + 숫자 + 특수문자 [관찰]. 이후 단계(결제수단, 본인 확인)는 미확인.

### DigitalOcean
약관 동의 체크박스가 선행 조건: 체크 없이 진행하면 "Agreeing to the terms is required"로 막힌다 [관찰]. 이메일 경로 폼: 이름 + 이메일 + 비밀번호 [관찰]. Google/GitHub OAuth 가능. 이후 단계는 미확인.

### Render
이메일 입력 + "Create account" [관찰]. GitHub/Google OAuth와 "More options" 추가 제공. hCaptcha 보호, Stripe 결제 스크립트가 가입 페이지에 미리 로드됨 [관찰]. 이후 단계는 미확인.

### Vercel
OAuth 중심(Google/GitHub/ChatGPT/Apple) + "Continue with Email" 링크 [관찰]. Sardine 부정사용 검사 스크립트 로드됨 [관찰]. 이후 단계는 미확인.

### Netlify
Google/GitHub OAuth, 이메일, GitLab, Bitbucket 버튼 [관찰]. reCAPTCHA 보호 표시 [관찰]. 이후 단계는 미확인.

### GitHub
Google/Apple OAuth 또는 이메일 + 비밀번호 + 사용자명 + 국가/지역(필수, "규정 준수를 위해 수집"이라고 명시) [관찰]. 비밀번호 규칙: 15자 이상, 또는 8자 이상 + 숫자 + 소문자 [관찰]. 사용자명 규칙: 영숫자와 하이푼만, 하이푼으로 시작/끝 불가 [관찰]. 첫 조사 시 봇 차단(DataDome)으로 막혔다가 다른 환경에서 확인 — 에이전트가 자동으로 열기 까다로운 사이트다. 이후 단계는 미확인.

### Neon
이메일 + 비밀번호 또는 Google/GitHub/ChatGPT OAuth [관찰]. Keycloak 기반 인증 페이지로 리다이렉트됨 [관찰]. 이후 단계는 미확인.

### Supabase
이메일 + 비밀번호 또는 GitHub/ChatGPT/SSO [관찰]. 이후 단계는 미확인.

### IBM Cloud
단계 표시줄 전체가 첫 화면에 보인다: Account information(이메일 + 비밀번호, 또는 Google/Red Hat SSO) → Verify email → Personal information → Account notice → Create account [관찰]. 각 하위 단계의 세부 필드는 미확인.

### Alibaba Cloud
첫 단계가 계정 유형 선택: Enterprise(기업·스타트업·개인사업자, 최대 $5,000 크레딧 안내) 또는 Individual(개인 학습·비상업) [관찰]. Google/GitHub OAuth 가능. 다음 단계가 이메일 입력 페이지로 연결됨 [관찰]. 이후는 미확인.

### Fly.io
Google/GitHub OAuth 또는 이메일 [관찰]. "Let your agent do it" 섹션과 에이전트용 프롬프트 복사 버튼이 가입 페이지에 공식 탑재 [관찰]. 카탈로그 표기: 월 $5 무료 한도는 카드 등록 필요, $1 체험은 카드 없이 가능 (`catalog/flyio.md`). 무료 한도 초과 시 자동 과금 전환 주의.

### Backblaze (B2)
가입 폼이 iframe 안에 있고 이메일 한 칸 + "Get Started Free" 버튼 [관찰]. 페이지에 "No credit card required" 명시 [관찰]. 보이지 않는 reCAPTCHA Enterprise 적용 [관찰].

### Akamai (Linode)
단계 표시줄: Account → Verification → Billing → Success [관찰]. Billing 단계가 가입 절차에 공식 포함된 유일한 서비스지만, 그 단계가 카드만 받는지(다른 결제수단 허용 여부)는 확인하지 못했다 [미확인]. 폼: 이메일 + 사용자명 + 비밀번호, Google/GitHub SSO 가능 [관찰].

### Railway
로그인 페이지가 곧 가입 페이지. GitHub/Google OAuth 또는 이메일 [관찰]. 이후 단계(무료 크레딧, 카드 등록 시점)는 미확인.

## 프로필 항목 ↔ 사이트 매핑 (관찰된 첫 화면 기준)

| 프로필 항목 | 첫 화면에서 요구하는 사이트 [관찰] |
|---|---|
| 이메일 | Oracle, AWS, Cloudflare, Hetzner, DigitalOcean, Render, Neon, Supabase, IBM, Fly.io, Backblaze, Linode, GitHub (Vercel/Netlify/Railway/Alibaba도 이메일 경로 제공) |
| 비밀번호 신설 | Cloudflare, Hetzner, DigitalOcean, Neon, Supabase, IBM, Linode, GitHub |
| 이름 | Oracle(이름/성 분리), DigitalOcean(이름 전체) |
| 국가/지역 | Oracle(결제 국가), GitHub(국가/지역, 필수) |
| 계정 유형(개인/기업) | Alibaba(Individual/Enterprise 선택) |
| Google 계정 OAuth | GCP(필수), Cloudflare, DigitalOcean, Render, Vercel, Netlify, GitHub, Neon, IBM, Alibaba, Fly.io, Linode, Railway |
| GitHub 계정 OAuth | Azure, Cloudflare, DigitalOcean, Render, Vercel, Netlify, Neon, Supabase, Alibaba, Fly.io, Linode, Railway |
| 카드 | 첫 화면에서 요구하는 사이트 없음 [관찰]. Billing 단계가 절차에 명시된 곳: Linode. 카드 필요 시점은 대부분 이메일 인증 이후라 미확인 |

## 에이전트가 알아야 할 한계

- "첫 화면에 카드가 없다"는 "카드가 필요 없다"가 아니다. 대부분의 사이트는 이메일 인증 뒤에 결제 단계를 둔다. 카드 필요 여부를 확정하려면 실제 가입 진행(사용자 승인 필요)이나 공식 문서 확인이 필요하다.
- 전화/SMS 인증은 조사한 19곳 어디에서도 첫 화면에 나타나지 않았다. 나타나지 않았을 뿐이며, 후속 단계 존재 여부는 미확인이다.
- GitHub처럼 봇 차단이 빡빡한 사이트는 에이전트 브라우저에서 가입 페이지조차 안 열릴 수 있다. 그 경우 사용자가 직접 여는 수밖에 없다.
