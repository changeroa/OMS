# 제공자별 가입 요구사항

> **역할: 이 문서는 보충 자료다.** 가입 첫 화면에서 관찰된 필드의 기준(canonical)은 `docs/SIGNUP-REQUIREMENTS.md`다. 이 문서는 공식 문서 기준의 후속 단계(카드 임시 승인, 본인 확인, 1인 1계정 규정)와 사람이 직접 해야 하는 단계를 정리한다. 둘이 다르면 첫 화면 필드는 `docs/SIGNUP-REQUIREMENTS.md`를 따른다.
>
조사일: 2026-12-12. 방법: 자동화 브라우저(조사용 프로필)로 각 가입 페이지를 직접 열어 첫 화면의 입력 칸, 보안 위젯(iframe), 안내 문구를 기록했다. 계정을 만들거나 카드·개인정보를 넣지 않았으므로, 이메일 인증 뒤의 단계(전화, 카드, 신원 확인)는 화면으로 확인하지 못했다. 그런 단계는 공식 문서에 적힌 내용을 옮기고 "문서 기준"으로 표시했으며, 문서로도 확인하지 못한 것은 "확인하려면 실제 제출 필요"로 남겼다.

## 요약 표

| 제공자 | 첫 화면 입력 | 이메일 인증 | 전화/SMS | 카드 | 카드 임시 승인 | 봇 탐지·CAPTCHA (화면 확인) | 신원 확인(KYC) | 1인 1계정 |
|---|---|---|---|---|---|---|---|---|
| AWS | 루트 이메일, 계정 이름 | 있음 ("Verify email address") | 확인하려면 실제 제출 필요 | 새 가입은 대부분 불필요, 추가 확인 시 요청 (문서 기준) | 1달러, 3~5일 (문서 기준) | 첫 화면에서는 위젯 없음 | 확인하려면 실제 제출 필요 | 기존 계정이 있으면 무료 혜택 제외 (문서 기준) |
| Google Cloud | Google 계정 로그인 | Google 계정으로 대체 | 확인하려면 실제 제출 필요 | 필요 (문서 기준) | 0~1달러 (문서 기준) | 로그인된 프로필에서는 가입 첫 화면 확인 불가 | 나라에 따라 은행 계좌 확인 (문서 기준) | 1인당 300달러 크레딧 한 번 (문서 기준) |
| Azure | Microsoft 계정 이메일 | Microsoft 계정 단계 | SMS (문서 기준) | 필요, 선불카드 불가 (문서 기준) | 있음 (문서 기준) | HUMAN Security(PerimeterX), fpt.live.com 지문 수집 | 확인하려면 실제 제출 필요 | 신규 고객만 (문서 기준) |
| Oracle Cloud | 청구 국가, 이름, 성, 이메일 | 있음 ("Verify my email") | 대부분 휴대폰 필요 (문서 기준) | 대부분 필요 (문서 기준) | 확인하려면 실제 제출 필요 | 첫 화면에서는 위젯 없음 | 확인하려면 실제 제출 필요 | 명시: 1인 1계정, 여러 개 만들기 금지 |
| Cloudflare | 이메일, 비밀번호, 필수 동의 3개 | 확인하려면 실제 제출 필요 | 확인하려면 실제 제출 필요 | 가입에는 없음 | 해당 없음 | "Let us know you are human" (Turnstile) | 없음 | 확인 못 함 |
| Vercel | Google/GitHub/ChatGPT/Apple 또는 이메일 | 이메일 코드 (확인하려면 실제 제출 필요) | 확인하려면 실제 제출 필요 | 가입에는 없음 | 해당 없음 | Sardine 기기 지문 수집 | 없음 | 확인 못 함 |
| Netlify | Git 제공자 또는 이메일+비밀번호 | 확인하려면 실제 제출 필요 | 확인하려면 실제 제출 필요 | 가입에는 없음 | 해당 없음 | reCAPTCHA Enterprise (보이지 않는 방식) | 없음 | 확인 못 함 |
| Supabase | GitHub/ChatGPT/SSO 또는 이메일+비밀번호 | 확인하려면 실제 제출 필요 | 없음으로 보임 | 가입에는 없음 | 해당 없음 | hCaptcha (보이지 않는 방식) | 없음 | 확인 못 함 |
| Neon | ChatGPT/Google/GitHub 또는 이메일+비밀번호 | 확인하려면 실제 제출 필요 | 없음으로 보임 | 불필요 | 해당 없음 | 첫 화면에서는 위젯 없음 (Keycloak) | 없음 | 확인 못 함 |
| Fly.io | Google/GitHub/이메일, 또는 에이전트용 프롬프트 | 확인하려면 실제 제출 필요 | 확인하려면 실제 제출 필요 | 1달러 시작 크레딧은 카드 불필요, 월 5달러 혜택은 카드 필요 (문서 기준) | 10달러 미만 사전 승인 후 바로 취소 (문서 기준) | Stripe 위젯 | 없음 | 확인 못 함 |
| Render | 이메일+비밀번호 또는 GitHub/Google/GitLab/Bitbucket | 확인하려면 실제 제출 필요 | 확인하려면 실제 제출 필요 | 가입에는 없음 | 해당 없음 | hCaptcha (보이지 않는 방식) | 없음 | 확인 못 함 |
| DigitalOcean | 약관 동의 후 Google/GitHub/이메일 | 확인하려면 실제 제출 필요 | 확인하려면 실제 제출 필요 | 리소스를 만들기 전 필요 (문서 기준) | 확인하려면 실제 제출 필요 | 첫 화면에서는 위젯 없음 | 확인하려면 실제 제출 필요 | 확인 못 함 |
| GitHub | 이메일, 비밀번호, 사용자 이름 | 있음 (이메일 코드) | 없음으로 보임 | 무료 가입에는 없음 | 해당 없음 | 페이지 진입부터 DataDome 차단 화면, 이후 Octocaptcha | 없음 | 확인 못 함 |
| IBM Cloud | 이메일, 비밀번호 → 이메일 인증 → 개인정보 | 있음 ("Verify email") | 확인하려면 실제 제출 필요 | 필요, 일회용 카드 불가 (문서 기준) | 있음, 24~72시간 내 해제 (문서 기준) | 첫 화면에서는 위젯 없음 | 일부 나라는 VAT 등 세금 번호 필요 (문서 기준) | 확인 못 함 |
| Alibaba Cloud | 확인 못 함 (가입 폼 iframe이 "System busy") | 확인 못 함 | 확인 못 함 | 확인 못 함 | 확인 못 함 | 확인 못 함 | 확인 못 함 | 확인 못 함 |
| Hetzner | 이메일, 비밀번호 두 번, 약관 동의 | 확인하려면 실제 제출 필요 | 확인하려면 실제 제출 필요 | 첫 주문 시 위험 심사 (문서 기준) | 해당 없음 (선불 충전으로 대신할 수 있음) | 첫 화면에서는 위젯 없음 | 심사 결과에 따라 신분증 사본 또는 카드 선불 (문서 기준) | 직원이 수동 심사, VPN·무료 메일 비권장 (문서 기준) |

"없음으로 보임"은 가입 화면과 문서 어디에도 해당 단계가 나오지 않는다는 뜻이며, 실제 제출 후에는 달라질 수 있다.

## 사람이 직접 해야 하는 단계

자동 가입 흐름에서 에이전트가 넘길 수 없고 사람이 처리해야 하는 단계다.

| 제공자 | 사람 몫 |
|---|---|
| AWS | 이메일 인증 코드 확인(받은 편지함 자동화 가능), 카드를 요청받을 경우 3DS 승인, 전화 인증 시 실제 휴대폰 |
| Google Cloud | Google 계정 로그인과 2단계 인증, 카드 3DS 승인, 나라에 따라 은행 계좌 확인 |
| Azure | Microsoft 계정 생성 시 HUMAN 봇 탐지 챌린지, SMS 인증(실제 휴대폰), 카드 3DS 승인 |
| Oracle Cloud | SMS 인증(실제 휴대폰), 카드 3DS 승인. 1인 1계정 규정 때문에 같은 사람으로 여러 계정을 만들면 안 됨 |
| Cloudflare | Turnstile이 통과시키지 않으면 사람 확인 |
| Vercel | 소셜 로그인 승인 또는 이메일 코드. Sardine 지문 수집이 자동화를 거르면 사람이 직접 |
| Netlify | reCAPTCHA가 챌린지를 띄우면 사람 확인 |
| Supabase | hCaptcha가 챌린지를 띄우면 사람 확인 |
| Neon | 없음으로 보임 (이메일 인증만, 받은 편지함 자동화 가능) |
| Fly.io | 브라우저 승인 한 번(`fly auth signup`이 열어 주는 페이지). 카드 추가 시 3DS |
| Render | hCaptcha가 챌린지를 띄우면 사람 확인 |
| DigitalOcean | 카드 등록 시 3DS 승인, 추가 신원 확인이 뜨면 사람 |
| GitHub | DataDome 차단 화면과 Octocaptcha 퍼즐. 자동화로 넘기기 가장 어려움 |
| IBM Cloud | 카드 3DS 승인, 해당 나라면 세금 번호 |
| Alibaba Cloud | 확인 못 함. 페이지가 열리면 다시 조사해야 함 |
| Hetzner | 수동 심사 대기, 요청 시 신분증 업로드 또는 선불 결제 |

## 제공자별 메모

AWS는 가입 방식이 둘로 나뉜다. 새 방식("Sign up for AWS (new)")은 대부분 결제 수단 없이 시작하고, 고급 방식은 계정 설정을 처음부터 직접 정한다. 카드를 요청받으면 1달러를 3~5일간 묶어 둔다. 출처: https://docs.aws.amazon.com/accounts/latest/reference/sign-in-new.html, https://aws.amazon.com/resources/create-account/

Google Cloud는 조사에 사용한 브라우저 프로필이 이미 로그인된 상태라 `console.cloud.google.com/freetrial`가 로그인 이후 화면으로 바로 이동했고, 로그인 전 새 사용자 가입 화면은 이 프로필로 볼 수 없었다. 체험판은 카드 같은 결제 수단이 필요하고, 0~1달러 임시 승인이 걸리며, 크레딧은 한 사람에게 한 번만 준다. 출처: https://cloud.google.com/free/docs/free-cloud-features

Azure 가입은 Microsoft 계정 로그인에서 시작한다. `signup.live.com`은 이메일 한 칸이지만 HUMAN Security(`iframe.hsprotect.net`)와 `fpt.live.com` 지문 수집을 함께 불러온다. 문서에는 전화번호, 선불이 아닌 신용·체크카드, Microsoft 또는 GitHub 계정이 필요하고 임시 승인이 걸린다고 되어 있다. 출처: https://azure.microsoft.com/en-us/pricing/offers/ms-azr-0017g, https://learn.microsoft.com/en-us/azure/cost-management-billing/troubleshoot-subscription/troubleshoot-azure-sign-up

Oracle은 첫 화면에 "One Oracle Cloud Free Trial or Always Free account is permitted per person. Creating or attempting to create multiple free accounts is prohibited."라고 적혀 있고, 연락처와 결제 정보는 정확해야 한다고 명시한다. 가입 중 고르는 홈 리전에서만 Always Free 자원을 만들 수 있다. 출처: https://www.oracle.com/cloud/free/, https://docs.oracle.com/en/learn/cloud_free_tier/index.html

Cloudflare는 한국어 지역 기준으로 필수 동의 3개(약관, 개인정보 수집·이용, 국외 이전)와 선택 동의 1개가 있다.

Fly.io는 에이전트 가입을 공식으로 지원한다. 가입 페이지의 "Let your agent do it"이 에이전트용 프롬프트를 주고, https://fly.io/agents.md 가 에이전트에게 `fly auth signup`을 실행하고 사람이 브라우저에서 승인하게 하라고 안내한다. 승인 단계를 우회하지 말라고 명시되어 있다. 카드 없이 1달러 시작 크레딧(최대 7일, Machine 3대, 5분 뒤 정지)으로 시작한다. 출처: https://fly.io/agents.md, https://fly.io/docs/about/billing/

DigitalOcean은 가입하면 5달러 크레딧(90일)이 자동으로 붙지만, 리소스를 만들려면 유효한 결제 수단을 먼저 등록해야 한다. 출처: https://docs.digitalocean.com/platform/billing/signup-credit/

GitHub은 브라우저로 가입 페이지를 열자마자 DataDome(`geo.captcha-delivery.com`) 차단 화면이 먼저 나왔고, 다시 열었을 때 폼이 보였지만 Octocaptcha(`octocaptcha.com/datadome`)가 붙어 있었다. 이번 조사에서 자동화를 가장 강하게 막는 곳이다.

IBM Cloud는 2021년 10월 25일 이후 새 계정을 모두 종량제로 만들고, 신원 확인용으로 신용카드가 필요하다(Visa·Mastercard 체크카드는 되지만 일회용 번호는 안 됨). 임시 승인은 24~72시간 안에 풀린다. 일부 나라는 개인 계정에도 VAT 같은 세금 번호가 필요하다. 출처: https://cloud.ibm.com/docs/account?topic=account-accountfaqs

Alibaba Cloud는 `account.alibabacloud.com/register/intl_register.htm`이 폼을 iframe(`passport.alibabacloud.com/register/enter_reg.htm`)으로 불러오는데, 이 브라우저에서는 폼이 그려지지 않았고 iframe 주소를 직접 열면 "System busy"(ERROR_GENERAL_ILLEGAL_PARAM)가 나왔다. 요구사항을 확인하지 못했고 다시 조사해야 한다.

Hetzner는 계정을 만들 때 이메일과 비밀번호(12자 이상, 대소문자·숫자·특수문자)만 받는다. 이후 직원이 위험 심사를 하고, 신분증 사본이나 본인 카드 선불 결제를 요구할 수 있다. 무료 메일과 VPN 사용은 권하지 않는다. 출처: https://docs.hetzner.com/general/security-and-identify/fraud-prevention-faq/

## 자동 가입 관련 약관

공식 문서에서 자동 가입을 직접 허용한 곳은 Fly.io뿐이다(에이전트용 가입 안내 제공, 사람의 브라우저 승인 필요). Oracle은 1인 1계정과 정확한 정보 입력을 명시하고, Google Cloud는 크레딧을 한 사람에게 한 번만 주며, Hetzner는 수동 심사를 한다. 나머지 제공자의 가입 화면에는 자동 가입에 대한 문구가 없었고, 이용약관 전문은 이번 조사에서 읽지 않았다.

## 증거

스크린샷과 원본 수집 데이터는 조사한 머신의 로컬 수집 디렉터리에 있다. pass1.json은 16곳의 첫 화면, pass2.json은 재시도와 이메일 가입 화면, pass3.json은 Alibaba와 Microsoft 계정 화면이다. 저장소에는 넣지 않았다.

