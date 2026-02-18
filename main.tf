provider "aws" {
  region = "eu-north-1"
}
resource "aws_s3_bucket" "terraform_state" {
  bucket = "myterraform-state-bucket"
}

resource "aws_s3_bucket_versioning" "versioning" {
  bucket = aws_s3_bucket.terraform_state.id
  versioning_configuration {
    status = "Enabled"
  }
}
resource "aws_dynamodb_table" "terraform_locks" {
  name         = "tflocks"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "LockID"

  attribute {
    name = "LockID"
    type = "S"
  }
}
terraform {
  backend "s3" {
    bucket         = "myterraform-state-bucket"
    key            = "terraform.tfstate"
    region         = "eu-north-1"
    dynamodb_table = "tflocks"
    encrypt        = true
  }
}
module "vpc" {
  source = "./modules/vpc"
  cidr_block = var.cidr_block
  av_zone=var.av_zone
  public_subnet_cidrs=var.public_subnet_cidrs
  private_subnet_cidrs=var.private_subnet_cidrs
  cluster_name=var.cluster.name
}

module "eks" {
  source="./modules/eks"
  cluster_name=var.cluster_name
  cluster_version = var.cluster_version
  subnet_ids=module.vpc.private_subnet_ids
  node_groups = var.node_groups
  
}
