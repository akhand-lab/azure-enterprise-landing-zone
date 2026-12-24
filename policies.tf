# -----------------------------------------------------------------------------
# ENTERPRISE GOVERNANCE — Azure Policy Guardrails at Management Group Scope
# -----------------------------------------------------------------------------

# Built-in Policy Definition: Allowed locations
data "azurerm_policy_definition" "allowed_locations" {
  display_name = "Allowed locations"
}

# Built-in Policy Definition: Require a tag on resource groups
data "azurerm_policy_definition" "require_tag_rg" {
  display_name = "Require a tag on resource groups"
}

# Restrict workload deployments to approved sovereign/enterprise regions
resource "azurerm_management_group_policy_assignment" "allowed_locations" {
  name                 = "deny-unapproved-regions"
  display_name         = "Enforce Approved Azure Regions"
  management_group_id  = azurerm_management_group.landing_zones.id
  policy_definition_id = data.azurerm_policy_definition.allowed_locations.id
  enforce              = true

  parameters = jsonencode({
    listOfAllowedLocations = {
      value = var.allowed_locations
    }
  })
}

# Enforce FinOps CostCenter tag across all Landing Zone Resource Groups
resource "azurerm_management_group_policy_assignment" "require_cost_center" {
  name                 = "deny-rg-without-costcenter"
  display_name         = "Require CostCenter Tag on Resource Groups"
  management_group_id  = azurerm_management_group.landing_zones.id
  policy_definition_id = data.azurerm_policy_definition.require_tag_rg.id
  enforce              = true

  parameters = jsonencode({
    tagName = {
      value = "CostCenter"
    }
  })
}
