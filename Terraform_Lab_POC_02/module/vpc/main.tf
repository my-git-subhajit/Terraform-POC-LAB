provider "aws" {
  region = var.region
}

resource "aws_vpc" "this" {
  cidr_block = var.vpc_cidr
  tags = { Name = "${var.region}-poc-vpc" }
}

resource "aws_subnet" "this" {
  vpc_id                  = aws_vpc.this.id
  cidr_block              = var.subnet_cidr
  map_public_ip_on_launch = var.map_public_ip_on_launch
  tags = { Name = "${var.region}-poc-subnet" }
}

data "aws_ssm_parameter" "ami" {
  name = var.ami_ssm_parameter_name
}
