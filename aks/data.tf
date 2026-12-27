# Same names deploy.sh builds when it creates the state storage.
locals {
  hub_rgname   = "rg-${var.project}-hub-${var.hub_location_short}"
  tf_staccount = "st${var.project}hub${var.hub_location_short}"
  tf_container = "tfstate-${var.project}"
}

data "terraform_remote_state" "hub" {
  backend = "azurerm"
  config = {
    resource_group_name  = local.hub_rgname
    storage_account_name = local.tf_staccount
    container_name       = local.tf_container
    key                  = "hub-${var.project}-${var.hub_env}-${var.hub_location_short}.tfstate"
  }
}
