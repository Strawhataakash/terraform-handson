provider "aws" {
  region = "ap-south-1"
}

resource "aws_instance" "my-instance" {
  ami = "ami-0861f4e788f5069dd"
  instance_type = "t2.micro"
  subnet_id = "subnet-05bb8de5b3e559f91"
  

}

