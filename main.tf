provider "aws" {
  region = var.region
}

module "vpc" {
  source          = "./modules/vpc"
  vpc_cidr        = "10.0.0.0/16"
  public_subnets  = var.public_subnets
  private_subnets = var.private_subnets
  azs             = var.azs
}

module "sg" {
  source = "./modules/sg"
  vpc_id = module.vpc.vpc_id
}

module "alb" {
  source         = "./modules/alb"
  public_subnets = module.vpc.public_subnets_ids
  alb_sg         = module.sg.alb_sg
  vpc_id         = module.vpc.vpc_id
}

module "asg" {
  source           = "./modules/asg"
  ami              = var.ami
  instance_type    = var.instance_type
  ec2_sg           = module.sg.ec2_sg
  private_subnets  = module.vpc.private_subnets_ids
  target_group_arn = module.alb.tg_arn
}