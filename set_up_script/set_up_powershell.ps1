# PowerShell 7 (pwsh) profile setup for Windows.
# Makes the user's pwsh profile a symlink to win_powershell_profile.ps1 in this repository.
# Needs Developer Mode (or admin rights), and must run in pwsh: Windows PowerShell 5.1
# cannot create symlinks without admin rights even in Developer Mode.
# Run: pwsh -ExecutionPolicy Bypass -File set_up_script\set_up_powershell.ps1
#Requires -Version 7
$ErrorActionPreference = 'Stop'

$repoProfile = (Resolve-Path (Join-Path $PSScriptRoot '..\win_powershell_profile.ps1')).Path
$profilePath = $PROFILE.CurrentUserCurrentHost

New-Item -ItemType Directory -Force -Path (Split-Path -Parent $profilePath) | Out-Null
Remove-Item $profilePath -Force -ErrorAction SilentlyContinue
New-Item -ItemType SymbolicLink -Path $profilePath -Target $repoProfile | Out-Null
Write-Host "created $profilePath -> $repoProfile"
