Import-Module PSReadLine
Set-PSReadlineOption -EditMode Emacs
Set-PSReadLineKeyHandler -Key Ctrl+d -Function DeleteChar

# ---- Prompt: "<dir name> (<git branch>)> " ----
# Reads .git/HEAD directly instead of running git, so the prompt stays fast.
function Get-PromptGitBranch {
  param([string]$Path)
  $dir = $Path
  $gitDir = $null
  while ($dir) {
    $dotGit = Join-Path $dir '.git'
    if (Test-Path -LiteralPath $dotGit -PathType Container) {
      $gitDir = $dotGit; break
    }
    if (Test-Path -LiteralPath $dotGit -PathType Leaf) {
      # worktree / submodule: the ".git" file contains "gitdir: <path>"
      $line = Get-Content -LiteralPath $dotGit -TotalCount 1
      if ($line -match '^gitdir:\s*(.+)$') {
        $gitDir = $Matches[1].Trim()
        if (-not [IO.Path]::IsPathRooted($gitDir)) { $gitDir = Join-Path $dir $gitDir }
      }
      break
    }
    $dir = Split-Path -Parent $dir
  }
  if (-not $gitDir) { return $null }
  $headFile = Join-Path $gitDir 'HEAD'
  if (-not (Test-Path -LiteralPath $headFile)) { return $null }
  $head = (Get-Content -LiteralPath $headFile -TotalCount 1).Trim()
  if ($head -match '^ref:\s*refs/heads/(.+)$') { return $Matches[1] }
  if ($head.Length -ge 7) { return $head.Substring(0, 7) }   # detached HEAD: short hash
  return $null
}

function prompt {
  $savedExit = $global:LASTEXITCODE
  $esc = [char]27
  $loc = $ExecutionContext.SessionState.Path.CurrentLocation
  if ($loc.Provider.Name -eq 'FileSystem') {
    $name = Split-Path -Leaf $loc.ProviderPath
    if (-not $name) { $name = $loc.ProviderPath }
    $branch = Get-PromptGitBranch $loc.ProviderPath
  } else {
    $name = $loc.Path
    $branch = $null
  }
  # Terminal tab / window title: current directory name
  $Host.UI.RawUI.WindowTitle = $name
  $text = "$esc[36m$name$esc[0m"
  if ($branch) { $text += " $esc[33m($branch)$esc[0m" }
  $global:LASTEXITCODE = $savedExit
  "$text> "
}
