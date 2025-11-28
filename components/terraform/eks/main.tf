module "eks" {
  source  = "cloudposse/eks-cluster/aws"
  version = "~> 2.0"

  name                       = var.cluster_name
  region                     = var.region
  vpc_id                     = var.vpc_id
  subnet_ids                 = var.private_subnet_ids
  kubernetes_version         = var.kubernetes_version
  cluster_security_group_id  = var.cluster_security_group_id
  worker_security_group_ids  = var.worker_security_group_ids
  tags                       = var.tags
}

output "cluster_name" {
  value       = module.eks.eks_cluster_id
  description = "EKS cluster name"
}

output "cluster_arn" {
  value       = module.eks.eks_cluster_arn
  description = "EKS cluster ARN"
}

output "cluster_endpoint" {
  value       = module.eks.eks_cluster_endpoint
  description = "EKS cluster endpoint"
}

output "cluster_security_group_id" {
  value       = module.eks.eks_cluster_security_group_id
  description = "Cluster security group ID"
}

output "cluster_version" {
  value       = module.eks.eks_cluster_version
  description = "EKS cluster Kubernetes version"
}

output "oidc_provider_arn" {
  value       = module.eks.eks_cluster_oidc_issuer_arn
  description = "OIDC provider ARN for the cluster"
}
