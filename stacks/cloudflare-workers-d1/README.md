# cloudflare-workers-d1

Workers 스크립트 및 D1 구성은 유지. 대상 계정과 Workers/D1 플랜별 합산 요청·읽기·쓰기·저장 한도를 검증합니다. workers.dev와 미리보기 공개는 기본 비활성입니다. 공개가 승인된 경우만 `enable_public_worker`를 켭니다. 유료 플랜에 자동으로 올리지 않습니다.

1. 선택한 신규 또는 기존 계정에 대해 [가입 안내](../../docs/SIGNUP-WORKFLOW.md)와 검증 단계를 따릅니다. 공식 콘솔에서 실계정, 플랜, 리전/자격, 기존 사용량, 남은 크레딧·만료와 부대요금을 확인합니다.
2. `terraform.tfvars.example`을 로컬에 복사해 입력합니다. 확인을 마쳤을 때만 `account_plan_verified = true`를 설정하세요. 이는 수동 확인 표식이며 실제 사용량 확인 도구나 과금 차단 장치가 아닙니다.
3. `bash scripts/plan.sh cloudflare-workers-d1`로 계획을 만들고, 기존 state의 IP·네트워크·리소스 교체·삭제 여부를 포함한 변경/요금을 검토합니다. 정확히 그 계획에 대한 승인을 받은 후 같은 스택에서 `terraform apply oms.tfplan`을 실행합니다. 이미 배포된 경우 네트워크를 바꾸면 접속이 끊길 수 있으니 자동 반영하지 마세요.

공식 문서:
- https://developers.cloudflare.com/workers/platform/pricing/
- https://developers.cloudflare.com/d1/platform/pricing/
