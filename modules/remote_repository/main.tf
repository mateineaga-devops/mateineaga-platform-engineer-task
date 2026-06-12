terraform {
  required_providers {
    artifactory = {
      source  = "jfrog/artifactory"
      version = "12.3.3"
    }
  }
}

resource "artifactory_remote_npm_repository" "jfrog-npm-remote-repo" {
  key                                  = var.remote_npm_key
  url                                  = var.remote_npm_url
  description                          = "JFROG remote npm repository"
  list_remote_folder_items             = true
  mismatching_mime_types_override_list = "application/json,application/xml"
}
