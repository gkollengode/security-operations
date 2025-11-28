resource "helm_release" "flux" {
  name       = "flux2"
  namespace  = var.flux_namespace
  repository = "https://fluxcd-community.github.io/helm-charts"
  chart      = "flux2"
  version    = "2.12.0"

  create_namespace = true
}
