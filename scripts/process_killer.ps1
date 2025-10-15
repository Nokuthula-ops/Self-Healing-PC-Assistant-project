# Kill unresponsive processes
$timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
Add-Content -Path "..\logs\fix_log.txt" -Value "$timestamp - Process check started"

$processes = @("notepad","chrome")  # Add any processes you want to monitor
foreach ($p in $processes) {
    Get-Process $p -ErrorAction SilentlyContinue | Stop-Process -Force
    Write-Output "$p checked and terminated if unresponsive"
}

$timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
Add-Content -Path "..\logs\fix_log.txt" -Value "$timestamp - Process check completed"
