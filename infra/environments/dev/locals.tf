locals {
  region_short = "eus2"
  name_prefix  = "${var.workload}-${var.environment}-${local.region_short}-001"
  common_tags = merge(var.tags, {
    Workload    = var.workload
    Environment = var.environment
  })
}
