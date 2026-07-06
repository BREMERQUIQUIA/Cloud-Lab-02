#!/bin/bash

set -e

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TERRAFORM_DIR="$PROJECT_DIR/terraform"
ANSIBLE_DIR="$PROJECT_DIR/ansible"

echo "===================================="
echo " Cloud-Lab-02 Deployment"
echo "===================================="

echo "[1/5] Running Terraform init..."
cd "$TERRAFORM_DIR"
terraform init

echo "[2/5] Running Terraform apply..."
terraform apply -auto-approve

echo "[3/5] Generating Ansible inventory..."
cd "$PROJECT_DIR"
./scripts/generate-inventory.sh

echo "[4/5] Waiting for SSH..."
cd "$ANSIBLE_DIR"

until ansible bastion -m ping >/dev/null 2>&1; do
  echo "Waiting for Bastion SSH..."
  sleep 10
done

echo "[5/5] Running Ansible playbook..."
ansible-playbook playbook.yml

echo "===================================="
echo " Deployment completed successfully"
echo "===================================="

cd "$TERRAFORM_DIR"
terraform output
