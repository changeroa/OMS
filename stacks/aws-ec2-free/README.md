# aws-ec2-free

기본은 사설 IPv4만 사용. 대상 AWS 계정 ID와 기존 리전 서브넷·SSH 접속원 /32를 확인합니다. `assign_public_ip`는 비용 및 공개 접근을 승인받을 때만 설정합니다. AWS Free/유료/기존 계정 플랜, AMI·인스턴스·gp3 EBS·IPv4·전송 및 총 사용량을 각각 확인하세요. 대상 서브넷의 기존 연결·라우팅 및 IPv6 할당 정책을 검토하세요. `allowed_account_ids`로 리소스/예산 프로바이더 계정을 제한합니다.

1. 선택한 신규 또는 기존 계정에 대해 [가입 안내](../../docs/SIGNUP-WORKFLOW.md)와 검증 단계를 따릅니다. 공식 콘솔에서 실계정, 플랜, 리전/자격, 기존 사용량, 남은 크레딧·만료와 부대요금을 확인합니다.
2. `terraform.tfvars.example`을 로컬에 복사해 입력합니다. 확인을 마쳤을 때만 `account_plan_verified = true`를 설정하세요. 이는 수동 확인 표식이며 실제 사용량 확인 도구나 과금 차단 장치가 아닙니다.
3. `bash scripts/plan.sh aws-ec2-free`로 계획을 만들고, 기존 state의 IP·네트워크·리소스 교체·삭제 여부를 포함한 변경/요금을 검토합니다. 정확히 그 계획에 대한 승인을 받은 후 같은 스택에서 `terraform apply oms.tfplan`을 실행합니다. 이미 배포된 경우 네트워크를 바꾸면 접속이 끊길 수 있으니 자동 반영하지 마세요.

공식 문서:
- https://aws.amazon.com/free/free-tier-faqs/
- https://aws.amazon.com/vpc/pricing/
