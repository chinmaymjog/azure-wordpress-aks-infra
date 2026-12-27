# Part of globally unique Azure names, so change it: lowercase letters and digits,
# at most 9 characters. The hub resource group and state storage names follow it.
project  = "k8s21551"
username = "webadmin"

# HUB variables 
hub_location       = "eastus2"
hub_location_short = "eus2"
hub_env            = "hub"

# AKS Version
kubernetes_version = "1.34.2"
