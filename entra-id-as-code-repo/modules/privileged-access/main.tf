variable "group_display_name" { type = string }
variable "description" { type = string }
variable "members" { type = list(string) default = [] }

resource "azuread_group" "this" {
  display_name            = var.group_display_name
  description             = var.description
  security_enabled        = true
  mail_enabled            = false
  assignable_to_role      = true
  prevent_duplicate_names = true
  members                 = var.members
}

output "group_id" { value = azuread_group.this.object_id }
