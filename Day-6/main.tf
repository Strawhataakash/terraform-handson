variable "ami" {
  description = "ami value"
}

variable "instance_type" {
  description = "instance type"
  type = map(string)

  default = {
    "dev" = "t2.micro"
    "stage" = "t3.micro"
    "prod" = "t2.medium"
  }
}

variable "subnet_id" {
  description = "subnet id from default vpc"
}

module "vpc_module" {
  source = "./modules/vpc_module"
  ami = var.ami
  instance_type = lookup(var.instance_type, terraform.workspace, "t2.micro")
  subnet_id = var.subnet_id
}