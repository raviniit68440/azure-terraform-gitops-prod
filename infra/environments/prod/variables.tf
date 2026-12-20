variable "environment" {
  type        = string
  description = "Deployment environment (dev/prod)"
  default     = "prod"
}

variable "location" {
  type        = string
  description = "Azure region"
  default     = "eastus2"
}

variable "tags" {
  type        = map(string)
  description = "Standard FinOps/Governance tags"
  default = {
    ManagedBy   = "Terraform"
    Environment = "prod"
    CostCenter  = "CC-1001"
    Owner       = "PlatformEngineering"
  }
}
