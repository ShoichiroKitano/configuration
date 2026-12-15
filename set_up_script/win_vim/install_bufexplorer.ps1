. (Join-Path $PSScriptRoot 'common.ps1')

$repoDir = Join-Path $VimSource 'bufexplorer'
Remove-Item $repoDir -Recurse -Force -ErrorAction SilentlyContinue
Invoke-Git clone --depth=1 -b v7.4.27 https://github.com/jlanzarotta/bufexplorer.git $repoDir

# Copy instead of symlink (symlinks need admin rights or Developer Mode on Windows)
Copy-Item (Join-Path $repoDir 'plugin\bufexplorer.vim') (Join-Path $VimFiles 'plugin\bufexplorer.vim') -Force
