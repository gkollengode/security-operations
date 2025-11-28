variable "region" {
  description = "AWS region"
  type        = string
}

variable "cluster_name" {
  description = "EKS cluster name"
  type        = string
}

variable "flux_namespace" {
  description = "Flux namespace where controllers are installed"
  type        = string
  default     = "flux-system"
}

variable "git_repositories" {
  description = "Map of Flux Git repositories and paths to sync"
  type = map(object({
    url    = string
    branch = string
    path   = string
  }))
}
