terraform {
  required_providers {
    artifactory = {
      source  = "jfrog/artifactory"
      version = "12.3.3"
    }
    azurerm = {
      source  = "hashicorp/azurerm"
      version = ">= 4.23, < 4.30"
    }
    azuread = {
      source  = "hashicorp/azuread"
      version = ">= 2.41.0, < 3.0"
    }
  }
}

provider "artifactory" {
  url          = "${var.artifactory_url}/artifactory"
  access_token = var.artifactory_access_token
}

provider "azurerm" {
  features {}
}
