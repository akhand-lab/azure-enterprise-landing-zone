# Microsoft CAF Adoption & Governance Notes

## 6 Iterative CAF Phases
1. **Strategy** — Business justification, measurable ROI, executive sponsorship.
2. **Plan** — Workload inventory, org readiness, naming & IPAM standards.
3. **Ready** — Landing zone deployment (Management Groups, Identity, Hub Network, Logging).
4. **Adopt** — Migration waves (*Discovery → Assessment → Readiness → Cutover → Hypercare*).
5. **Govern** — Azure Policy initiatives (CIS / MCSB / ISO 27001), time-bound exemptions, FinOps guardrails.
6. **Secure & Manage** — Entra ID PIM/JIT, Defender for Cloud, AMA + DCR log filtering, ASR DR testing.

## Defense-in-Depth Layers
- **Identity:** Entra ID, Conditional Access, MFA, PIM with multi-stage approval, Managed Identities.
- **Networking:** Hub-and-Spoke, UDRs forcing `0.0.0.0/0` through Azure Firewall, Private Endpoints & DNS.
- **Governance:** Management Group policy assignments, required `CostCenter` tags, region lock-down.
- **Compute & Data:** CMK encryption, Defender for Servers, patch baselines, `LRS`/`ZRS`/`GRS` redundancy.

## RTO / RPO Baseline Targets (Example)
| Workload Tier | Redundancy | RTO | RPO |
| :--- | :--- | :--- | :--- |
| Tier 1 (Mission Critical) | GRS + Multi-AZ VMSS + ASR | ≤ 15 min | ≤ 15 min |
| Tier 2 (Business Ops) | ZRS + ASR | ≤ 2 hrs | ≤ 1 hr |
| Tier 3 (Non-Prod / Dev) | LRS + Scheduled Start/Stop | Best Effort | 24 hrs |
