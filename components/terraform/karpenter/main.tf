resource "helm_release" "karpenter" {
  name       = "karpenter"
  namespace  = var.karpenter_namespace
  repository = "oci://public.ecr.aws/karpenter"
  chart      = "karpenter"
  version    = var.karpenter_version

  create_namespace = true

  values = [
    yamlencode({
      settings = {
        clusterName = var.cluster_name
      }
    })
  ]
}
