module "au_privileged_identity" {
  source       = "../modules/administrative-unit"
  display_name = "AU-${local.prefix}-Privileged-Identity"
  description  = "Administrative unit boundary for privileged identity governance."
  members      = data.azuread_users.privileged.object_ids
}

module "au_external_collaboration" {
  source       = "../modules/administrative-unit"
  display_name = "AU-${local.prefix}-External-Collaboration"
  description  = "Administrative unit boundary for guest and B2B identities."
  members      = data.azuread_users.guests.object_ids
}
