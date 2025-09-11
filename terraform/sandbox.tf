module "sandbox" {
  source = "./modules/aft-account-request"

  control_tower_parameters = {
    AccountEmail              = "sandbox+miracle@mail.com"
    AccountName               = "sandbox-testing"
    ManagedOrganizationalUnit = "darojas-core-ou"
    SSOUserEmail              = "sandbox+miracle@mail.com"
    SSOUserFirstName          = "Sandbox"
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

  account_customizations_name = "sandbox-testing"
}
