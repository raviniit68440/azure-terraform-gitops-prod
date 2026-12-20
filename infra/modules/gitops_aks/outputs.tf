output "aks_id" { value = azurerm_kubernetes_cluster.this.id }
output "acr_login_server" { value = azurerm_container_registry.this.login_server }
