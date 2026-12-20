module "gitops" {
  source      = "../../modules/gitops_aks"
  environment = "prod"
  location    = var.location
  tags        = var.tags
  node_count  = 3
}
