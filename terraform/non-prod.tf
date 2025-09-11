module "non-prod" {
  source = "./modules/aft-account-request"

  control_tower_parameters = {
    AccountEmail              = "non-prod+testing@mail.com"
    AccountName               = "nonprod"
    ManagedOrganizationalUnit = "aft-ou (ou-rnwe-9nsxx8yi)"
    SSOUserEmail              = "non-prod+testing@mail.com"
    SSOUserFirstName          = "nonprod"
    SSOUserLastName           = "AFT"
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

  account_customizations_name = "sandbox"
}