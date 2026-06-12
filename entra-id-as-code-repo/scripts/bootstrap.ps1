<#
Bootstrap helper for Entra ID as Code.
Run from an elevated PowerShell session after installing Microsoft Graph PowerShell.
#>
param(
  [Parameter(Mandatory=$true)] [string] $TenantId,
  [string] $DisplayName = "app-entra-iac-bootstrap"
)

Connect-MgGraph -TenantId $TenantId -Scopes "Application.ReadWrite.All","Directory.ReadWrite.All","Policy.ReadWrite.ConditionalAccess","RoleManagement.ReadWrite.Directory"

$app = New-MgApplication -DisplayName $DisplayName
$sp  = New-MgServicePrincipal -AppId $app.AppId

Write-Host "Created application: $($app.DisplayName)"
Write-Host "ClientId: $($app.AppId)"
Write-Host "ServicePrincipalObjectId: $($sp.Id)"
Write-Host "Grant admin consent for required Graph permissions before Terraform deployment."
