variable "region" {
  type    = string
}

variable "vpc_cidr" {
  type    = string
}

variable "subnet_cidr" {
  type    = string
}

variable "map_public_ip_on_launch" {
  type    = bool
  default = true
}

variable "ami_ssm_parameter_name" {
  type    = string
}
