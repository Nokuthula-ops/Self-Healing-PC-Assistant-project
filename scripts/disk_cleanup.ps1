# Clean temporary files
$timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
Add-Content -Path "..\logs\fix_log.txt" -Value "$timestamp - Disk cleanup started"

Write-Output "Cleaning temporary files..."
Remove-Item "$env:TEMP\*" -Recurse -Force -ErrorAction SilentlyContinue

$timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
Add-Content -Path "..\logs\fix_log.txt" -Value "$timestamp - Disk cleanup completed"
Write-Output "Disk cleanup completed."
