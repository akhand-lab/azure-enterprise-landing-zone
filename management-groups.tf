# -----------------------------------------------------------------------------
# MICROSOFT CAF MANAGEMENT GROUP HIERARCHY
# -----------------------------------------------------------------------------
data "azurerm_client_config" "current" {}

resource "azurerm_management_group" "root" {
  name         = "mg-${var.org_id}-root"
  display_name = "${upper(var.org_id)} Enterprise Root"
}

resource "azurerm_management_group" "platform" {
  name                       = "mg-${var.org_id}-platform"
  display_name               = "Platform"
  parent_management_group_id = azurerm_management_group.root.id
}

resource "azurerm_management_group" "platform_children" {
  for_each = toset(["identity", "management", "connectivity"])

  name                       = "mg-${var.org_id}-platform-${each.key}"
  display_name               = title(each.key)
  parent_management_group_id = azurerm_management_group.platform.id
}

resource "azurerm_management_group" "landing_zones" {
  name                       = "mg-${var.org_id}-landing-zones"
  display_name               = "Landing Zones"
  parent_management_group_id = azurerm_management_group.root.id
}

resource "azurerm_management_group" "lz_archetypes" {
  for_each = toset(["corp", "online"])

  name                       = "mg-${var.org_id}-lz-${each.key}"
  display_name               = title(each.key)
  parent_management_group_id = azurerm_management_group.landing_zones.id
}

resource "azurerm_management_group" "sandbox" {
  name                       = "mg-${var.org_id}-sandbox"
  display_name               = "Sandbox"
  parent_management_group_id = azurerm_management_group.root.id
}

resource "azurerm_management_group" "decommissioned" {
  name                       = "mg-${var.org_id}-decommissioned"
  display_name               = "Decommissioned"
  parent_management_group_id = azurerm_management_group.root.id
}
