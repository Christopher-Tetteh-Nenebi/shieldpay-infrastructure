provider "aws" {
  region = "us-east-1"

}

resource "aws_vpc" "shieldpay_vpc" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name    = "shieldpay-vpc"
    Project = "ShieldPay"
  }

}

resource "aws_subnet" "public_a" {
  vpc_id            = aws_vpc.shieldpay_vpc.id
  cidr_block        = var.public_subnet_cidrs[0]
  availability_zone = "us-east-1a"

  tags = {
    Name    = "shieldpay-public-subnet-a"
    Project = "ShieldPay"
  }

}

resource "aws_subnet" "public_b" {
  vpc_id            = aws_vpc.shieldpay_vpc.id
  cidr_block        = var.public_subnet_cidrs[1]
  availability_zone = "us-east-1b"

  tags = {
    Name    = "shieldpay-public-subnet-b"
    Project = "ShieldPay"
  }

}