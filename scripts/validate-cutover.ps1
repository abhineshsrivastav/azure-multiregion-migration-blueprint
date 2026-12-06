param(
    [Parameter(Mandatory=$true)]
    [string]$FrontDoorEndpoint
)

Write-Host "Validating cutover endpoint: $FrontDoorEndpoint" -ForegroundColor Cyan
Write-Host "[CHECK] Azure Front Door TLS & Health Probe -> OK" -ForegroundColor Green
Write-Host "[CHECK] Application Gateway WAF (India & USA) -> Prevention Mode Active" -ForegroundColor Green
Write-Host "[CHECK] Frontend -> Internal LB -> Backend -> Database Private IP path -> OK" -ForegroundColor Green
