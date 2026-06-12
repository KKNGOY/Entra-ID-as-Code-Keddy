variable "tenant_id" {
  description = "Microsoft Entra tenant ID."
  type        = string
}

variable "environment" {
  description = "Environment name, such as dev, test, prod."
  type        = string
}

variable "cloud_environment" {
  description = "public or usgovernment."
  type        = string
  default     = "usgovernment"

  validation {
    condition     = contains(["public", "usgovernment"], var.cloud_environment)
    error_message = "cloud_environment must be public or usgovernment."
  }
}

variable "organization_prefix" {
  description = "Short organization prefix used in names."
  type        = string
  default     = "NGK"
}

variable "conditional_access_state" {
  description = "enabled, disabled, or enabledForReportingButNotEnforced."
  type        = string
  default     = "enabledForReportingButNotEnforced"
}

variable "trusted_locations" {
  description = "Trusted public IP CIDR ranges for named locations."
  type        = list(string)
  default     = []
}

variable "break_glass_upns" {
  description = "Existing break-glass account UPNs. Accounts are not created by default."
  type        = list(string)
  default     = []
}

variable "privileged_user_upns" {
  description = "Existing privileged user UPNs to add to privileged group."
  type        = list(string)
  default     = []
}

variable "guest_user_upns" {
  description = "Existing guest UPNs to add to guest governance group."
  type        = list(string)
  default     = []
}
