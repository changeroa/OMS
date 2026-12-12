# oci-arm-vm

A1 한 대 기본 1 OCPU/6GB·50GB 부트. 홈 리전, AD 용량, A1·스토리지 합산, 미사용 회수와 결제 플랜을 확인하세요. 공인 IP 및 인터넷 게이트웨이는 꺼져 있고 SSH 인바운드도 기본 없음. 사설 연결 경로가 없으면 기본 VM에 외부에서 바로 SSH할 수 없습니다. 인터넷 공개가 필요하면 사용자 승인 후 `enable_public_ipv4`와 검증된 IPv4 /32를 지정하고 가격과 방화벽을 다시 확인하세요.

1. 선택한 신규 또는 기존 계정에 대해 [가입 안내](../../docs/SIGNUP-WORKFLOW.md)와 검증 단계를 따릅니다. 공식 콘솔에서 실계정, 플랜, 리전/자격, 기존 사용량, 남은 크레딧·만료와 부대요금을 확인합니다.
2. `terraform.tfvars.example`을 로컬에 복사해 입력합니다. 확인을 마쳤을 때만 `account_plan_verified = true`를 설정하세요. 이는 수동 확인 표식이며 실제 사용량 확인 도구나 과금 차단 장치가 아닙니다.
3. `bash scripts/plan.sh oci-arm-vm`로 계획을 만들고, 기존 state의 IP·네트워크·리소스 교체·삭제 여부를 포함한 변경/요금을 검토합니다. 정확히 그 계획에 대한 승인을 받은 후 같은 스택에서 `terraform apply oms.tfplan`을 실행합니다. 이미 배포된 경우 네트워크를 바꾸면 접속이 끊길 수 있으니 자동 반영하지 마세요.

공식 문서:
- https://docs.oracle.com/en-us/iaas/Content/FreeTier/freetier_topic-Always_Free_Resources.htm
