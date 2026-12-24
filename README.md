# azure-enterprise-landing-zone

Enterprise **Microsoft Azure Landing Zone** blueprint built with **Terraform**, aligned with the **Microsoft Cloud Adoption Framework (CAF)**—featuring Management Group hierarchy, Hub-and-Spoke networking with Azure Firewall, Private DNS Zones, Azure Policy guardrails, and FinOps-tuned observability.

## Architecture Blueprint

```mermaid
flowchart TB
    Root["Tenant Root / Enterprise MG"]
    Root --> Plat["Platform MG<br/>(Identity · Management · Connectivity)"]
    Root --> LZ["Landing Zones MG<br/>(Corp · Online · Dev/UAT/Prod)"]
    Root --> SB["Sandbox & Decommissioned MG"]

    Plat --> Hub["Hub VNet (10.0.0.0/16)<br/>Azure Firewall · Gateway · Bastion · Private DNS"]
    Plat --> Mon["Log Analytics Workspace<br/>AMA + DCR Cost Filter · Action Groups"]
    LZ --> Pol["Azure Policy Guardrails<br/>Allowed Regions · CostCenter Tag"]
```

## What's Included

| File | Responsibility |
| :--- | :--- |
| `management-groups.tf` | Full CAF Management Group hierarchy (`Platform`, `Identity`, `Management`, `Connectivity`, `Landing Zones`, `Corp`, `Online`, `Sandbox`, `Decommissioned`). |
| `hub-network.tf` | Central Hub VNet, `GatewaySubnet`, `AzureFirewallSubnet`, `AppGatewaySubnet`, `AzureBastionSubnet`, zone-redundant Azure Firewall + Policy, and Private DNS Zones linked to Hub. |
| `monitoring.tf` | Central Log Analytics Workspace with `daily_quota_gb` FinOps cap, AMA **Data Collection Rule (DCR)** filtering syslog severity at source, and Action Group alerting. |
| `policies.tf` | Management Group-scoped Azure Policy assignments enforcing approved regions and mandatory `CostCenter` tags on Resource Groups. |
| `docs/caf-architecture.md` | CAF lifecycle phases, Defense-in-Depth checklist, and RTO/RPO tier definitions. |

## Quick Validation

```bash
terraform fmt -check -recursive
terraform init -backend=false
terraform validate
```

> **Note:** Replace example naming prefixes, regions, CIDR blocks, and alert email receivers with your enterprise IPAM and governance standards before applying to a live tenant.
