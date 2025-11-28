variable "region" {
  description = "AWS region"
  type        = string
}

variable "cluster_name" {
  description = "EKS cluster name"
  type        = string
}

variable "splunk_namespace" {
  description = "Namespace for Splunk connectors"
  type        = string
  default     = "splunk"
}

variable "splunk_hec_url" {
  description = "Splunk HEC URL"
  type        = string
}

variable "splunk_hec_token" {
  description = "Splunk HEC token"
  type        = string
  sensitive   = true
}

variable "crowdstrike_namespace" {
  description = "Namespace for CrowdStrike agents"
  type        = string
  default     = "crowdstrike"
}

variable "crowdstrike_customer_id" {
  description = "CrowdStrike customer ID"
  type        = string
}

variable "tags" {
  description = "Tags if needed"
  type        = map(string)
  default     = {}
}
