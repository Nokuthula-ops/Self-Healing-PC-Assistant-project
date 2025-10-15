# Launch all self-healing tasks
Write-Output "Starting Self-Healing PC Assistant..."

# Navigate to scripts folder if needed
$scriptPath = Split-Path -Parent $MyInvocation.MyCommand.Definition
Set-Location $scriptPath

# Run each script
.\disk_cleanup.ps1
.\process_killer.ps1
.\network_fix.ps1
.\update_packages.ps1

Write-Output "Self-Healing PC Assistant completed!"
