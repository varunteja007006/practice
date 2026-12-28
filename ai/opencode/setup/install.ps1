$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$config = Join-Path $HOME '.config\opencode'
New-Item -ItemType Directory -Path $config -Force | Out-Null

function Remove-Tree([string]$Path) {
    # Removes a junction/symlink reparse point without touching its target;
    # otherwise removes the tree explicitly, never recursing through reparse points.
    if (-not (Test-Path -LiteralPath $Path)) { return }
    if (Get-Item -LiteralPath $Path -Force | Where-Object LinkType) {
        cmd /c rmdir "$Path" 2>$null
        if (Test-Path -LiteralPath $Path) {
            [System.IO.Directory]::Delete($Path, $false)
        }
        return
    }
    foreach ($child in Get-ChildItem -LiteralPath $Path -Force) {
        if ($child.LinkType) {
            cmd /c rmdir "$($child.FullName)" 2>$null
        } elseif ($child.PSIsContainer) {
            Remove-Tree $child.FullName
        } else {
            Remove-Item -LiteralPath $child.FullName -Force
        }
    }
    [System.IO.Directory]::Delete($Path, $false)
}

$links = [ordered]@{
    'AGENTS.md'      = Join-Path $root 'AGENTS.md'
    'opencode.jsonc' = Join-Path $root 'opencode.jsonc'
    'agents'         = Join-Path $root 'agents'
    'instructions'   = Join-Path $root 'instructions'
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

# Skills: relative symlinks inside the repos (t3-fleet, sms-cleanup ->
# ai-config-private) do not resolve through a junction on Windows. Instead of
# one junction to Practice/ai/skills, build a real skills directory holding one
# junction per skill, each pointing at the final physical directory.
$skillsConfig = Join-Path $config 'skills'
$skillsSource = Join-Path (Split-Path -Parent $root) 'skills'
$privateSkills = Join-Path (Split-Path -Parent (Split-Path -Parent (Split-Path -Parent $root))) 'ai-config-private\skills'
Remove-Tree $skillsConfig
New-Item -ItemType Directory -Path $skillsConfig -Force | Out-Null

# Public skills: real directories in Practice/ai/skills.
foreach ($dir in Get-ChildItem -LiteralPath $skillsSource -Directory -Force) {
    if ($dir.LinkType) { continue }  # repo-internal symlink -> handled via private repo below
    New-Item -ItemType Junction -Path (Join-Path $skillsConfig $dir.Name) -Target $dir.FullName -Force | Out-Null
}
# Private skills: real directories in ai-config-private/skills (sibling repo).
if (Test-Path -LiteralPath $privateSkills) {
    foreach ($dir in Get-ChildItem -LiteralPath $privateSkills -Directory -Force) {
        New-Item -ItemType Junction -Path (Join-Path $skillsConfig $dir.Name) -Target $dir.FullName -Force | Out-Null
    }
} else {
    Write-Warning "ai-config-private not found next to Practice; private skills (t3-fleet, sms-cleanup) skipped."
}

Write-Output "OpenCode configured for Windows in $config"