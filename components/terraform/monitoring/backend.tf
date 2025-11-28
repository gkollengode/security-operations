terraform {
  backend "s3" {
    bucket         = "CHANGE_ME_terraform_state_bucket"
    key            = "monitoring/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "CHANGE_ME_terraform_locks"
    encrypt        = true
  }
}
