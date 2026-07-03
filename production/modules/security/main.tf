resource "aws_security_group" "mail_server" {

  name        = "${var.project_name}-${var.environment}-mail-sg"
  description = "Mail Server Security Group"
  vpc_id      = var.vpc_id

  tags = {
    Name = "${var.project_name}-${var.environment}-mail-sg"
  }
}

############################
# SSH
############################

resource "aws_vpc_security_group_ingress_rule" "ssh" {

  security_group_id = aws_security_group.mail_server.id

  cidr_ipv4 = "0.0.0.0/0"

  from_port = 22
  to_port   = 22

  ip_protocol = "tcp"
}

############################
# HTTP
############################

resource "aws_vpc_security_group_ingress_rule" "http" {

  security_group_id = aws_security_group.mail_server.id

  cidr_ipv4 = "0.0.0.0/0"

  from_port = 80
  to_port   = 80

  ip_protocol = "tcp"
}

############################
# HTTPS
############################

resource "aws_vpc_security_group_ingress_rule" "https" {

  security_group_id = aws_security_group.mail_server.id

  cidr_ipv4 = "0.0.0.0/0"

  from_port = 443
  to_port   = 443

  ip_protocol = "tcp"
}

############################
# SMTP
############################

resource "aws_vpc_security_group_ingress_rule" "smtp" {

  security_group_id = aws_security_group.mail_server.id

  cidr_ipv4 = "0.0.0.0/0"

  from_port = 25
  to_port   = 25

  ip_protocol = "tcp"
}

############################
# SMTPS
############################

resource "aws_vpc_security_group_ingress_rule" "smtps" {

  security_group_id = aws_security_group.mail_server.id

  cidr_ipv4 = "0.0.0.0/0"

  from_port = 465
  to_port   = 465

  ip_protocol = "tcp"
}

############################
# Submission
############################

resource "aws_vpc_security_group_ingress_rule" "submission" {

  security_group_id = aws_security_group.mail_server.id

  cidr_ipv4 = "0.0.0.0/0"

  from_port = 587
  to_port   = 587

  ip_protocol = "tcp"
}

############################
# IMAPS
############################

resource "aws_vpc_security_group_ingress_rule" "imaps" {

  security_group_id = aws_security_group.mail_server.id

  cidr_ipv4 = "0.0.0.0/0"

  from_port = 993
  to_port   = 993

  ip_protocol = "tcp"
}

############################
# POP3S
############################

resource "aws_vpc_security_group_ingress_rule" "pop3s" {

  security_group_id = aws_security_group.mail_server.id

  cidr_ipv4 = "0.0.0.0/0"

  from_port = 995
  to_port   = 995

  ip_protocol = "tcp"
}

############################
# Outbound
############################

resource "aws_vpc_security_group_egress_rule" "all" {

  security_group_id = aws_security_group.mail_server.id

  cidr_ipv4 = "0.0.0.0/0"

  ip_protocol = "-1"
}