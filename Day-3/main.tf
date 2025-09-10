provider "aws" {
  region = "ap-south-1"
}

module "ec2_instance" {
 source = "./modules/ec2_instance"
 ami_value="ami-0861f4e788f5069dd"
 instance_type_value="t2.micro"
 subnet_id_value="subnet-05a70dc53ef3b0a18"
}