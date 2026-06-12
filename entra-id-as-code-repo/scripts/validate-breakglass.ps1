param(
  [Parameter(Mandatory=$true)] [string] $TenantId,
  [Parameter(Mandatory=$true)] [string[]] $BreakGlassUpns
)

Connect-MgGraph -TenantId $TenantId -Scopes "User.Read.All","Group.Read.All"
foreach ($upn in $BreakGlassUpns) {
  $u = Get-MgUser -UserId $upn -ErrorAction SilentlyContinue
  if ($null -eq $u) {
    Write-Warning "Missing break-glass account: $upn"
  } else {
    Write-Host "Found break-glass account: $upn"
  }
}
