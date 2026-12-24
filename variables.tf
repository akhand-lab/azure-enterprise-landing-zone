variable "org_id" {
  description = "Short enterprise identifier prefix for Management Groups and resources."
  type        = string
  default     = "aklab"
}

variable "location" {
  description = "Primary Azure region for Platform Hub & Management resources."
  type        = string
  default     = "centralindia"
}

variable "hub_address_space" {
  description = "Non-overlapping CIDR space allocated for the Connectivity Hub VNet."
  type        = list(string)
  default     = ["10.0.0.0/16"]
}

variable "hub_subnets" {
  description = "Required Hub VNet subnets."
  type        = map(list(string))
  default = {
    GatewaySubnet       = ["10.0.0.0/24"]
    AzureFirewallSubnet = ["10.0.1.0/24"]
    AppGatewaySubnet    = ["10.0.2.0/24"]
    AzureBastionSubnet  = ["10.0.3.0/26"]
  }
}

variable "private_dns_zones" {
  description = "Central Private DNS Zones linked to the Hub VNet for PaaS Private Endpoints."
  type        = set(string)
  default = [
    "privatelink.vaultcore.azure.net",
    "privatelink.blob.core.windows.net",
    "privatelink.database.windows.net",
    "privatelink.azurecr.io",
  ]
}

variable "allowed_locations" {
  description = "Approved Azure regions enforced by Azure Policy."
  type        = list(string)
  default     = ["centralindia", "southindia"]
}

variable "log_retention_days" {
  description = "Central Log Analytics Workspace retention in days."
  type        = number
  default     = 90
}

variable "tags" {
  description = "Enterprise governance tags."
  type        = map(string)
  default = {
    Framework = "Microsoft-CAF"
    ManagedBy = "Terraform"
    Tier      = "Platform"
  }
}
