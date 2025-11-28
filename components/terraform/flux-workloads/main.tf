resource "kubernetes_manifest" "git_repository" {
  for_each = var.git_repositories

  manifest = {
    apiVersion = "source.toolkit.fluxcd.io/v1"
    kind       = "GitRepository"
    metadata = {
      name      = each.key
      namespace = var.flux_namespace
    }
    spec = {
      interval = "1m"
      url      = each.value.url
      ref = {
        branch = each.value.branch
      }
    }
  }
}

resource "kubernetes_manifest" "kustomization" {
  for_each = var.git_repositories

  manifest = {
    apiVersion = "kustomize.toolkit.fluxcd.io/v1"
    kind       = "Kustomization"
    metadata = {
      name      = "${each.key}-kustomization"
      namespace = var.flux_namespace
    }
    spec = {
      interval = "1m"
      path     = each.value.path
      prune    = true
      sourceRef = {
        kind = "GitRepository"
        name = each.key
      }
    }
  }
}
