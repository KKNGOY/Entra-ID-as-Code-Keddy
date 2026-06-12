# Entra ID as Code Landing Zone

Production-oriented starter repository for deploying Microsoft Entra ID controls with Terraform.

## What this deploys

- Security groups
- Role-assignable privileged groups
- Administrative units
- App registrations
- Service principals
- Named locations
- Conditional Access policies in report-only mode
- Break-glass exclusion group
- GitHub Actions workflows
- Azure DevOps pipeline
- Azure Government / GCC High compatible provider configuration
- NIST 800-53 and Zero Trust alignment documentation

## Repository layout

```text
.github/workflows/       GitHub Actions plan/apply workflows
terraform/               Root Terraform configuration
environments/            dev/test/prod tfvars
modules/                 Reusable Terraform modules
policies/                Conditional Access policy reference JSON
scripts/                 Bootstrap and validation scripts
docs/                    Architecture and governance documentation
```

## Quick start

```bash
cd terraform
terraform init
terraform plan -var-file=../environments/dev.tfvars
terraform apply -var-file=../environments/dev.tfvars
```

## Important production note

Conditional Access policies are intentionally deployed in report-only mode by default:

```hcl
conditional_access_state = "enabledForReportingButNotEnforced"
```

Move to enforcement only after validating sign-in logs and break-glass exclusions.

## Required permissions

The deployment identity needs Microsoft Graph permissions appropriate to what you deploy, commonly:

- Group.ReadWrite.All
- Application.ReadWrite.All
- Policy.ReadWrite.ConditionalAccess
- Directory.ReadWrite.All
- RoleManagement.ReadWrite.Directory, if using privileged access assignments

Admin consent is required.

## Azure Government

Set this variable for GCC High / Azure Government:

```hcl
cloud_environment = "usgovernment"
```

For commercial Azure:

```hcl
cloud_environment = "public"
```
