provider "aws" {
  region = "eu-north-1"
}

terraform {
  backend "s3" {
    bucket         = "myterraform-statesrija-bucket"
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
  cluster_name=var.cluster_name
}

module "eks" {
  source="./modules/eks"
  cluster_name=var.cluster_name
  cluster_version = var.cluster_version
  subnet_ids=module.vpc.private_subnets
  node_groups = var.node_groups
  
}
