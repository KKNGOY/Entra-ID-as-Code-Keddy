variable "display_name" { type = string }
variable "description" { type = string }
variable "owners" { type = list(string) default = [] }
variable "members" { type = list(string) default = [] }
variable "role_assignable" { type = bool default = false }

resource "azuread_group" "this" {
  display_name            = var.display_name
  description             = var.description
  security_enabled        = true
  mail_enabled            = false
  assignable_to_role      = var.role_assignable
  prevent_duplicate_names = true

  owners  = var.owners
  members = var.members
}

output "group_id" { value = azuread_group.this.object_id }
output "display_name" { value = azuread_group.this.display_name }
