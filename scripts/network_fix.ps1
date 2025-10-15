# Auto-fix network if internet is down
$timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
Add-Content -Path "..\logs\fix_log.txt" -Value "$timestamp - Network check started"

$ping = Test-Connection google.com -Count 1 -Quiet
if (-not $ping) {
    Write-Output "Internet down! Restarting network adapter..."
    Restart-NetAdapter -Name "Wi-Fi" -Confirm:$false
    Add-Content -Path "..\logs\fix_log.txt" -Value "$timestamp - Network adapter restarted"
} else {
    Write-Output "Internet connection is OK"
}

$timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
Add-Content -Path "..\logs\fix_log.txt" -Value "$timestamp - Network check completed"
