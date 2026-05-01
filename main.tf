module "vpc" {
  source = "./modules/vpc"
  cidr   = "10.0.0.0/16"
}

module "alb" {
  source         = "./modules/alb"
  public_subnets = module.vpc.public_subnets
  vpc_id         = module.vpc.vpc_id
}

module "ec2" {
  source           = "./modules/ec2"
  ami              = var.ami
  instance_type    = var.instance_type
  subnets          = module.vpc.private_subnets   # 🔥 PRIVATE
  target_group_arn = module.alb.target_group_arn
  vpc_id           = module.vpc.vpc_id
  alb_sg           = module.alb.alb_sg_id
  
}