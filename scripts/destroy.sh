#!/bin/bash

set -e

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TERRAFORM_DIR="$PROJECT_DIR/terraform"

echo "===================================="
echo " Cloud-Lab-02 Destroy"
echo "===================================="

cd "$TERRAFORM_DIR"

terraform init
terraform destroy -auto-approve

echo "Infrastructure destroyed successfully."
