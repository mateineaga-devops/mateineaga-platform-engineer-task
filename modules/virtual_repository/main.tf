terraform {
  required_providers {
    artifactory = {
      source  = "jfrog/artifactory"
      version = "12.3.3"
    }
  }
}

resource "artifactory_virtual_npm_repository" "jfrog-npm-virtual-repo" {
  key                     = var.virtual_npm_key
  repositories            = var.repositories
  description             = "JFROG virtual npm repository"
  default_deployment_repo = var.default_deployment_repo
}
