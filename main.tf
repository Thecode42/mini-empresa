resource "azurerm_resource_group" "rg_main" {
  name     = "rg-mini-empresa-${var.environment}"
  location = var.location
  tags = {
    owner       = "devops-team"
    environment = var.environment
    cost_center = "core-minienpresa"
  }
}