terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

# セキュリティグループ
resource "aws_security_group" "wordpress" {
  name        = "wordpress-sg"
  description = "Allow SSH, HTTP, HTTPS"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 443
    to_port     = 443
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

# EC2インスタンス
resource "aws_instance" "wordpress" {
  ami                    = "ami-0b6c6ebed2801a5cb"
  instance_type          = "t2.micro"
  key_name               = "wordpress-key"
  vpc_security_group_ids = [aws_security_group.wordpress.id]

  tags = {
    Name = "wordpress-server"
  }
}

# Route53 ホストゾーン
data "aws_route53_zone" "main" {
  name = "astorospace.com"
}

# Aレコード
resource "aws_route53_record" "root" {
  zone_id = data.aws_route53_zone.main.zone_id
  name    = "astorospace.com"
  type    = "A"
  ttl     = 300
  records = [aws_instance.wordpress.public_ip]
}

resource "aws_route53_record" "www" {
  zone_id = data.aws_route53_zone.main.zone_id
  name    = "www.astorospace.com"
  type    = "A"
  ttl     = 300
  records = [aws_instance.wordpress.public_ip]
}
