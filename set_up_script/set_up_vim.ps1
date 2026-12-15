# Vim setup for Windows.
# Run: powershell -ExecutionPolicy Bypass -File set_up_script\set_up_vim.ps1
$ErrorActionPreference = 'Stop'

$dir = Join-Path $PSScriptRoot 'win_vim'
& (Join-Path $dir 'set_up_vimrc.ps1')
& (Join-Path $dir 'set_up_plugin_dir.ps1')
& (Join-Path $dir 'install_bufexplorer.ps1')
& (Join-Path $dir 'install_kotlin_vim.ps1')
& (Join-Path $dir 'install_vim_elixir.ps1')
& (Join-Path $dir 'install_vim_vue.ps1')
& (Join-Path $dir 'install_vim_svelte.ps1')
& (Join-Path $dir 'install_typescript_vim.ps1')
