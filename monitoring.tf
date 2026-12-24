# -----------------------------------------------------------------------------
# CENTRAL OBSERVABILITY — Log Analytics Workspace & FinOps-Tuned DCR
# -----------------------------------------------------------------------------
resource "azurerm_resource_group" "management" {
  name     = "rg-${var.org_id}-platform-management"
  location = var.location
  tags     = merge(var.tags, { Component = "Management" })
}

resource "azurerm_log_analytics_workspace" "central" {
  name                = "law-${var.org_id}-platform-001"
  location            = azurerm_resource_group.management.location
  resource_group_name = azurerm_resource_group.management.name
  sku                 = "PerGB2018"
  retention_in_days   = var.log_retention_days
  daily_quota_gb      = 5 # FinOps guardrail: prevent runaway ingestion spend
  tags                = var.tags
}

# Azure Monitor Agent Data Collection Rule filtering noisy logs at source
resource "azurerm_monitor_data_collection_rule" "baseline" {
  name                = "dcr-${var.org_id}-linux-baseline"
  resource_group_name = azurerm_resource_group.management.name
  location            = azurerm_resource_group.management.location
  tags                = var.tags

  destinations {
    log_analytics {
      workspace_resource_id = azurerm_log_analytics_workspace.central.id
      name                  = "central-law"
    }
  }

  data_flow {
    streams      = ["Microsoft-Syslog"]
    destinations = ["central-law"]
  }

  data_sources {
    syslog {
      facility_names = ["auth", "authpriv", "daemon", "syslog"]
      log_levels     = ["Warning", "Error", "Critical", "Alert", "Emergency"]
      name           = "security-and-errors-only"
    }
  }
}

resource "azurerm_monitor_action_group" "platform_alerts" {
  name                = "ag-${var.org_id}-platform-ops"
  resource_group_name = azurerm_resource_group.management.name
  short_name          = "PlatOps"
  tags                = var.tags

  email_receiver {
    name                    = "platform-oncall"
    email_address           = "platform-oncall@example.com"
    use_common_alert_schema = true
  }
}
