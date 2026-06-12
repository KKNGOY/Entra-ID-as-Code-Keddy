variable "display_name" { type = string }
variable "owners" { type = list(string) default = [] }
variable "identifier_uris" { type = list(string) default = [] }

resource "azuread_application" "this" {
  display_name    = var.display_name
  owners          = var.owners
  identifier_uris = var.identifier_uris
}

resource "azuread_service_principal" "this" {
  client_id = azuread_application.this.client_id
  owners    = var.owners
}

output "application_object_id" { value = azuread_application.this.object_id }
output "client_id" { value = azuread_application.this.client_id }
output "service_principal_object_id" { value = azuread_service_principal.this.object_id }
