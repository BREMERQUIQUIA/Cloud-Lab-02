# Cloud-Lab-02

Proyecto de automatización de infraestructura AWS utilizando Terraform y Ansible.

## Descripción

Cloud-Lab-02 implementa el ciclo de vida completo de una infraestructura AWS mediante Infrastructure as Code y Configuration Management.

El proyecto permite:

- Desplegar infraestructura con Terraform.
- Configurar automáticamente un Bastion Host con Ansible.
- Aplicar hardening de seguridad.
- Configurar monitoreo con Amazon CloudWatch Agent.
- Administrar la instancia mediante AWS Systems Manager.
- Validar automáticamente la infraestructura.
- Destruir todos los recursos creados.

## Arquitectura

La infraestructura incluye:

- VPC.
- Subred pública.
- Subred privada.
- Internet Gateway.
- NAT Gateway.
- Elastic IP para NAT Gateway.
- Route Tables públicas y privadas.
- Security Groups.
- IAM Role.
- IAM Instance Profile.
- EC2 Bastion Host.
- Amazon CloudWatch Dashboard.

## Tecnologías

- AWS
- Terraform
- Ansible
- Bash
- Git
- Linux
- Ubuntu
- WSL2
- Amazon EC2
- Amazon VPC
- AWS IAM
- AWS Systems Manager
- Amazon CloudWatch

## Estructura del proyecto

```text
Cloud-Lab-02/
├── ansible/
│   ├── ansible.cfg
│   ├── inventory
│   ├── playbook.yml
│   └── roles/
│       ├── common/
│       ├── firewall/
│       ├── fail2ban/
│       ├── ssh_hardening/
│       ├── aws_agents/
│       └── monitoring/
├── docs/
├── scripts/
│   ├── deploy.sh
│   ├── destroy.sh
│   ├── generate-inventory.sh
│   └── validate.sh
├── terraform/
│   ├── cloudwatch.tf
│   ├── ec2.tf
│   ├── iam.tf
│   ├── locals.tf
│   ├── main.tf
│   ├── network.tf
│   ├── outputs.tf
│   ├── provider.tf
│   ├── security.tf
│   ├── terraform.tfvars
│   ├── user_data.sh
│   ├── variables.tf
│   └── versions.tf
├── .gitignore
└── README.md
