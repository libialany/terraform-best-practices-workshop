# Notes:
# 1. Set values of AWS_ACCESS_KEY_ID and AWS_SECRET_ACCESS_KEY environment variables.

terraform {
  required_version = ">= 1.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 2.46, < 4.0"
    }
  }
}

provider "aws" {
  region  = "us-east-1"
  profile = "demo"
}

###############
# Local values
###############
locals {
  name = "tfworkshop-sesion0"

  tags = {
    Name  = local.name
    Owner = "lib"
    Env   = "dev"
  }
}

##################################################
# VPC
##################################################
module "vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "~> 2.0"

  name = local.name

  cidr = "10.20.0.0/16"

  azs             = ["us-east-1a", "us-east-1b", "us-east-1c"]
  private_subnets = ["10.20.0.0/24", "10.20.1.0/24"]
  public_subnets  = ["10.20.10.0/24", "10.20.11.0/24"]

  enable_nat_gateway = false
  single_nat_gateway = false

  tags = local.tags
}

##################################################
# Launch configuration and autoscaling
##################################################
data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["amzn2-ami-hvm-*-arm64-gp2"]
  }

  filter {
    name   = "architecture"
    values = ["arm64"]
  }

}

module "autoscaling" {
  source  = "terraform-aws-modules/autoscaling/aws"
  version = "~> 5.0"

  name                   = local.name
  update_default_version = true

  # Launch configuration
  image_id        = data.aws_ami.amazon_linux.id # @todo: use data-source aws_ami.amazon_linux
  instance_type   = "t4g.micro"
  security_groups = [module.ec2_security_group.this_security_group_id] # @todo: use output from ec2_security_group module (remember to convert it to a list)
  user_data_base64 = base64encode(<<-EOF
    #cloud-config
    runcmd:
      - yum install -y nginx
      - service nginx start
  EOF
  )
  # @todo: use data-source template_file.ec2_userdata
  key_name = "demo"
  # Autoscaling group
  vpc_zone_identifier = module.vpc.public_subnets # @todo: use public_subnet output from vpc module
  health_check_type   = "EC2"
  min_size            = 1
  max_size            = 1
  desired_capacity    = 1

  tags = local.tags
}

##################################################
# EC2 security group
##################################################
module "ec2_security_group" {
  source  = "terraform-aws-modules/security-group/aws"
  version = "~> 3.0"

  name = local.name

  description = "EC2 security group with publicly open HTTP and SSH ports"
  vpc_id      = module.vpc.vpc_id # @todo: use output from vpc module

  ingress_with_cidr_blocks = [
    {
      from_port   = 80
      to_port     = 80
      protocol    = "tcp"
      description = "HTTP from internet"
      cidr_blocks = "0.0.0.0/0"
    },
    {
      from_port   = 22
      to_port     = 22
      protocol    = "tcp"
      description = "SSH from my IP"
      cidr_blocks = "X.X.X.X/32"
    },
  ]

  egress_cidr_blocks = ["0.0.0.0/0"]
  egress_rules       = ["all-all"]
  tags               = local.tags
}