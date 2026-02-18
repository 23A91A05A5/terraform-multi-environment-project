terraform {
  backend "s3" {
    bucket         = "terraform-state-478517495731"
    key            = "terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "terraform-locks"
    encrypt        = true
  }
}
