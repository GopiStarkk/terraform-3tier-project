terraform {
  backend "s3" {
    bucket         = "tf-state-bucket-gopi"
    key            = "project/terraform.tfstate"
    region         = "ap-south-1"
    # dynamodb_table = "tf-lock"
  }
}