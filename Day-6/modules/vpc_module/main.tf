
provider "aws" {
  region = "ap-south-1"
}


variable "ami" {
  description = "ami value"
}

variable "instance_type" {
  description = "instance type"
}

variable "subnet_id" {
  description = "subnet id from default vpc"
}

resource "aws_instance" "example" {
  ami = var.ami
  instance_type = var.instance_type
  subnet_id = var.subnet_id
}