terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
  required_version = ">= 1.6.0"
}

provider "aws" {
  region = var.region
}

# ─── VPC A ───────────────────────────────────────────────────────────────────

resource "aws_vpc" "vpc_a" {
  cidr_block           = var.vpc_a_cidr
  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = {
    Name = "vpc-a"
  }
}

resource "aws_subnet" "vpc_a_private" {
  vpc_id                  = aws_vpc.vpc_a.id
  cidr_block              = var.vpc_a_private_subnet_cidr
  availability_zone       = "${var.region}a"
  map_public_ip_on_launch = false

  tags = {
    Name = "vpc-a-private"
  }
}

# ─── VPC B ───────────────────────────────────────────────────────────────────

resource "aws_vpc" "vpc_b" {
  cidr_block           = var.vpc_b_cidr
  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = {
    Name = "vpc-b"
  }
}

resource "aws_subnet" "vpc_b_private" {
  vpc_id                  = aws_vpc.vpc_b.id
  cidr_block              = var.vpc_b_private_subnet_cidr
  availability_zone       = "${var.region}a"
  map_public_ip_on_launch = false

  tags = {
    Name = "vpc-b-private"
  }
}
