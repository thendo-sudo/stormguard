resource "kubernetes_namespace_v1" "dev" {
  metadata {
    name = var.namespace
    labels = {
      environment = "dev"
      managed-by  = "terraform"
      project     = "stormguard"
    }
  }
}

output "namespace_name" {
  value = kubernetes_namespace_v1.dev.metadata[0].name
}