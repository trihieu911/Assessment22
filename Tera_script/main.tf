terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.region
}

module "vpc" {
  source          = "./modules/vpc"
  env             = var.env
  vpc_cidr        = var.vpc_cidr
  public_subnets  = var.public_subnets
  private_subnets = var.private_subnets
}

module "kms" {
  source = "./modules/kms"
  env    = var.env
}

module "lambda" {
  source          = "./modules/lambda"
  env             = var.env
  vpc_id          = module.vpc.vpc_id
  private_subnets = module.vpc.private_subnet_ids

  kms_key_arn = module.kms.kms_key_arn

  filename = "${path.module}/artifact/author_token_server.zip"

  function_name = "${var.env}-author-token-server"
}

module "lambda_authorizer_gatekeeper" {
  source          = "./modules/lambda"
  env             = var.env
  vpc_id          = module.vpc.vpc_id
  private_subnets = module.vpc.private_subnet_ids

  kms_key_arn = module.kms.kms_key_arn

  filename = "${path.module}/artifact/Authorizer_gatekeeper.zip"

  function_name = "${var.env}-authorizer-gatekeeper"
}

module "apigw" {
  source        = "./modules/apigw"
  env           = var.env
  lambda_arn    = module.lambda.lambda_arn
  lambda_invoke = module.lambda.lambda_invoke_arn
}

module "eks" {
  source = "./modules/eks"
  env    = var.env

  vpc_id          = module.vpc.vpc_id
  private_subnets = module.vpc.private_subnet_ids

  kms_key_arn = module.kms.kms_key_arn
}

module "dynamodb" {
  source = "./modules/dynamodb"

  env        = var.env
  table_name = "app-state"
}
