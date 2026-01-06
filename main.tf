resource "azurerm_resource_group" "rg_main" {
  name     = "rg-mini-empresa-${var.environment}"
  location = var.location
  tags = {
    owner       = "devops-team"
    environment = var.environment
    cost_center = "core-minienpresa"
  }
}
module "networking" {
  source              = "./modules/networking"
  resource_group_name = azurerm_resource_group.rg_main.name
  location            = azurerm_resource_group.rg_main.location
  name_prefix         = "mini-empresa"
  tags = {
    owner       = "devops-team"
    environment = var.environment
    cost_center = "core-minienpresa"
  }
}