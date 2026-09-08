#module "sandbox" {
#  source = "./modules/aft-account-request"

#  control_tower_parameters = {
#    AccountEmail              = "<ACCOUNT EMAIL>"
#    AccountName               = "sandbox-aft"
#    ManagedOrganizationalUnit = "Learn AFT"
#    SSOUserEmail              = "<SSO EMAIL>"
#    SSOUserFirstName          = "Sandbox"
#    SSOUserLastName           = "AFT"
#  }

#  account_tags = {
#    "Learn Tutorial" = "AFT"
#  }

#  change_management_parameters = {
#    change_requested_by = "HashiCorp Learn"
#    change_reason       = "Learn AWS Control Tower Account Factory for Terraform"
#  }

#  custom_fields = {
#    group = "non-prod"
#  }

#  account_customizations_name = "sandbox"
#}

module "hub" {
  source = "./modules/aft-account-request"

  control_tower_parameters = {
    AccountEmail              = "cloud+aws.hub@superfile.com"
    AccountName               = "hub"
    ManagedOrganizationalUnit = "hub"
    SSOUserEmail              = "cloud+aws.hub@superfile.com"
    SSOUserFirstName          = "Admin"
    SSOUserLastName           = "Account"
  }

  account_tags = {
    "Learn Tutorial" = "AFT"
  }

  change_management_parameters = {
    change_requested_by = "Matt White"
    change_reason       = "Adding hub account"
  }

  custom_fields = {
    group = "hub"
  }

  account_customizations_name = "hub"
}
