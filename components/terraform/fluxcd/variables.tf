variable "region" {
  description = "AWS region"
  type        = string
}

variable "cluster_name" {
  description = "EKS cluster name"
  type        = string
}

variable "flux_namespace" {
  description = "Namespace for FluxCD"
  type        = string
  default     = "flux-system"
}
