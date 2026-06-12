data "azuread_users" "break_glass" {
  user_principal_names = var.break_glass_upns
}

data "azuread_users" "privileged" {
  user_principal_names = var.privileged_user_upns
}

data "azuread_users" "guests" {
  user_principal_names = var.guest_user_upns
}

module "break_glass_group" {
  source       = "../modules/security-group"
  display_name = "${local.prefix}-CA-BreakGlass-Exclusion"
  description  = "Accounts excluded from Conditional Access lockout scenarios. Keep membership extremely limited."
  members      = data.azuread_users.break_glass.object_ids
}

module "privileged_users_group" {
  source          = "../modules/privileged-access"
  group_display_name = "${local.prefix}-Privileged-Users"
  description     = "Privileged workforce identities requiring strong authentication and governance."
  members         = data.azuread_users.privileged.object_ids
}

module "identity_admins_group" {
  source          = "../modules/privileged-access"
  group_display_name = "${local.prefix}-Identity-Admins"
  description     = "Role-assignable identity administration group."
}

module "guest_governance_group" {
  source       = "../modules/security-group"
  display_name = "${local.prefix}-Guest-Governance"
  description  = "Guest and B2B identities under enhanced monitoring and access review."
  members      = data.azuread_users.guests.object_ids
}

module "workload_identity_owners_group" {
  source       = "../modules/security-group"
  display_name = "${local.prefix}-Workload-Identity-Owners"
  description  = "Owners responsible for service principals, app registrations, and workload identities."
}
