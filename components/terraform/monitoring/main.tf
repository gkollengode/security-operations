resource "helm_release" "splunk_connect" {
  name       = "splunk-connect"
  namespace  = var.splunk_namespace
  repository = "https://splunk.github.io/splunk-connect-for-kubernetes"
  chart      = "splunk-connect-for-kubernetes"
  version    = "1.9.0"

  create_namespace = true

  values = [
    yamlencode({
      global = {
        splunk = {
          hec = {
            host  = var.splunk_hec_url
            token = var.splunk_hec_token
          }
        }
      }
    })
  ]
}

resource "helm_release" "crowdstrike_falcon" {
  name       = "crowdstrike-falcon"
  namespace  = var.crowdstrike_namespace
  repository = "https://crowdstrike.github.io/falcon-helm"
  chart      = "falcon-sensor"
  version    = "1.0.0"

  create_namespace = true

  values = [
    yamlencode({
      falcon = {
        cid = var.crowdstrike_customer_id
      }
    })
  ]
}
