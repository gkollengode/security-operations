# Atmos EKS Platform (Cloud Posse style)

This repository is a scaffold for managing an AWS EKS platform using
Cloud Posse's Atmos layout with modular Terraform components for:

* EKS cluster (using existing VPC and security groups passed as variables)
* EKS managed addons (CNI, CoreDNS, kube-proxy)
* Karpenter
* FluxCD GitOps
* Monitoring integrations for Splunk and CrowdStrike
* Flux workloads module for multiple Git repositories

All infrastructure is driven through Atmos stacks under `stacks/` and
Terraform components under `components/terraform/`.
