#!/bin/bash

set -e

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TERRAFORM_DIR="$PROJECT_DIR/terraform"
ANSIBLE_DIR="$PROJECT_DIR/ansible"

echo "===================================="
echo " Cloud-Lab-02 Validation"
echo "===================================="

echo "[1/7] Validating Terraform..."
cd "$TERRAFORM_DIR"
terraform validate

echo "[2/7] Checking Terraform state..."
RESOURCE_COUNT=$(terraform state list | wc -l)

if [ "$RESOURCE_COUNT" -eq 0 ]; then
    echo "ERROR: No Terraform resources found."
    exit 1
fi

echo "Terraform resources: $RESOURCE_COUNT"

echo "[3/7] Checking Ansible connectivity..."
cd "$ANSIBLE_DIR"
ansible bastion -m ping

echo "[4/7] Checking UFW..."
ansible bastion -b -m command -a "ufw status"

echo "[5/7] Checking Fail2Ban..."
ansible bastion -b -m command -a "fail2ban-client status sshd"

echo "[6/7] Checking SSM Agent..."
ansible bastion -b -m command -a "snap services amazon-ssm-agent"

echo "[7/7] Checking CloudWatch Agent..."
ansible bastion -b -m command -a "systemctl is-active amazon-cloudwatch-agent"

echo "===================================="
echo " Validation completed successfully"
echo "===================================="
