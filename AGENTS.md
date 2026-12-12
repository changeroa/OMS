# AGENTS.md - 에이전트 1딸깍 가이드

이 레포는 클라우드 무료 티어와 스타트업 크레딧을 정리한 카탈로그(`catalog/`)와, 무료로 띄울 수 있는 리소스의 Terraform 스택(`stacks/`)이다.

## 1딸깍 프롬프트

```
이 레포 읽고 <provider> 무료로 세팅해줘
```

## 이 프롬프트를 받은 에이전트가 할 일

1. `README.md`와 `catalog/<provider>.md`를 읽고 무료 한도와 주의할 점을 먼저 요약한다.
2. 맞는 스택(`stacks/<provider>-*`)을 고른다. 스택이 없는 제공자나 스타트업 프로그램이면 카탈로그의 신청 체크리스트를 안내하고 끝낸다.
3. `variables.tf`에서 모르는 값(계정 ID, 리전, 이메일, SSH 키 등)만 사람에게 묻는다. 추측해서 채우지 않는다.
4. `terraform.tfvars`를 만들고 `terraform init && terraform plan`을 보여 준 뒤, 사람이 승인해야만 `apply`한다.
5. 과금 가드(예산·결제 알람)가 다른 리소스보다 먼저 만들어졌는지 확인한다. 가드를 빼고 적용하지 않는다.
6. 키·토큰·비밀번호·`*.tfvars`·상태 파일은 커밋하지 않는다. 자격 증명은 환경 변수나 공급자 CLI 로그인으로 넘긴다.

## 규칙

- 계정 생성, 결제 수단 등록, 유료 플랜 전환은 사람이 직접 한다.
- 무료 한도를 넘는 값(더 큰 VM, 더 큰 디스크)으로 바꾸지 않는다. 바꿔야 하면 비용을 먼저 알린다.
- 새 스택은 `stacks/<provider>-<resource>/`에 `versions.tf`, `variables.tf`, `main.tf`, `outputs.tf`, `terraform.tfvars.example`을 두고 `terraform fmt`와 `terraform validate`를 통과시킨다.

## 가입 요청이 오면

사용자가 "○○ 가입해줘"라고 하면, 세팅 전에 아래 문서를 먼저 읽고 그대로 따른다.

1. `docs/SIGNUP-WORKFLOW.md` — 가입 절차와 안전 규칙(시크릿은 저장소에서 채우기만, 계정 생성·약관 동의·카드 인증·과금 직전마다 멈춰서 승인, 캡차·SMS·신분 확인은 사람에게 넘기기).
2. `docs/SIGNUP-REQUIREMENTS.md`와 `catalog/signup-requirements.md` — 서비스별로 가입 때 요구하는 것과 사람이 직접 해야 하는 단계.
