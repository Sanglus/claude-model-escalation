# Installs the model-escalation skill and its four agents into the user's Claude Code folder.
$ErrorActionPreference = 'Stop'
$claude = Join-Path $env:USERPROFILE '.claude'
New-Item -ItemType Directory -Force (Join-Path $claude 'skills'), (Join-Path $claude 'agents') | Out-Null
Copy-Item -Recurse -Force (Join-Path $PSScriptRoot 'skills\model-escalation') (Join-Path $claude 'skills')
Copy-Item -Force (Join-Path $PSScriptRoot 'agents\*.md') (Join-Path $claude 'agents')
Write-Host "Installed to $claude. Restart Claude Code to load the agents."
