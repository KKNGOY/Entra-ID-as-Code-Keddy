# Deployment Guide

## 1. Update tfvars

Edit `environments/prod.tfvars` and replace the placeholder tenant ID.

## 2. Authenticate

For local testing:

```bash
az cloud set --name AzureUSGovernment
az login --tenant <tenant-id>
```

## 3. Run Terraform

```bash
cd terraform
terraform init
terraform plan -var-file=../environments/prod.tfvars
terraform apply -var-file=../environments/prod.tfvars
```

## 4. Validate

Confirm:

- Groups exist
- Break-glass group is populated
- CA policies are report-only
- Sign-in logs show expected policy impact

## 5. Enforce

Change:

```hcl
conditional_access_state = "enabled"
```

Only after production validation.
