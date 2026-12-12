# AGENTS.md - 에이전트 1딸깍 가이드

이 레포는 클라우드 무료 티어와 스타트업 크레딧을 정리한 카탈로그(`catalog/`)와, 무료로 띄울 수 있는 리소스의 Terraform 스택(`stacks/`)이다.

## 1딸깍 프롬프트

```
이 레포 읽고 <provider> 무료로 세팅해줘
```

## 이 프롬프트를 받은 에이전트가 할 일

1. `README.md`, `catalog/<provider>.md` 및 [추가 프로그램](catalog/additional-offers.md)에서 목표에 맞는 스택과 비용·약관을 고른다. 콘솔에서 계정/플랜·리전·SKU·합산 사용량·잔액·만료·부대비용을 검증한다. `account_plan_verified`는 해당 스택이 요구하는 경우에만 실제 확인 뒤 true로 설정한다.
2. 맞는 스택(`stacks/<provider>-*`)을 고른다. 스택이 없는 제공자나 스타트업 프로그램이면 카탈로그의 신청 체크리스트를 안내하고 끝낸다.
3. `variables.tf`에서 모르는 값(계정 ID, 리전, 이메일, SSH 키 등)만 사람에게 묻는다. 추측해서 채우지 않는다.
4. 로컬 `terraform.tfvars`를 채우고 `bash scripts/plan.sh <스택>`으로 계획만 저장한다. 변경/삭제/교체, 접속 중단, 가격과 노출 범위를 요약하고, 명시적 승인 후 동일 디렉터리에서 `terraform apply oms.tfplan`을 실행한다. 계정·요금·입력·코드가 바뀌면 재계획과 재승인을 받는다.
5. 예산·결제 알람은 과금 차단 장치가 아니다. 기존 스택의 알림은 유지하되 비용·공개 IP·SSH·공개 웹은 각 스택의 기본값과 명시적 승인으로 관리한다. 승인 없이 유료 전환, 공개 활성화, 더 큰 크기의 대체 배포를 하지 않는다.
6. 키·토큰·비밀번호·`*.tfvars`·상태 파일은 커밋하지 않는다. 자격 증명은 환경 변수나 공급자 CLI 로그인으로 넘긴다.

## 규칙

- 계정 생성·약관 동의·결제 수단 등록·유료 플랜 전환의 최종 승인과 실행은 사람이 한다. 에이전트는 지원되는 안전 저장소를 통해 폼을 채우는 것까지만 하고, 그런 저장소에 접근할 수 없는 환경(OMS/herdr 등)에서는 준비 후 사람에게 넘긴다. 자세한 절차는 `docs/SIGNUP-WORKFLOW.md`를 따른다.
- 무료 한도를 넘는 값(더 큰 VM, 더 큰 디스크)으로 바꾸지 않는다. 바꿔야 하면 비용을 먼저 알린다.
- 새 스택은 `stacks/<provider>-<resource>/`에 `versions.tf`, `variables.tf`, `main.tf`, `outputs.tf`, `terraform.tfvars.example`을 두고 `terraform fmt`와 `terraform validate`를 통과시킨다.

## 가입 요청이 오면

사용자가 "○○ 가입해줘"라고 하면, 세팅 전에 아래 문서를 먼저 읽고 그대로 따른다.

1. `docs/SIGNUP-WORKFLOW.md` — 가입 절차와 안전 규칙(시크릿은 저장소에서 채우기만, 계정 생성·약관 동의·카드 인증·과금 직전마다 멈춰서 승인, 캡차·SMS·신분 확인은 사람에게 넘기기).
2. `docs/SIGNUP-REQUIREMENTS.md`(첫 화면 관찰 필드의 기준)와 `catalog/signup-requirements.md`(공식 문서 기준 후속 단계·약관 보충) — 서비스별로 가입 때 요구하는 것과 사람이 직접 해야 하는 단계.
