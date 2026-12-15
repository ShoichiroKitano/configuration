# Usage: install_vim_syntax.ps1 <repo name> <repo url>
param(
  [Parameter(Mandatory)][string]$RepoName,
  [Parameter(Mandatory)][string]$RepoUrl
)
. (Join-Path $PSScriptRoot 'common.ps1')

$repoDir = Join-Path $VimSource $RepoName
Remove-Item $repoDir -Recurse -Force -ErrorAction SilentlyContinue
Invoke-Git clone $RepoUrl $repoDir

# Copy instead of symlink (symlinks need admin rights or Developer Mode on Windows)
foreach ($dirType in 'syntax', 'indent', 'ftdetect') {
  $src = Join-Path $repoDir $dirType
  if (-not (Test-Path $src)) { continue }
  $dest = Join-Path $VimFiles $dirType
  Get-ChildItem $src | ForEach-Object {
    $target = Join-Path $dest $_.Name
    Remove-Item $target -Recurse -Force -ErrorAction SilentlyContinue
    Copy-Item $_.FullName $target -Recurse -Force
  }
}
