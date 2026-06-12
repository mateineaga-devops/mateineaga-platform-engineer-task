output "jfrog_virtual_repo_key" {
  value       = artifactory_virtual_npm_repository.jfrog-npm-virtual-repo.project_key
  description = "JFROG virtual repo key"
}
