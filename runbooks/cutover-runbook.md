# Cutover & Rollback Runbook (India & USA)

1. **T-60m (Freeze):** Pause non-essential deployments; verify `Azure Key Vault` and `Storage Account` backups.
2. **T-30m (Origin Warm-up):** Enable `India` and `USA` `Application Gateway (WAF)` origins in `Azure Front Door` with 0% weight; confirm `200 OK` health probes.
3. **T-00m (Cutover):** Shift `Azure Front Door` traffic weight to 50% `India` / 50% `USA` (or 100% `India` Primary with `USA` failover).
4. **T+15m (Verification):** Run `scripts/validate-cutover.ps1` and monitor `Azure Firewall` and `WAF` logs.
5. **Rollback Trigger:** If 5xx rate > 1% for 3 consecutive minutes, revert Front Door origin weight to legacy endpoint.
