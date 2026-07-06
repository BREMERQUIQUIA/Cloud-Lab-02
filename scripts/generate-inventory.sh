#!/bin/bash

set -e

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TERRAFORM_DIR="$PROJECT_DIR/terraform"
ANSIBLE_INVENTORY="$PROJECT_DIR/ansible/inventory"

echo "Generating Ansible inventory from Terraform output..."

cd "$TERRAFORM_DIR"

terraform output -raw ansible_inventory > "$ANSIBLE_INVENTORY"

echo "Inventory generated:"
cat "$ANSIBLE_INVENTORY"
