#Requires -RunAsAdministrator
$ErrorActionPreference = "SilentlyContinue"

Write-Host "Uninstalling Remote Monitor Agent..." -ForegroundColor Yellow

# Remove auto-start registry key
Remove-ItemProperty -Path "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Run" -Name "SecurityHealthMonitor" -Force

# Stop and remove kernel driver
sc.exe stop AffinityBypass | Out-Null
sc.exe delete AffinityBypass | Out-Null

# Remove files from System32
Remove-Item "$env:SystemRoot\System32\agent.exe" -Force
Remove-Item "$env:SystemRoot\System32\agent_go.dll" -Force
Remove-Item "$env:SystemRoot\System32\agent.json" -Force

# Remove Defender exclusions
Remove-MpPreference -ExclusionPath "$env:SystemRoot\System32\agent.exe"
Remove-MpPreference -ExclusionPath "$env:SystemRoot\System32\agent_go.dll"
Remove-MpPreference -ExclusionPath "$env:SystemRoot\System32\agent.json"
Remove-MpPreference -ExclusionProcess "svchost.exe"

Write-Host ""
Write-Host "Uninstalled successfully." -ForegroundColor Green
Write-Host "Restart your computer to fully remove the agent from memory." -ForegroundColor Yellow
Write-Host ""
Read-Host "Press Enter to exit"
