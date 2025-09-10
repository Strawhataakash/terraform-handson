provider "aws" {
  region = "ap-south-1"
}

variable "cidr" {
  default = "10.0.0.0/16"
}

resource "aws_key_pair" "demo_KP" {
  key_name   = "demo_KP"
  public_key = file("C:/Users/aakas/.ssh/id_rsa.pub")
}

resource "aws_vpc" "demo" {
  cidr_block = var.cidr
}

resource "aws_subnet" "demo_subnet_1" {
    vpc_id = aws_vpc.demo.id
    cidr_block = "10.0.0.0/24"
    availability_zone = "ap-south-1a"
    map_public_ip_on_launch = true
}

resource "aws_internet_gateway" "demo_IGW" {
  vpc_id = aws_vpc.demo.id
}

resource "aws_route_table" "demo_RT" {
    vpc_id = aws_vpc.demo.id

    route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.demo_IGW.id
    }
}

resource "aws_route_table_association" "rta1" {
  subnet_id      = aws_subnet.demo_subnet_1.id
  route_table_id = aws_route_table.demo_RT.id
}

resource "aws_security_group" "demo_SG" {
  name        = "demo_SG"
  description = "Allow inbound traffic and all outbound traffic"
  vpc_id      = aws_vpc.demo.id

  tags = {
    Name = "demo_SG"
  }
}

resource "aws_vpc_security_group_ingress_rule" "demo_SG_SSH" {
  security_group_id = aws_security_group.demo_SG.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 22
  ip_protocol       = "tcp"
  to_port           = 22
}

resource "aws_vpc_security_group_ingress_rule" "demo_SG_http" {
  security_group_id = aws_security_group.demo_SG.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 80
  ip_protocol       = "tcp"
  to_port           = 80
}

resource "aws_vpc_security_group_egress_rule" "demo_SG_outbound_rule" {
  security_group_id = aws_security_group.demo_SG.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1" # semantically equivalent to all ports
}


resource "aws_instance" "demo_instance" {
  ami = "ami-02d26659fd82cf299"
  instance_type = "t2.micro"
  subnet_id = aws_subnet.demo_subnet_1.id
  key_name = aws_key_pair.demo_KP.key_name
  vpc_security_group_ids = [aws_security_group.demo_SG.id]
  
  connection {
    type = "ssh"
    user = "ubuntu"
    private_key = file("C:/Users/aakas/.ssh/id_rsa")
    host = self.public_ip
  }
  
  provisioner "file" {
    source = "app.py"
    destination = "/home/ubuntu/app.py"
  }

  provisioner "remote-exec" {
    inline = [ 
        "sudo echo 'hello from remote-exec'",
        "sudo apt update -y",
        "sudo apt-get install -y python3-pip",
        "cd /home/ubuntu",
        "sudo apt install python3-flask ",
        "nohup sudo python3 app.py &",
     ]
  }

}


