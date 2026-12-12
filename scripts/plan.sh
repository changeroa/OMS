#!/usr/bin/env bash
# Plan only. Run from a trusted checkout; never enable shell tracing around credentials.
set -euo pipefail
umask 077
root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
if [[ $# != 1 || ! "$1" =~ ^[a-z0-9][a-z0-9-]*$ ]]; then
  echo 'Usage: bash scripts/plan.sh STACK' >&2
  exit 2
fi
cd -- "$root/stacks/$1"
[[ -f versions.tf && -f .terraform.lock.hcl ]] || { echo 'No Terraform for this offer; see stack README.' >&2; exit 2; }
[[ -f terraform.tfvars ]] || { echo 'Copy terraform.tfvars.example into a local terraform.tfvars first.' >&2; exit 2; }
if [[ -e oms.tfplan || -L oms.tfplan ]]; then
  echo 'Remove the old plan after confirming it is no longer needed.' >&2
  exit 2
fi
terraform init -input=false -lockfile=readonly
terraform validate
terraform plan -input=false -out=oms.tfplan
