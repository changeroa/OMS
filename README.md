# OMS · 오마이쌀먹

Oh My Zsh처럼, 무료·저비용 인프라 구성을 한곳에 모아 Terraform으로 관리합니다. 첫 항목은 Oracle Cloud Infrastructure(OCI)에서 이미 운영 중인 herdr-core VM입니다.

## 폴더 구조

| 경로 | 역할 |
| --- | --- |
| `modules/oci-existing-instance/` | 인스턴스 OCID로 기존 OCI VM을 읽는 공통 모듈 |
| `stacks/oci-herdr/` | herdr-core VM의 설정과 조회 예제. Terraform 및 OCI 공급자 버전을 이곳에서 관리 |

## 첫 번째 항목: Oracle Cloud VM

확인한 운영 정보는 등록 이름 `oracle`(별칭 `oracle-1`), SSH 사용자 `ubuntu`, SSH 포트 `22`입니다. 등록 이름은 OCI 표시 이름과 다를 수 있습니다. 실제 SSH 주소는 코드에 넣지 않았습니다. OCI 리전과 인스턴스 OCID는 OCI 콘솔에서 확인한 뒤 로컬 변수 파일에만 넣으세요.

이 스택은 **조회 전용**입니다. VM을 생성하거나 가져오거나(import) 수정하지 않고, SSH에도 연결하지 않습니다. Free Tier 적용 여부와 사용량은 OCI 콘솔에서 별도로 확인하세요. 무료 한도를 넘거나 유료 리소스를 추가하면 비용이 발생할 수 있습니다.

```sh
cd stacks/oci-herdr
terraform init
terraform validate
```

여기까지는 OCI 자격 증명 없이 코드를 검증하는 단계입니다. 실제 VM을 조회하려면 아래 단계를 진행하세요.

1. OCI provider가 지원하는 인증을 로컬에서 설정하세요. 조회에 필요한 최소 권한만 부여하세요. 개인 키나 자격 증명을 이 저장소에 넣지 마세요.
2. `terraform.tfvars.example`을 `terraform.tfvars`로 복사하고 OCI 콘솔에서 확인한 `oci_region`과 `instance_ocid`를 채우세요. `ssh_host`는 필요할 때만 로컬에 넣으세요.
3. `terraform plan`으로 조회 결과를 확인하세요. 이 구성은 관리 리소스가 없으므로 인프라 변경 사항은 없어야 합니다. 조회 확인에 `terraform apply`는 필요하지 않습니다.

조회 결과나 상태 파일에 인스턴스 정보가 담길 수 있습니다. 실사용 변수 파일, 상태 파일, 저장한 plan은 커밋하거나 공유하지 마세요.

## 인프라 추가하기

- `stacks/<서비스>-<용도>/` 아래에 실행 단위를 만드세요. 여러 스택에서 쓰는 코드는 `modules/`로 분리하세요.
- 각 스택에 사전 조건, 무료 한도와 과금 조건, 공식 링크, 검증 방법을 적으세요. 기존 인프라 조회와 새 리소스 배포는 별도로 두세요.
- Terraform/공급자 버전을 제한하고 스택의 `.terraform.lock.hcl`을 커밋하세요. 실제 값 대신 `.tfvars.example`을 제공하세요.
- 변경 전에 `terraform fmt -recursive -check`와 스택별 `terraform validate`를 실행하세요. 생성·변경이 있는 스택은 `plan`과 비용을 확인한 뒤에만 적용하세요.
