provider "aws" {
  region = "ap-south-1"
}

resource "aws_instance" "my_instance" {
   ami ="ami-0861f4e788f5069dd"
   instance_type ="t2.micro"
   subnet_id ="subnet-05a70dc53ef3b0a18"
    tags = {
       Name = "demo-instance"
  }
}


resource "aws_s3_bucket" "s3_bucket" {
  bucket = "aakash-zoro-terraform-1203"
}

resource "aws_dynamodb_table" "terraform_lock" {
  name             = "terraform_LOCK"
  hash_key         = "LockID"
  billing_mode     = "PAY_PER_REQUEST"
  stream_enabled   = true
  stream_view_type = "NEW_AND_OLD_IMAGES"

  attribute {
    name = "LockID"
    type = "S"
  }
}