# Installs AlterGui into the Roblox Studio Plugins folder.
# Usage: powershell -ExecutionPolicy Bypass -File .\install.ps1
#    or: .\install.bat

param(
    [string]$Target = ""
)

$ErrorActionPreference = "Stop"
$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$PluginName = "AlterGui"

if (-not $Target) {
    $Target = Join-Path $env:LOCALAPPDATA "Roblox\Plugins\$PluginName"
}

$SrcPlugin = Join-Path $ScriptDir "src\init.plugin.lua"
$SrcModules = Join-Path $ScriptDir "src\Modules"
$DestModules = Join-Path $Target "Modules"

if (-not (Test-Path $SrcPlugin)) {
    Write-Error "Missing $SrcPlugin — run this from the altergui repo root."
}

New-Item -ItemType Directory -Force -Path $Target, $DestModules | Out-Null

Copy-Item -Force $SrcPlugin (Join-Path $Target "init.plugin.lua")
Copy-Item -Force (Join-Path $SrcModules "*.lua") $DestModules

$ModuleCount = (Get-ChildItem $DestModules -Filter "*.lua").Count
$AppConfig = Get-Content (Join-Path $ScriptDir "src\Modules\AppConfig.lua") -Raw
$Version = "unknown"
foreach ($line in ($AppConfig -split "`r?`n")) {
    if ($line -match "AppConfig\.VERSION\s*=") {
        $parts = $line.Split('"')
        if ($parts.Length -ge 2) {
            $Version = $parts[1].Trim()
        }
        break
    }
}

Write-Host ""
Write-Host "Installed AlterGui v$Version ($ModuleCount modules)"
Write-Host "  -> $Target"
Write-Host ""
Write-Host "Next:"
Write-Host "  1. Restart Roblox Studio"
Write-Host "  2. Open a place in Edit mode"
Write-Host "  3. Game Settings -> Security -> Allow HTTP Requests"
Write-Host "  4. Plugins toolbar -> AlterGui"
Write-Host ""
