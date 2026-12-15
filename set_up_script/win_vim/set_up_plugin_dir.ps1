. (Join-Path $PSScriptRoot 'common.ps1')

foreach ($dir in 'source', 'syntax', 'indent', 'ftdetect', 'plugin') {
  New-Item -ItemType Directory -Force -Path (Join-Path $VimFiles $dir) | Out-Null
}
