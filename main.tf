terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "6.27.0"
    }
  }
}
provider "aws" {
  region = "ap-south-1"
}

data "aws_ami" "name" {
   most_recent = true
   owners = ["amazon"]
}

data "aws_vpc" "nginx_vpc" {
  filter {
    name   = "tag:Name"
    values = ["my-project-NGINX-vpc"]
  }

  filter {
    name   = "tag:Owner_name"
    values = ["JAYESH_REWATKAR"]
  }
}

data "aws_subnet" "public_subnet" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.nginx_vpc.id]
  }

  filter {
    name   = "tag:Name"
    values = ["public-subnet-1"]
  }
}


output "aws_ami"{
    value = data.aws_ami.name.id
}

output "vpc_id" {
  value = data.aws_vpc.nginx_vpc.id
}

output "subnet_id" {
  value = data.aws_subnet.public_subnet.id
}

output "vpc_owner_name" {
  description = "Owner name of the VPC"
  value       = data.aws_vpc.nginx_vpc.tags["Owner_name"]
}


resource "aws_instance" "myserver" {
  ami           = "ami-00ca570c1b6d79f36"
  instance_type = "t3.nano"

  tags = {
    Name = "tf-data-source"
  }
}
