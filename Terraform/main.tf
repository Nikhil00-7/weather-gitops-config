module "vpc" {
  source = "./module/vpc"
  vpc_name =  "my-vpc"
  environment = var.env
  cidr_block = var.cidr_block
}

module "oidc" {
  source = "./module/oidc"
  oidc_url = module.eks.oidc_issuer_url
}

module "iam"{
 source = "./module/iam"
oidc_url = module.eks.oidc_issuer_url
oidc_provider_arn = module.oidc.oidc_provider_arn
node_role_name = var.node_role_name
cluster_role_name = var.cluster_role_name
}

module "eks"{
source = "./module/eks"
environment = var.env
vpc_id = module.vpc.vpc_id
cluster_name = var.cluster_name 
application = var.application 
private_subnets_id = module.vpc.aws_private_subnets_id
cluster_role_arn = module.iam.eks_cluster_role_arn
worker_node = var.worker_node_name
worker_node_arn = module.iam.worker_node_role_arn
}

module "ecr"{
source  ="./module/ecr"
}

module "alb" {
  source = "./module/alb"
aws_region = "us-east-1"
alb_role_arn = module.iam.alb_controller_role_arn
eks_cluster_name = module.eks.eks_cluster_name
external_dns_arn = module.iam.external_dns_role_arn
}
