###provider block###
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "ap-south-1"
}
###provider block ended###
#=================================================#

###ec2 instance block###

resource "aws_instance" "test" {
  count = 5
  ami = var.ami_id
  instance_type = var.instance_type

  tags = {
   Name = "test-${count.index + 1}"

  }
}

