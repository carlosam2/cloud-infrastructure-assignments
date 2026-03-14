variable "ami_id" {
  description = "The AMI ID (Amazon Machine Image) to use for the VM"
  type        = string
}

variable "instance_type" {
  description = "The EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "instance_name" {
  description = "The name tag for the instance"
  type        = string
  default     = "basic-vm"
}

variable "vpc_id" {
  description = "The ID of the VPC"
  type        = string
}

variable "subnet_id" {
  description = "The ID of the subnet"
  type        = string
}

variable "key_name" {
  description = "The name of the key pair"
  type        = string
}

variable "volume_size" {
  description = "The size of the root volume in GB"
  type        = number
  default     = 20
}