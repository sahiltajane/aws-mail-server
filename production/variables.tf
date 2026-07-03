variable "aws_region" {
  type = string
}

variable "project_name" {
  type = string
}

variable "environment" {
  type = string
}

variable "vpc_cidr" {
  type = string
}

variable "public_subnet_cidr" {
  type = string
}

variable "availability_zone" {
  type = string
}

variable "key_pair_name" {
  description = "Existing EC2 Key Pair"
  type        = string
}

variable "instance_type" {
  description = "EC2 Instance Type"
  type        = string
}