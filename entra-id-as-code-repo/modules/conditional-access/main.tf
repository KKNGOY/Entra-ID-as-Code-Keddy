variable "display_name" { type = string }
variable "state" { type = string }
variable "included_groups" { type = list(string) default = [] }
variable "excluded_groups" { type = list(string) default = [] }
variable "included_applications" { type = list(string) default = ["All"] }
variable "built_in_controls" { type = list(string) default = ["mfa"] }
variable "client_app_types" { type = list(string) default = ["all"] }

resource "azuread_conditional_access_policy" "this" {
  display_name = var.display_name
  state        = var.state

  conditions {
    users {
      included_groups = var.included_groups
      excluded_groups = var.excluded_groups
    }

    applications {
      included_applications = var.included_applications
    }

    client_app_types = var.client_app_types
  }

  grant_controls {
    operator          = "OR"
    built_in_controls = var.built_in_controls
  }
}

output "policy_id" { value = azuread_conditional_access_policy.this.id }
