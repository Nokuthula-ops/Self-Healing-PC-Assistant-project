# Update all Chocolatey packages
$timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
Add-Content -Path "..\logs\fix_log.txt" -Value "$timestamp - Package update started"

choco upgrade all -y

$timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
Add-Content -Path "..\logs\fix_log.txt" -Value "$timestamp - Package update completed"
Write-Output "All Chocolatey packages updated."
