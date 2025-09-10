provider "aws" {
  region = "ap-south-1"
}

provider "vault" {
  address = "http://13.200.255.9:8200"
  skip_child_token = true

  auth_login {
    path = "auth/approle/login"

    parameters = {
      role_id = "b3187a2e-460c-da6e-70df-f486532155ae"
      secret_id = "a6fa4ab6-c217-9305-62da-638ca1075337"
    }
  }
}

data "vault_kv_secret_v2" "example" {
  mount = "kv"
  name  = "test-secret"
}

resource "aws_instance" "vault_instance" {
  ami = "ami-0861f4e788f5069dd"
  subnet_id = "subnet-05a70dc53ef3b0a18"
  instance_type = "t2.micro"

  tags = {
    secret = data.vault_kv_secret_v2.example.data["username"]
  }
}


