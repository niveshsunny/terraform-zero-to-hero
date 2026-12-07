provider "aws" {
  region = "us-east-1"
  
}


resource "aws_instance" "example" {
    ami = var.ami_id
    instance_type = var.ec2_instance_type
  
}

resource "aws_key_pair" "deployer" {
  key_name   = "terraform-key"
  public_key = file(pathexpand("~/.ssh/terraform-ec2.pub"))
}