# Terraform Sentry Deployment

This Terraform module provisions an AWS EC2 instance along with its VPC subnet and security group to self-host Sentry on AWS.

## Prerequisites
* Terraform installed
* AWS CLI configured (`aws configure`)
* An AWS SSH Key Pair created in the region where you are deploying

## Deployment

1. **Initialize** the working directory:
   ```bash
   terraform init
   ```

Variables needed:
- aws_region: The AWS region to deploy the resources in.
- key_name: The name of the SSH Key Pair to attach to the VM. Must exist in your AWS account in the same region.
- instance_type: The EC2 instance type to deploy. (Sentry does need t3.xlarge or bigger)
- instance_name: The name tag for the deployed EC2 instance.

2. **Review** the infrastructure plan:
   ```bash
   terraform plan
   ```
3. **Deploy** the infrastructure.
   ```bash
   terraform apply
   ```

## Outputs

 - Public IP address of the new EC2 instance, which is required for the Ansible configuration step.

 - Instance ID of the new EC2 instance.
