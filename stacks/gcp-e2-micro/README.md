# gcp-e2-micro

e2-micro와 10GB pd-standard 사용. 기본/공인 IP 및 프로젝트 공통 SSH 키 대신, 동일 프로젝트·리전의 검토된 기존 사설 서브넷과 OS Login을 사용합니다. 기존 VPC 방화벽, 내부 경로, OS Login 역할을 먼저 확인합니다. 공개 IP 옵션은 제공하지 않습니다. 결제 계정과 무료 사용 합산량, API 권한, 사설 접속 경로와 NAT·로그·egress 비용을 확인하세요.

1. 선택한 신규 또는 기존 계정에 대해 [가입 안내](../../docs/SIGNUP-WORKFLOW.md)와 검증 단계를 따릅니다. 공식 콘솔에서 실계정, 플랜, 리전/자격, 기존 사용량, 남은 크레딧·만료와 부대요금을 확인합니다.
2. `terraform.tfvars.example`을 로컬에 복사해 입력합니다. 확인을 마쳤을 때만 `account_plan_verified = true`를 설정하세요. 이는 수동 확인 표식이며 실제 사용량 확인 도구나 과금 차단 장치가 아닙니다.
3. `bash scripts/plan.sh gcp-e2-micro`로 계획을 만들고, 기존 state의 IP·네트워크·리소스 교체·삭제 여부를 포함한 변경/요금을 검토합니다. 정확히 그 계획에 대한 승인을 받은 후 같은 스택에서 `terraform apply oms.tfplan`을 실행합니다. 이미 배포된 경우 네트워크를 바꾸면 접속이 끊길 수 있으니 자동 반영하지 마세요.

공식 문서:
- https://cloud.google.com/free/docs/free-cloud-features
- https://cloud.google.com/vpc/network-pricing
