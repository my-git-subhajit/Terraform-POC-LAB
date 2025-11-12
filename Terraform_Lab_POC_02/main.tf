# main.tf at terraform_project root

module "vpc" {
  source = "./module/vpc"

  region      = var.region
  vpc_cidr    = "10.0.0.0/16"
  subnet_cidr = "10.0.1.0/24"
  # environment             = "dev"
  map_public_ip_on_launch = true
  ami_ssm_parameter_name  = "/aws/service/ami-amazon-linux-latest/amzn2-ami-hvm-x86_64-gp2"
}

resource "aws_instance" "my_instance" {
  ami           = module.vpc.ami_id
  subnet_id     = module.vpc.subnet_id
  instance_type = "t3.micro"

  tags = {
    Name = "${var.name_prefix}-ec2"
  }
}
