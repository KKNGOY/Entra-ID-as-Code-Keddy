param(
  [ValidateSet('dev','test','prod')] [string] $Environment = 'dev',
  [switch] $Apply
)

Push-Location "$PSScriptRoot/../terraform"
terraform init
terraform fmt -check
terraform validate
terraform plan -var-file="../environments/$Environment.tfvars" -out=tfplan
if ($Apply) {
  terraform apply tfplan
}
Pop-Location
