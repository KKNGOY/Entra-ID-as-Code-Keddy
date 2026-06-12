# Configure after creating the storage account used for Terraform state.
# terraform {
#   backend "azurerm" {
#     resource_group_name  = "rg-tfstate-identity-prod"
#     storage_account_name = "sttfstateidentityprod"
#     container_name       = "tfstate"
#     key                  = "entra-id-as-code.tfstate"
#     environment          = "usgovernment"
#   }
# }
