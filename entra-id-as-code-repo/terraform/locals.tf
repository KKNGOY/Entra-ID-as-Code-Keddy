locals {
  prefix = upper("${var.organization_prefix}-${var.environment}")

  common_tags = {
    ManagedBy   = "Terraform"
    Workload    = "EntraID"
    Environment = var.environment
  }
}
