variable "aws_region" {
  description = "AWS Region"
  type        = string
}

variable "project_name" {
  description = "Project Name"
  type        = string
}

variable "environment" {
  description = "Environment"
  type        = string
}

variable "instance_type" {
  description = "EC2 Instance Type"
  type        = string
}

variable "key_name" {
  description = "SSH Key Pair"
  type        = string
}

variable "my_ip" {
  description = "IP pública autorizada para SSH hacia el Bastion"
  type        = string
}