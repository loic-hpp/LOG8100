#!/usr/bin/env bash
set -euo pipefail

# Get terraform outputs in JSON
json=$(terraform -chdir=../IaC/Terraform output -json)

master_fqdn=$(echo "$json" | jq -r '.master_public_fqdn.value')

cat > inventory.ini <<EOF
[master]
${master_fqdn} ansible_user=azureuser ansible_ssh_private_key_file=~/.ssh/log8100.tp3.equipe19_key
EOF

echo "inventory.ini generated:"
cat inventory.ini
