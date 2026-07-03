terraform {
  backend "s3" {
    bucket         = "tfstate-tsginfotech-co-in-production"
    key            = "mail-server/terraform.tfstate"
    region         = "ap-south-1"
    dynamodb_table = "terraform-lock"
    encrypt        = true
  }
}