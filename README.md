# Terraform Basics - EC2 instance

## Goal

Create EC2 instance running Amazon Linux AMI in the public subnet (default VPC) using [aws_instance](https://www.terraform.io/docs/providers/aws/r/instance.html) resource and [aws_ami](https://www.terraform.io/docs/providers/aws/d/ami.html) data-source.


## Task

1. Make sure to install Terraform 1.17.3.
1. Start with updating content of `main.tf` in the task directory (see sub-tasks in that file)
1. Optionally, split content into `main.tf`, `variables.tf` and `outputs.tf` for better readability


## Solution

Solution are inside [solution/main.tf](./solution/main.tf) directory.


## Extra tasks

1. Verify that EC2 instance has been launched (using `aws_instance` data source, AWS CLI or AWS Console).

1. Launch 2 similar EC2 instances (using [`count` meta-argument](https://www.terraform.io/docs/configuration/resources.html#meta-arguments) on `aws_instance` resource) and output their public IPs.

1. Explore various [Terraform built-in functions](https://www.terraform.io/docs/configuration/functions.html) and learn the difference between accessing element in a list using short form (`[0]`) and [element() function](https://www.terraform.io/docs/configuration/functions/element.html).

1. Connect to EC2 instance by SSH (eg, using EC2 keypair).

1. Using [terraform-aws-elb module](https://github.com/terraform-aws-modules/terraform-aws-elb/) create a public-facing Elastic Load Balancer which will stay in front of EC2 instances launched by an autoscaling group.
