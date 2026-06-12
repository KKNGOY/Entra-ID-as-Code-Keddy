module "ca_require_mfa_privileged" {
  source       = "../modules/conditional-access"
  display_name = "CA001-${local.prefix}-Require-MFA-Privileged-Users"
  state        = var.conditional_access_state

  included_groups = [module.privileged_users_group.group_id]
  excluded_groups = [module.break_glass_group.group_id]

  built_in_controls = ["mfa"]
}

resource "azuread_conditional_access_policy" "block_legacy_auth" {
  display_name = "CA002-${local.prefix}-Block-Legacy-Authentication"
  state        = var.conditional_access_state

  conditions {
    users {
      included_users  = ["All"]
      excluded_groups = [module.break_glass_group.group_id]
    }

    applications {
      included_applications = ["All"]
    }

    client_app_types = ["exchangeActiveSync", "other"]
  }

  grant_controls {
    operator          = "OR"
    built_in_controls = ["block"]
  }
}

resource "azuread_conditional_access_policy" "guest_mfa" {
  display_name = "CA003-${local.prefix}-Require-MFA-Guests"
  state        = var.conditional_access_state

  conditions {
    users {
      included_groups = [module.guest_governance_group.group_id]
      excluded_groups = [module.break_glass_group.group_id]
    }

    applications {
      included_applications = ["All"]
    }

    client_app_types = ["all"]
  }

  grant_controls {
    operator          = "OR"
    built_in_controls = ["mfa"]
  }
}
