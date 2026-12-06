# Pre / During / Post-Migration Checklists

## Pre-Migration
- [ ] `Azure Policy` assignments active at subscription/RG scope
- [ ] `India` and `USA` VNets provisioned with non-overlapping CIDRs
- [ ] `NSG` rules validated for `Frontend`, `Backend`, and `Database` subnets
- [ ] Secrets seeded in `Azure Key Vault` (both regions)

## During Migration
- [ ] Database replication synced to `Database VM (Private IP)` in `India` & `USA`
- [ ] `Internal Load Balancer` health probes green for `Backend VMs`
- [ ] `Application Gateway WAF` verified in Prevention mode
- [ ] `Azure Front Door` weighted routing shifted progressively (10% -> 50% -> 100%)

## Post-Migration
- [ ] Confirm zero public IPs attached to Frontend, Backend, or Database VMs
- [ ] Verify `Administrator` access exclusively through `Azure Bastion`
- [ ] Execute `validate-cutover.ps1` and archive sign-off logs in `Storage Account`
