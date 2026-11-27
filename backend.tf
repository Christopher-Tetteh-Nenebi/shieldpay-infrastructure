terraform {
  backend "s3" {
    bucket       = "shieldpay-terraform-state"
    key          = "shieldpay-infrastructure/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true
  }
}