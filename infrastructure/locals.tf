data "azurerm_client_config" "current" {}
locals {
  local_npm_repository_key   = "${var.project_name}-${var.environment}-local"
  remote_npm_repository_key  = "${var.project_name}-${var.environment}-remote"
  virtual_npm_repository_key = "${var.project_name}-${var.environment}-virtual"
}
