# Shared settings for the Windows vim setup scripts (dot-source this file).
$ErrorActionPreference = 'Stop'

# Vim on Windows uses $HOME if set, otherwise $USERPROFILE.
$VimUserHome = if ($env:HOME) { $env:HOME } else { $env:USERPROFILE }
# Windows Vim reads ~/vimfiles instead of ~/.vim
$VimFiles = Join-Path $VimUserHome 'vimfiles'
$VimSource = Join-Path $VimFiles 'source'

function Invoke-Git {
  & git @args
  if ($LASTEXITCODE -ne 0) { throw "git $args failed (exit $LASTEXITCODE)" }
}
