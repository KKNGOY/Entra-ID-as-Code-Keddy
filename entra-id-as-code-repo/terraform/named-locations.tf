resource "azuread_named_location" "trusted_corporate_ips" {
  count        = length(var.trusted_locations) > 0 ? 1 : 0
  display_name = "NL-${local.prefix}-Trusted-Corporate-IPs"

  ip {
    ip_ranges = var.trusted_locations
    trusted   = true
  }
}
