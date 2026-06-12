terraform {
  required_providers {
    artifactory = {
      source  = "jfrog/artifactory"
      version = "12.3.3"
    }
  }
}

resource "artifactory_local_npm_repository" "jfrog-npm-local-repo" {
  key         = var.local_npm_key
  description = "JFROG local npm repository"
}
