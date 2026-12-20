$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$config = Join-Path $HOME '.config\opencode'
New-Item -ItemType Directory -Path $config -Force | Out-Null

$links = [ordered]@{
    'AGENTS.md'      = Join-Path $root 'AGENTS.md'
    'opencode.jsonc' = Join-Path $root 'opencode.jsonc'
    'agents'         = Join-Path $root 'agents'
    'instructions'   = Join-Path $root 'instructions'
    'skills'         = Join-Path (Split-Path -Parent $root) 'skills'
    'platform'       = Join-Path $root 'windows'
}

$pending = foreach ($name in $links.Keys) {
    $source = Get-Item -LiteralPath $links[$name]
    $path = Join-Path $config $name
    $existing = Get-Item -LiteralPath $path -Force -ErrorAction SilentlyContinue
    if ($existing) {
        if ($existing.LinkType -in 'Junction', 'SymbolicLink' -and
            $existing.Target -contains $source.FullName) {
            continue
        }
        throw "Move the conflicting entry aside and rerun: $path"
    }
    $kind = if ($source.PSIsContainer) { 'Junction' } else { 'SymbolicLink' }
    @{ ItemType = $kind; Path = $path; Target = $source.FullName }
}
foreach ($link in $pending) {
    New-Item @link | Out-Null
}
Write-Output "OpenCode configured for Windows in $config"
