#!/usr/bin/env bash
set -euo pipefail

echo "::group::Terraform setup"
DOWNLOAD_URL="https://releases.hashicorp.com/terraform/${TERRAFORM_VERSION}/terraform_${TERRAFORM_VERSION}_linux_amd64.zip"

echo "Instalando Terraform ${TERRAFORM_VERSION}..."
curl -sfL "$DOWNLOAD_URL" -o /tmp/terraform.zip
unzip -q /tmp/terraform.zip -d ~/bin && export PATH="$HOME/bin:$PATH"
echo "::endgroup::"

echo "::group::Terraform initialization"
cd ./iac/bootstrap
terraform init -backend=false
echo "::endgroup::"

if terraform validate -no-color; then
  echo "::notice::Terraform validation succeeded"
  echo "tf_result=success" >> "$GITHUB_OUTPUT"
else
  echo "::error file=ec2.tf,line=1,col=1::Terraform validation failed"
  echo "tf_result=failure" >> "$GITHUB_OUTPUT"
  exit 1
fi

echo "::warning::Remember to run 'terraform fmt -check' in a separate step."
