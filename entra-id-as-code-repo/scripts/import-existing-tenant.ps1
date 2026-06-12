<#
Generates example terraform import commands for existing Entra groups matching a prefix.
#>
param(
  [Parameter(Mandatory=$true)] [string] $TenantId,
  [Parameter(Mandatory=$true)] [string] $Prefix
)

Connect-MgGraph -TenantId $TenantId -Scopes "Group.Read.All"
$groups = Get-MgGroup -Filter "startswith(displayName,'$Prefix')" -All
foreach ($g in $groups) {
  $safe = ($g.DisplayName -replace '[^a-zA-Z0-9_]', '_').ToLower()
  "terraform import azuread_group.$safe $($g.Id)"
}
