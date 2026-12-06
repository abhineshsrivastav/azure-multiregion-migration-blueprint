# Enterprise Wave Planning

| Wave | Scope | Target Components | Exit Criteria |
|---|---|---|---|
| **Wave 1** | Foundation & Governance | `Azure Policy`, `Virtual Network`, 4 Subnets, `NSG`, `Azure Firewall`, `VPN Gateway` | Subnet routing & firewall rules verified |
| **Wave 2** | Security & Edge | `Azure Key Vault`, `Storage Account`, `Azure Bastion`, `Application Gateway (WAF)` | Bastion SSH/RDP & WAF Prevention mode active |
| **Wave 3** | 3-Tier Workloads | `Frontend VMs`, `Internal Load Balancer`, `Backend VMs`, `Database VM` (Private IPs) | End-to-end internal tier connectivity verified |
| **Wave 4** | Global Cutover | `Azure Front Door` origin groups (`India` + `USA`) | 100% traffic served via Front Door with failover tested |
