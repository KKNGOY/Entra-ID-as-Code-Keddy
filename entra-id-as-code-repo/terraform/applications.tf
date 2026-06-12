module "automation_app" {
  source       = "../modules/app-registration"
  display_name = "app-${lower(var.organization_prefix)}-entra-iac-${var.environment}"
}
