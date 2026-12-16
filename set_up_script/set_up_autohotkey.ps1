# AutoHotkey (v2) key binding setup for Windows.
# - Documents\AutoHotkey\emacs.ahk: symbolic link to win_emacs.ahk in this repository
# - Startup\emacs-keybind.lnk: starts the script when you sign in
# - Start Menu\Programs\emacs-keybind.lnk: lets you find it in Start search and pin it
#   to the taskbar (Windows 11 does not list Startup folder items there)
# Then (re)starts the script so the keys work right away.
# Requires Developer Mode (or an elevated shell) to create symlinks.
# Run: powershell -ExecutionPolicy Bypass -File set_up_script\set_up_autohotkey.ps1
$ErrorActionPreference = 'Stop'

$repoScript = (Resolve-Path (Join-Path $PSScriptRoot '..\win_emacs.ahk')).Path

# AutoHotkey v2: per-user install first, then all-users install.
$ahkExe = @(
  (Join-Path $env:LOCALAPPDATA 'Programs\AutoHotkey\v2\AutoHotkey64.exe'),
  (Join-Path $env:ProgramFiles 'AutoHotkey\v2\AutoHotkey64.exe')
) | Where-Object { Test-Path $_ } | Select-Object -First 1
if (-not $ahkExe) {
  throw 'AutoHotkey v2 is not installed. Install it first: winget install AutoHotkey.AutoHotkey'
}

# Symlink at the default location
$ahkDir = Join-Path ([Environment]::GetFolderPath('MyDocuments')) 'AutoHotkey'
$linkPath = Join-Path $ahkDir 'emacs.ahk'
New-Item -ItemType Directory -Force -Path $ahkDir | Out-Null
Remove-Item $linkPath -Force -ErrorAction SilentlyContinue
# Windows PowerShell 5.1's New-Item -ItemType SymbolicLink requires admin rights even
# with Developer Mode, while mklink honors Developer Mode, so use mklink.
cmd /c mklink "$linkPath" "$repoScript" | Out-Null
if ($LASTEXITCODE -ne 0) {
  throw "failed to create symlink $linkPath. Enable Developer Mode or run as administrator."
}
Write-Host "created $linkPath -> $repoScript"

# Shortcuts: Startup (auto start) and Start Menu (search / taskbar pin)
$shell = New-Object -ComObject WScript.Shell
foreach ($folder in 'Startup', 'Programs') {
  $shortcutPath = Join-Path ([Environment]::GetFolderPath($folder)) 'emacs-keybind.lnk'
  $shortcut = $shell.CreateShortcut($shortcutPath)
  $shortcut.TargetPath = $ahkExe
  $shortcut.Arguments = "`"$linkPath`""
  $shortcut.WorkingDirectory = $ahkDir
  $shortcut.Save()
  Write-Host "created $shortcutPath -> $ahkExe `"$linkPath`""
}

# Start now (#SingleInstance Force replaces a running instance).
# Let WMI create the process so AutoHotkey is not a child of this shell and keeps
# running after the shell (or the app that ran it, which may kill its process tree) exits.
$result = Invoke-CimMethod -ClassName Win32_Process -MethodName Create -Arguments @{
  CommandLine      = "`"$ahkExe`" `"$linkPath`""
  CurrentDirectory = $ahkDir
}
if ($result.ReturnValue -ne 0) { throw "failed to start AutoHotkey (Win32_Process.Create returned $($result.ReturnValue))" }
Write-Host "started $linkPath"
