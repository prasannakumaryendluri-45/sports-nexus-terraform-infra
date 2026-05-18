module "vpc" {
  source = "../../modules/vpc"
}

module "iam" {
  source = "../../modules/iam"
}

module "sg" {
  source = "../../modules/security-group"
  vpc_id = module.vpc.vpc_id
}

module "ec2" {
  source    = "../../modules/ec2"
  subnet_id = module.vpc.public_subnet_ids[0]
  sg_id     = module.sg.sg_id
}

module "rds" {
  source     = "../../modules/rds"
  sg_id      = module.sg.sg_id
  subnet_ids = module.vpc.private_subnet_ids
}

module "sonarqube" {
  source    = "../../modules/sonarqube"
  ami_id    = data.aws_ami.ubuntu.id
  subnet_id = module.vpc.public_subnet_ids[0]
  sg_id     = module.sg.sg_id
  key_name  = "sports-nexus-key"
}

module "eks" {
  source = "../../modules/eks"

  subnet_ids = module.vpc.public_subnet_ids

  eks_role_arn  = module.iam.eks_role_arn
  node_role_arn = module.iam.node_role_arn
}

data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"]

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }
}
