
data "aws_vpc" "default" {
    default = true
}

data "aws_subnets" "default" {
    filter {
        name   = "vpc-id"
        values = [data.aws_vpc.default.id]
    }
}

data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"] 
  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }
  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}


module "vm-setup" {
    source = "./modules/vm-setup"
    ami_id = data.aws_ami.ubuntu.id
    instance_type = var.instance_type
    instance_name = var.instance_name
    vpc_id = data.aws_vpc.default.id
    subnet_id = data.aws_subnets.default.ids[0]
    key_name = var.key_name
    volume_size = 30 # 30GB for Sentry images and logs
}