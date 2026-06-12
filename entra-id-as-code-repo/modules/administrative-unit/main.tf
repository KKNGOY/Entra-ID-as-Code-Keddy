variable "display_name" { type = string }
variable "description" { type = string }
variable "members" { type = list(string) default = [] }

resource "azuread_administrative_unit" "this" {
  display_name              = var.display_name
  description               = var.description
  hidden_membership_enabled = false
}

resource "azuread_administrative_unit_member" "members" {
  for_each = toset(var.members)

  administrative_unit_object_id = azuread_administrative_unit.this.object_id
  member_object_id              = each.value
}

output "administrative_unit_id" { value = azuread_administrative_unit.this.object_id }
