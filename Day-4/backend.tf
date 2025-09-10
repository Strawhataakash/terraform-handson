terraform {
  backend "s3" {
    bucket = "aakash-zoro-terraform-1203"
    region = "ap-south-1"
    key = "aakash/terraform.tfstate"
    dynamodb_table= "terraform_LOCK"
  
  }
}