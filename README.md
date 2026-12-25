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

```
aws ec2 describe-images --owners amazon --filters "Name=name,Values=amzn*" --query 'sort_by(Images, &CreationDate)[].Name' --region us-east-1 --profile demo | grep -i "gp2"
```

2. Launch 2 similar EC2 instances.

3. Explore autoscaling module and then add a section output to descripbe some attribute.  

4. Connect to EC2 instance by SSH (eg, allow only your ip).

```
curl -s https://checkip.amazonaws.com
```

