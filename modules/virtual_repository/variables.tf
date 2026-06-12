variable "virtual_npm_key" {
  type        = string
  description = "the identity key of the virtual repo"
}

variable "repositories" {
  type        = list(any)
  description = "list of repositories passed to virtual repo"
}

variable "default_deployment_repo" {
  type        = string
  description = "default local repo which will be used for local deployment in the virtual repo"
}
