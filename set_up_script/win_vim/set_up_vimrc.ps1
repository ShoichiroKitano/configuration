# Create ~/_vimrc that sources win_vimrc in this repository.
# (A symlink needs admin rights or Developer Mode on Windows, so source it instead.)
. (Join-Path $PSScriptRoot 'common.ps1')

$winVimrc = (Resolve-Path (Join-Path $PSScriptRoot '..\..\win_vimrc')).Path -replace '\\', '/'
$vimrc = Join-Path $VimUserHome '_vimrc'

Remove-Item $vimrc -Force -ErrorAction SilentlyContinue
Set-Content -Path $vimrc -Value "source $winVimrc" -Encoding Ascii
Write-Host "created $vimrc -> $winVimrc"
