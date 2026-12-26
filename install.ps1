<#
.SYNOPSIS
Install, update, or uninstall Atom for Antigravity or VS Code on Windows.

.EXAMPLE
  .\install.ps1
  .\install.ps1 -NoDesktopShortcut
  .\install.ps1 -Uninstall
#>
param(
  [switch]$Uninstall,
  [switch]$NoDesktopShortcut
)

$ErrorActionPreference = "Stop"

$PluginDir = Join-Path $env:USERPROFILE ".gemini\config\plugins\atom"
$StartMenuDir = Join-Path $env:APPDATA "Microsoft\Windows\Start Menu\Programs"
$DesktopDir = [Environment]::GetFolderPath("Desktop")

function Say([string]$Msg, [string]$Color = "") {
  if ($Color) {
    Write-Host "[atom] $Msg" -ForegroundColor $Color
  } else {
    Write-Host "[atom] $Msg"
  }
}

if ($Uninstall) {
  if (Test-Path $PluginDir) {
    Remove-Item -Recurse -Force $PluginDir
    Say "removed $PluginDir"
  }
  foreach ($name in @("Antigravity (Atom).lnk", "Visual Studio Code (Atom).lnk")) {
    foreach ($dir in @($StartMenuDir, $DesktopDir)) {
      $lnk = Join-Path $dir $name
      if (Test-Path $lnk) {
        Remove-Item -Force $lnk
        Say "removed $lnk"
      }
    }
  }
  Say "done. Restart Antigravity / VS Code to finish. State in $env:USERPROFILE\.antigravity-atom can be deleted."
  exit 0
}

# Locate checkout, or clone/update one when piped via `irm ... | iex`.
$ScriptPath = $MyInvocation.MyCommand.Path
$Root = if ($PSScriptRoot) { $PSScriptRoot } elseif ($ScriptPath) { Split-Path -Parent $ScriptPath } else { "" }
if (-not $Root -or -not (Test-Path (Join-Path $Root "plugin.json"))) {
  $Repo = if ($env:ATOM_REPO) { $env:ATOM_REPO } else { "https://github.com/AryaWgna/atom-vscode.git" }
  $Root = if ($env:ATOM_DIR) { $env:ATOM_DIR } else { Join-Path $env:LOCALAPPDATA "antigravity-atom" }
  if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    throw "git is required for remote install (or download a release zip and run .\install.ps1)."
  }
  if (Test-Path (Join-Path $Root ".git")) {
    & git -C $Root pull --ff-only --quiet
  } else {
    & git clone --depth 1 $Repo $Root
  }
}
Say "code: $Root"

# Detect Python 3 command for hooks & launcher
$HookPy = $null
$PyExe = $null
$PywExe = $null

$cmdPy = Get-Command py -ErrorAction SilentlyContinue
if ($cmdPy) {
  $HookPy = "py -3"
  # Null when `py` exists but no Python 3 is installed; checked below.
  $pyOut = & py -3 -c "import sys; print(sys.executable)" 2>$null
  if ($pyOut) { $PyExe = "$pyOut".Trim() }
}
if (-not $PyExe) {
  $cmdPython = Get-Command python -ErrorAction SilentlyContinue
  if ($cmdPython) {
    # Test execution: WindowsApps\python.exe may be the Store stub (empty/non-zero) or real Store Python.
    $pyOut = & $cmdPython.Source -c "import sys; print(sys.executable)" 2>$null
    if ($LASTEXITCODE -eq 0 -and $pyOut) {
      $HookPy = "python"
      $PyExe = "$pyOut".Trim()
    }
  }
}

if (-not $PyExe) {
  throw "Python 3 is required on PATH (or via the 'py' launcher)."
}
$candidatePyw = Join-Path (Split-Path -Parent $PyExe) "pythonw.exe"
if (Test-Path $candidatePyw) { $PywExe = $candidatePyw } else { $PywExe = $PyExe }

# 1. Copy plugin files into ~/.gemini/config/plugins/atom (avoids Windows symlink privilege issues)
New-Item -ItemType Directory -Force -Path $PluginDir | Out-Null
Copy-Item -Force (Join-Path $Root "plugin.json") $PluginDir
Copy-Item -Force (Join-Path $Root "atom_hook.py") $PluginDir
# The Antigravity CLI status line and its setup script run from the plugin dir too.
Copy-Item -Force (Join-Path $Root "atom_status.py") $PluginDir
Copy-Item -Force (Join-Path $Root "atom_cli_setup.py") $PluginDir
$LogoSrc = Join-Path $Root "assets\logo.png"
if (Test-Path $LogoSrc) {
  $PluginAssetsDir = Join-Path $PluginDir "assets"
  New-Item -ItemType Directory -Force -Path $PluginAssetsDir | Out-Null
  Copy-Item -Force $LogoSrc (Join-Path $PluginAssetsDir "logo.png")
}

$hooksRaw = Get-Content -Raw (Join-Path $Root "hooks.json")
$hooksPatched = $hooksRaw -replace "python3 -S -I \./atom_hook\.py", "$HookPy -S -I ./atom_hook.py"
# Windows PowerShell 5.1's -Encoding UTF8 writes a BOM, which JSON parsers may reject.
[IO.File]::WriteAllText((Join-Path $PluginDir "hooks.json"), $hooksPatched, (New-Object System.Text.UTF8Encoding $false))
Say "plugin: $PluginDir (hook command: $HookPy -S -I ./atom_hook.py)"

# 2. Detect Antigravity Desktop or VS Code and create launcher shortcut(s)
$Launcher = Join-Path $Root "atom_launch.py"
$WshShell = New-Object -ComObject WScript.Shell

$AntigravityCandidates = @(
  (Join-Path $env:LOCALAPPDATA "Programs\Antigravity\Antigravity.exe"),
  (Join-Path $env:LOCALAPPDATA "Antigravity\Antigravity.exe"),
  (Join-Path $env:ProgramFiles "Antigravity\Antigravity.exe")
)
$VsCodeCandidates = @(
  (Join-Path $env:LOCALAPPDATA "Programs\Microsoft VS Code\Code.exe"),
  (Join-Path $env:ProgramFiles "Microsoft VS Code\Code.exe")
)

$FoundAntigravity = $null
foreach ($candidate in $AntigravityCandidates) {
  if (Test-Path $candidate) { $FoundAntigravity = $candidate; break }
}
$FoundVsCode = $null
if (-not $FoundAntigravity) {
  foreach ($candidate in $VsCodeCandidates) {
    if (Test-Path $candidate) { $FoundVsCode = $candidate; break }
  }
}

if ($FoundAntigravity) {
  $AppLabel = "Antigravity (Atom)"
  $AppDesc = "Antigravity - Agentic Desktop Application (with Atom)"
  $AppProc = "Antigravity"
  $IconPath = "$FoundAntigravity,0"
} elseif ($FoundVsCode) {
  $AppLabel = "Visual Studio Code (Atom)"
  $AppDesc = "Visual Studio Code (with Atom mascot)"
  $AppProc = "Code"
  $IconPath = "$FoundVsCode,0"
} else {
  $AppLabel = "Antigravity (Atom)"
  $AppDesc = "Antigravity - Agentic Desktop Application (with Atom)"
  $AppProc = "Antigravity"
  $IconPath = $null
}

$StartMenuShortcut = Join-Path $StartMenuDir "$AppLabel.lnk"
$DesktopShortcut = Join-Path $DesktopDir "$AppLabel.lnk"
$SkipDesktop = $NoDesktopShortcut -or ($env:ATOM_NO_DESKTOP_SHORTCUT -in @("1", "true", "yes"))
$Shortcuts = @($StartMenuShortcut)
if (-not $SkipDesktop) {
  $Shortcuts += $DesktopShortcut
}

foreach ($lnkPath in $Shortcuts) {
  $lnkDir = Split-Path -Parent $lnkPath
  if (-not (Test-Path $lnkDir)) { New-Item -ItemType Directory -Force -Path $lnkDir | Out-Null }
  $sc = $WshShell.CreateShortcut($lnkPath)
  $sc.TargetPath = $PywExe
  $sc.Arguments = "`"$Launcher`""
  $sc.WorkingDirectory = $Root
  $sc.Description = $AppDesc
  if ($IconPath) { $sc.IconLocation = $IconPath }
  $sc.Save()
  Say "shortcut: $lnkPath"
}

if (Get-Process $AppProc -ErrorAction SilentlyContinue) {
  Say "note: $AppProc is running. Fully quit all windows before starting '$AppLabel'." Yellow
}
$Where = if ($SkipDesktop) { "your Start Menu" } else { "your Start Menu or Desktop" }
Say "done. Start '$AppLabel' from $Where." Green
