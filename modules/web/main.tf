terraform {
  required_version = ">=1.11.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}
resource "aws_security_group" "allow_http" {
  name_prefix = "${var.env}-nginx-web-sg"
  description = "Allow http traffic from my ip"
  vpc_id      = var.vpc
  tags = {
    Name = "my-sg"
  }
  lifecycle {
    create_before_destroy = true
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}
resource "aws_instance" "my_instance_new" {
  ami                         = var.ami
  instance_type               = var.i_type
  associate_public_ip_address = true
  vpc_security_group_ids      = [aws_security_group.allow_http.id]
  subnet_id                   = var.subnet
  user_data                   = <<-EOF
        #!/bin/bash
        apt-get update -y && apt install nginx -y
        systemctl start nginx
        systemctl enable nginx
    EOF
  tags = {
    Name = "${var.env}-nginx-web"
  }
}
