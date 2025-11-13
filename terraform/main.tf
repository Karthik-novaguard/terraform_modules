provider "aws" {
  region = "us-east-1"
}

module "vpc" {
  source              = "../modules/vpc"
  vpc_cidr            = "10.0.0.0/16"
  public_subnet_cidr  = "10.0.1.0/24"
  private_subnet_cidr = "10.0.2.0/24"
  az                  = "us-east-1a"
}

module "sg" {
  source        = "../modules/security_groups"
  vpc_id        = module.vpc.vpc_id
  allowed_ports = [22, 80] # SSH + HTTP
}

module "ec2" {
  source             = "../modules/ec2"
  instance_name      = "myinstance"
  instance_type      = "t2.micro"
  ami_id             = "ami-0cae6d6fe6048ca2c"
  subnet_id          = module.vpc.public_subnet_id
  security_group_ids = [module.sg.SG_ids]
}

output "ec2_public_ip" {
  value = module.ec2.public_ip
}
