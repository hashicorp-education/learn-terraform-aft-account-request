###############################################################################
# AFT Account Request for ModelPeeps-PreProd OU
###############################################################################
module "ModelPeeps_dev" {
  source = "./modules/aft-account-request"

  control_tower_parameters = {
    AccountEmail              = "control+dev@modelpeeps.com"
    AccountName               = "ModelPeeps-Dev"
    ManagedOrganizationalUnit = "ModelPeeps-PreProd"
  }

  account_tags = {
    "Provisioned By" = "bikash.yadav"
    "Environment" = "Development"
    "Provisioned Via" = "AFT"
    "Project" = "ModelPeeps"
  }

  change_management_parameters = {
    change_requested_by = "DevOps Team"
    change_reason       = "Account for deploying the development environment of ModelPeeps"
  }

  custom_fields = {
    group = "non-prod"
  }

  account_customizations_name = "ModelPeeps-Dev"
}

module "ModelPeeps_stage" {
  source = "./modules/aft-account-request"

  control_tower_parameters = {
    AccountEmail              = "control+stage@modelpeeps.com"
    AccountName               = "ModelPeeps-Stage"
    ManagedOrganizationalUnit = "ModelPeeps-PreProd"
  }

  account_tags = {
    "Provisioned By" = "bikash.yadav"
    "Provisioned Via" = "AFT"
    "Environment" = "Staging"
    "Project" = "ModelPeeps"
  }

  change_management_parameters = {
    change_requested_by = "DevOps Team"
    change_reason       = "Account for deploying the staging environment of ModelPeeps"
  }

  custom_fields = {
    group = "non-prod"
  }

  account_customizations_name = "ModelPeeps-Stage"
}

###############################################################################
# AFT Account Request for ModelPeeps-Prod OU
###############################################################################
module "ModelPeeps_prod" {
  source = "./modules/aft-account-request"

  control_tower_parameters = {
    AccountEmail              = "control+prod@modelpeeps.com"
    AccountName               = "ModelPeeps-Prod"
    ManagedOrganizationalUnit = "ModelPeeps-Prod"
  }

  account_tags = {
    "Provisioned By" = "bikash.yadav"
    "Environment" = "Production"
    "Provisioned Via" = "AFT"
    "Project" = "ModelPeeps"
  }

  change_management_parameters = {
    change_requested_by = "DevOps Team"
    change_reason       = "Account for deploying the production environment of ModelPeeps"
  }

  custom_fields = {
    group = "prod"
  }

  account_customizations_name = "ModelPeeps-Prod"
}

###############################################################################
# AFT Account Request for ModelPeeps-DevOps OU
###############################################################################
module "ModelPeeps_devops" {
  source = "./modules/aft-account-request"

  control_tower_parameters = {
    AccountEmail              = "control+devops@modelpeeps.com"
    AccountName               = "ModelPeeps-DevOps"
    ManagedOrganizationalUnit = "ModelPeeps-DevOps"
  }

  account_tags = {
    "Provisioned By" = "bikash.yadav"
    "Environment" = "Shared"
    "Provisioned Via" = "AFT"
    "Project" = "ModelPeeps"
  }

  change_management_parameters = {
    change_requested_by = "DevOps Team"
    change_reason       = "Account for deploying common docker images for all environment of ModelPeeps"
  }

  custom_fields = {
    group = "shared"
  }

  account_customizations_name = "ModelPeeps-DevOps"
}