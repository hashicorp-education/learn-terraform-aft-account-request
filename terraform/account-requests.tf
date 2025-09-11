module "production" {
  source = "./modules/aft-account-request"

  control_tower_parameters = {
    AccountEmail              = "production+miracle@mail.com"
    AccountName               = "production"
    ManagedOrganizationalUnit = "darojas-core-ou"
    SSOUserEmail              = "production+miracle@mail.com"
    SSOUserFirstName          = "production"
    SSOUserLastName           = "testing"
  }

  account_tags = {
    "Learn Tutorial" = "AFT"
  }

  change_management_parameters = {
    change_requested_by = "HashiCorp Learn"
    change_reason       = "Learn AWS Control Tower Account Factory for Terraform"
  }

  custom_fields = {
    group = "non-prod"
  }

  account_customizations_name = "production"
}
