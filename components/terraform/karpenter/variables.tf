variable "region" {
  description = "AWS region"
  type        = string
}

variable "cluster_name" {
  description = "EKS cluster name"
  type        = string
}

variable "karpenter_namespace" {
  description = "Namespace for Karpenter"
  type        = string
  default     = "karpenter"
}

variable "karpenter_version" {
  description = "Karpenter Helm chart version"
  type        = string
  default     = "v0.32.10"
}

variable "oidc_provider_arn" {
  description = "OIDC provider ARN for the cluster (for IRSA)"
  type        = string
}

variable "tags" {
  description = "Tags to apply to Karpenter resources"
  type        = map(string)
  default     = {}
}
