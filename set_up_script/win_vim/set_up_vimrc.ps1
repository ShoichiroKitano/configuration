# Create ~/_vimrc as a symbolic link to win_vimrc in this repository.
# Requires Developer Mode (or an elevated shell) to create symlinks.
. (Join-Path $PSScriptRoot 'common.ps1')

$winVimrc = (Resolve-Path (Join-Path $PSScriptRoot '..\..\win_vimrc')).Path
$vimrc = Join-Path $VimUserHome '_vimrc'

Remove-Item $vimrc -Force -ErrorAction SilentlyContinue
# Windows PowerShell 5.1's New-Item -ItemType SymbolicLink requires admin rights even
# with Developer Mode, while mklink honors Developer Mode, so use mklink.
cmd /c mklink "$vimrc" "$winVimrc" | Out-Null
if ($LASTEXITCODE -ne 0) {
  throw "failed to create symlink $vimrc. Enable Developer Mode or run as administrator."
}
Write-Host "created $vimrc -> $winVimrc"
