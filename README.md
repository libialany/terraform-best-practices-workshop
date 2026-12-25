# IAM resources

## Goal

Learn how to manage IAM resources on AWS using Terraform: IAM users, groups, permissions, roles, multiple AWS accounts, and assuming roles.

In this simple exercise you will create an IAM role for EC2 with a trust policy, attach permissions to access an S3 bucket, create an instance profile, and create the S3 bucket in a separate Terraform file.


## Tasks

1. Make sure to install Terraform 0.12 (or 0.13) and configure AWS credentials.
1. Update `main.tf` in this directory (see `@todo` comments in that file):
   - Create a trust policy which allows the EC2 service to assume the role (`ec2.amazonaws.com`).
   - Create an IAM role (`aws_iam_role`) using the trust policy.
   - Create an IAM role policy (`aws_iam_role_policy`) which allows access to the S3 bucket created in `s3.tf`.
   - Create an IAM instance profile (`aws_iam_instance_profile`) and attach the role to it.
   - Add outputs for the role ARN, instance profile name, S3 bucket name, and S3 bucket ARN.
1. Complete `s3.tf` to create the S3 bucket in a separate file.
1. Run `terraform init`, `terraform validate`, and `terraform plan`.
1. Apply the configuration and verify the resources have been created.


## Solutions

Solutions are inside [solutions/iam](../../solutions/iam) directory:

- `main.tf` - IAM role, trust policy, permissions, instance profile, and outputs.
- `s3.tf` - S3 bucket used by the IAM policy.


## Extra tasks

1. Create an IAM user and an IAM group, add the user to the group, and attach a policy to the group.

1. Configure the AWS provider to assume a role in another AWS account using `assume_role` block instead of static credentials.

1. Launch an EC2 instance which uses the created IAM instance profile.

1. Add a bucket policy to restrict access to the S3 bucket or deny non-encrypted uploads.

1. Explore the [IAM policy simulator](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies_testing-policies.html) to verify the permissions granted to the role.
