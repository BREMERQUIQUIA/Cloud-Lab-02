####################################
# Security Group Bastion
####################################

resource "aws_security_group" "bastion" {
  name        = "${var.project_name}-sg"
  description = "Security Group for Bastion Host"
  vpc_id      = aws_vpc.main.id

  ####################################
  # SSH only from my public IP
  ####################################

  ingress {
    description = "SSH from admin IP"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.my_ip]
  }

  ####################################
  # ICMP Ping from my public IP
  ####################################

  ingress {
    description = "Ping from admin IP"
    from_port   = -1
    to_port     = -1
    protocol    = "icmp"
    cidr_blocks = [var.my_ip]
  }

  ####################################
  # Outbound
  ####################################

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${var.project_name}-sg"
  }
}