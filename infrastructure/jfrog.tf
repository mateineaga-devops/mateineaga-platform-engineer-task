module "jfrog_local_npm_repository" {
  source = "../modules/local_repository"

  local_npm_key = local.local_npm_repository_key
}

module "jfrog_remote_npm_repository" {
  source = "../modules/remote_repository"

  remote_npm_key = local.remote_npm_repository_key
  remote_npm_url = var.npm_remote_url
}

module "jfrog_virtual_npm_repository" {
  source = "../modules/virtual_repository"

  virtual_npm_key         = local.virtual_npm_repository_key
  repositories            = [module.jfrog_local_npm_repository.jfrog_local_repo_key, module.jfrog_remote_npm_repository.jfrog_remote_repo_key]
  default_deployment_repo = module.jfrog_local_npm_repository.jfrog_local_repo_key
}
