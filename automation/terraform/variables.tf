variable "key_name" {
  description = "The name of the SSH Key Pair to attach to the VM. Must exist in your AWS account."
  type        = string
}
 
variable "instance_type" {
  description = "The EC2 instance type to deploy. (Sentry does need t3.xlarge or bigger, there will be an error if you try to deploy with a smaller instance type since it requires 4 cpu cores)"
  type        = string
}

variable "instance_name" {
  description = "The name tag for the deployed EC2 instance."
  type        = string
}

variable "aws_region" {
  description = "The AWS region to deploy the resources in."
  type        = string
}

