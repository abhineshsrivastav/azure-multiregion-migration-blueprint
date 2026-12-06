# Architecture & Migration Decision Matrix

| Decision Area | Selected Option | Alternatives Considered | Rationale Derived from HLD |
|---|---|---|---|
| **Global Routing** | Azure Front Door | Azure Traffic Manager | L7 HTTP/S routing, TLS offload, instant health-probe failover between `India` and `USA` |
| **Regional Ingress** | Application Gateway (`WAF_v2`) | NGINX Ingress VM | Native OWASP 3.2 WAF protection directly in front of `Frontend Subnet` |
| **Tier Isolation** | Subnets + NSGs + Internal LB | Flat VNet | Strict micro-segmentation across `Frontend`, `Backend`, `Database`, and `Bastion` subnets |
| **Admin Access** | Azure Bastion | Jumpbox VM with Public IP | Zero public IPs on workload VMs; encrypted browser RDP/SSH via `Bastion Subnet` |
| **Hybrid Connectivity** | VPN Gateway (`India` Primary) | ExpressRoute | Encrypted site-to-site connectivity into the Primary `India` VNet |
