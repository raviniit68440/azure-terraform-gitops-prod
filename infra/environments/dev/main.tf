module "gitops" {
  source      = "../../modules/gitops_aks"
  environment = "dev"
  location    = var.location
  tags        = var.tags
  node_count  = 2
}
