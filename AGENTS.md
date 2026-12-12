# AGENTS.md — 에이전트 1딸깍 가이드

이 레포는 "오마이쌀먹(OMS)": 세상의 모든 쌀먹(공짜·초저비용) 인프라를 Terraform으로 정리한 레포다.
사람이 아니라 **에이전트가 읽고 바로 세팅**하는 것을 전제로 한다.

## 1딸깍 프롬프트 (그대로 에이전트에 붙여넣기)

```
이 레포를 읽고, 내가 고른 스택을 실제 환경에 올려줘.
1. README.md와 이 AGENTS.md를 먼저 읽는다.
2. 고른 스택(예: stacks/oci-herdr)의 variables.tf와 terraform.tfvars.example을 보고,
   필요한 값 중 모르는 것만 나에게 하나씩 물어본다. 추측로 채우지 않는다.
3. terraform.tfvars를 만들고 `terraform init && terraform plan`을 보여준다.
4. 내가 plan을 승인하면 `terraform apply`까지 진행한다.
5. 시크릿(키, 토큰, 비밀번호)은 절대 레포에 커밋하지 않는다.
```

## 규칙

- 시크릿 커밋 금지. 예시 값은 `*.example` 파일에만.
- 모르는 값은 placeholder로 두고 사람에게 묻는다. 지어내지 않는다.
- 기존 인프라는 data source로 읽기만 하고, 변경은 새 스택/모듈로 추가한다.
- 새 쌀먹 인프라는 `stacks/<이름>` + 재사용 가능 부분은 `modules/<이름>`에 추가하고 README 목록을 갱신한다.

## 구조

- `stacks/oci-herdr` — Oracle 무료 VM(herdr-core 박스) 스택. OCI 9.16.0 핀, lockfile 포함.
- `modules/oci-existing-instance` — 기존 OCI 인스턴스를 읽기 전용으로 참조하는 모듈.
