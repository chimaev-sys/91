# Experimental A/B launcher; not a confirmed missing-head fix.
# Use -Baseline for all five renderer ports off. Restart between runs.
# Keep the same save, build, profile and other settings for both runs.
[CmdletBinding()]
param(
    [Parameter(Mandatory)][string]$Exe,
    [switch]$Baseline,
    [switch]$Safe,
    [switch]$RayTracing,
    [ValidateSet('quality', 'balanced', 'performance')][string]$Fsr4K,
    [ValidateSet('diag', 'release')][string]$Build = 'diag',
    [hashtable]$More = @{}
)
$ErrorActionPreference = 'Stop'
$overrides = @{}
foreach ($key in $More.Keys) { $overrides[$key] = $More[$key] }
$value = if ($Baseline) { '0' } else { '1' }
$ports = @('VICTORY_PORT_CONSTANTS', 'VICTORY_PORT_DESCRIPTORS', 'VICTORY_PORT_CBV', 'VICTORY_PORT_GUARD', 'VICTORY_PORT_JOURNAL')
foreach ($key in $ports) { $overrides[$key] = $value }
Write-Host "perp renderer experiment: five ports=$value; build=$Build; not a confirmed fix."
Write-Host 'Changing PORT_CBV may require fresh shader translation. Compare visuals before FPS.'
$argsForPlay = @{ Exe = $Exe; Build = $Build; More = $overrides }
if ($Safe) { $argsForPlay.Safe = $true }
if ($RayTracing) { $argsForPlay.RayTracing = $true }
if ($Fsr4K) { $argsForPlay.Fsr4K = $Fsr4K }
& (Join-Path $PSScriptRoot 'play.ps1') @argsForPlay
