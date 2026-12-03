[CmdletBinding()]
param(
    [string]$PackageZipPath = (Join-Path $env:USERPROFILE 'Downloads\VERITY_ALISA_AI_B2B_SAAS_STARTUP.zip'),
    [string]$ProjectRoot = 'D:\Windows-Lib\1C\Verity_alisa'
)
$ErrorActionPreference = 'Stop'

if (-not (Test-Path -LiteralPath $PackageZipPath -PathType Leaf)) {
    throw "Package ZIP not found: $PackageZipPath. Place VERITY_ALISA_AI_B2B_SAAS_STARTUP.zip in Downloads first."
}

$timestamp = Get-Date -Format 'yyyyMMdd_HHmmss_fff'
$parent = Split-Path -Parent $ProjectRoot
New-Item -ItemType Directory -Path $parent -Force | Out-Null
New-Item -ItemType Directory -Path $ProjectRoot -Force | Out-Null

$tempRoot = Join-Path $env:TEMP "verity_starter_$timestamp"
$extractRoot = Join-Path $tempRoot 'extract'
New-Item -ItemType Directory -Path $extractRoot -Force | Out-Null
try {
    Expand-Archive -LiteralPath $PackageZipPath -DestinationPath $extractRoot -Force
    $payload = Get-ChildItem -LiteralPath $extractRoot -Directory | Where-Object { Test-Path (Join-Path $_.FullName 'AGENTS.md') } | Select-Object -First 1
    if ($payload) { $sourceRoot = $payload.FullName } else { $sourceRoot = $extractRoot }
    if (-not (Test-Path (Join-Path $sourceRoot 'AGENTS.md'))) {
        throw 'The ZIP does not contain AGENTS.md at its root. Refusing to install an unknown package.'
    }

    $backupRoot = Join-Path $ProjectRoot "old\starter_backup_$timestamp"
    $script:copied = 0
    $script:backedUp = 0
    $skipTop = @('active', 'old', '.git')
    Get-ChildItem -LiteralPath $sourceRoot -Force -Recurse -File | ForEach-Object {
        $relative = $_.FullName.Substring($sourceRoot.Length).TrimStart([char[]]@([char]92, [char]47))
        $top = ($relative -split '[\\/]')[0]
        if ($skipTop -contains $top) { return }
        $destination = Join-Path $ProjectRoot $relative
        $destinationParent = Split-Path -Parent $destination
        New-Item -ItemType Directory -Path $destinationParent -Force | Out-Null
        if (Test-Path -LiteralPath $destination -PathType Leaf) {
            $backupPath = Join-Path $backupRoot $relative
            New-Item -ItemType Directory -Path (Split-Path -Parent $backupPath) -Force | Out-Null
            Copy-Item -LiteralPath $destination -Destination $backupPath -Force
            $script:backedUp++
        }
        Copy-Item -LiteralPath $_.FullName -Destination $destination -Force
        $script:copied++
    }

    foreach ($dir in @('active','old','prompts\queue','prompts\assets','docs','src\1c','assets\generated','assets\reference','tools','reports')) {
        New-Item -ItemType Directory -Path (Join-Path $ProjectRoot $dir) -Force | Out-Null
    }
    $activeReadme = Join-Path $ProjectRoot 'prompts\active\README.md'
    if (-not (Test-Path -LiteralPath $activeReadme)) {
        Set-Content -LiteralPath $activeReadme -Encoding UTF8 -Value @(
            '# Active Prompt',
            '',
            'Keep exactly one VERITY_PROMPT_*.md file here.'
        )
    }
    $oldReadme = Join-Path $ProjectRoot 'old\README.md'
    if (-not (Test-Path -LiteralPath $oldReadme)) {
        Set-Content -LiteralPath $oldReadme -Encoding UTF8 -Value @(
            '# Archived Prompts',
            '',
            'Previous active prompts and replaced starter files are stored in timestamped folders.'
        )
    }
    $queueCount = (Get-ChildItem -LiteralPath (Join-Path $ProjectRoot 'prompts\queue') -Filter 'VERITY_PROMPT_*.md' -File -ErrorAction SilentlyContinue | Measure-Object).Count
    Write-Host ''
    Write-Host 'VERITY starter files installed.' -ForegroundColor Green
    Write-Host "Project: $ProjectRoot"
    Write-Host "Files copied: $script:copied"
    Write-Host "Existing files backed up: $script:backedUp"
    Write-Host "Queued prompts: $queueCount"
    Write-Host 'Existing prompts/active, prompts/old, and old/ folders were preserved.'
    Write-Host 'No 1C installer, license file, DLL, build, test, service or API was executed.'
}
finally {
    if (Test-Path -LiteralPath $tempRoot) { Remove-Item -LiteralPath $tempRoot -Recurse -Force }
}

