# Notes:
# 1. Set values of AWS_ACCESS_KEY_ID and AWS_SECRET_ACCESS_KEY environment variables.

terraform {
  required_version = ">= 0.12.6, < 0.14"

  required_providers {
    aws = ">= 2.46, < 4.0"
  }
}

provider "aws" {
  region = "..."
}

###############
# Local values
###############
locals {
  name = "tfworkshop-userx"

  tags = {
    Name  = local.name
    Owner = "userX"
  }
}

##################################################
# IAM role for EC2
##################################################
resource "aws_iam_role" "ec2" {
  name = "${local.name}-ec2-role"

  # @todo: trust policy allowing ec2.amazonaws.com to assume this role
  assume_role_policy = "..."

  tags = local.tags
}

resource "aws_iam_role_policy" "s3" {
  name = "${local.name}-s3-policy"
  role = "..." # @todo: use aws_iam_role.ec2.id

  # @todo: allow S3 actions on the bucket created in s3.tf
  policy = "..."
}

resource "aws_iam_instance_profile" "ec2" {
  name = "${local.name}-ec2-profile"
  role = "..." # @todo: use aws_iam_role.ec2.name
}

##################################################
# Outputs
##################################################
# @todo: output role ARN, instance profile name, S3 bucket name and ARN
