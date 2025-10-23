resource "azurerm_resource_group" "boilerplate" {
  name     = var.resource_group_name
  location = var.location
  tags = merge(
    { name = var.resource_group_name },
    local.tags
  )
}
