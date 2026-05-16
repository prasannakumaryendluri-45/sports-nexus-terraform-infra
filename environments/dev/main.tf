module "vpc" {
  source = "../../modules/vpc"
}

module "sg" {
  source = "../../modules/security-group"
  vpc_id = module.vpc.vpc_id
}

module "ec2" {
  source     = "../../modules/ec2"
  subnet_id  = module.vpc.public_subnet_id
  sg_id      = module.sg.sg_id
}

module "rds" {
  source = "../../modules/rds"

  sg_id      = module.sg.sg_id
  subnet_ids = [
    module.vpc.public_subnet_id,
    module.vpc.private_subnet_id
  ]
}
