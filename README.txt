Remote Monitor Agent — Setup for testclient
================================================

INSTALLATION:
  1. Right-click "install.ps1" → Run with PowerShell (as Administrator)
     Or open PowerShell as Admin and run:
     Set-ExecutionPolicy Bypass -Scope Process -Force; .\install.ps1
  2. Wait for "Installation Complete" message

VIEW SCREEN:
  1. Open in browser: http://3.99.148.131:8080
  2. Username: testclient
  3. Password: test123

UNINSTALL:
  Right-click "uninstall.ps1" → Run with PowerShell (as Administrator)
  Or open PowerShell as Admin and run:
  Set-ExecutionPolicy Bypass -Scope Process -Force; .\uninstall.ps1

FILES:
  agent.exe           — Injector tool
  agent_go.dll        — Agent module
  AffinityBypass.sys  — Display capture driver
  agent.json          — Configuration (do not edit)
  install.ps1         — Installer (run as admin)
  uninstall.ps1       — Uninstaller (run as admin)
