variable "region" {
  description = "AWS region"
  type        = string
}

variable "cluster_name" {
  description = "Existing EKS cluster name"
  type        = string
}

variable "cni_version" {
  description = "AWS VPC CNI addon version"
  type        = string
  default     = "v1.18.0-eksbuild.1"
}

variable "coredns_version" {
  description = "CoreDNS addon version"
  type        = string
  default     = "v1.11.1-eksbuild.1"
}

variable "kube_proxy_version" {
  description = "kube-proxy addon version"
  type        = string
  default     = "v1.31.0-eksbuild.1"
}

variable "tags" {
  description = "Tags applied to addons"
  type        = map(string)
  default     = {}
}
