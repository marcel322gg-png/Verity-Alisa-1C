[CmdletBinding()]
param(
    [ValidatePattern('^\d{3}$')]
    [string]$PromptId = '001',
    [string]$DownloadsPath = (Join-Path $env:USERPROFILE 'Downloads'),
    [string]$ProjectRoot = 'D:\Windows-Lib\1C\Verity_alisa'
)
$ErrorActionPreference = 'Stop'
$activeDir = Join-Path $ProjectRoot 'prompts\active'
$oldDir = Join-Path $ProjectRoot 'prompts\old'

if (-not (Test-Path -LiteralPath $ProjectRoot -PathType Container)) { throw "Project folder does not exist: $ProjectRoot. Run Initialize-VerityProject.ps1 first." }
if (-not (Test-Path -LiteralPath $DownloadsPath -PathType Container)) { throw "Downloads folder not found: $DownloadsPath" }
New-Item -ItemType Directory -Path $activeDir,$oldDir -Force | Out-Null

$pattern = "VERITY_PROMPT_$PromptId*.md"
$source = Get-ChildItem -LiteralPath $DownloadsPath -Filter $pattern -File | Sort-Object LastWriteTimeUtc -Descending | Select-Object -First 1
if (-not $source) {
    $queuedPrompt = Get-ChildItem -LiteralPath (Join-Path $ProjectRoot 'prompts\queue') -Filter $pattern -File -ErrorAction SilentlyContinue | Select-Object -First 1
    if ($queuedPrompt) {
        $downloadCopy = Join-Path $DownloadsPath $queuedPrompt.Name
        Copy-Item -LiteralPath $queuedPrompt.FullName -Destination $downloadCopy -Force
        $source = Get-Item -LiteralPath $downloadCopy
        Write-Host "Copied canonical prompt from queue to Downloads: $downloadCopy"
    }
}
if (-not $source) { throw "No prompt matching '$pattern' found in Downloads or prompts\queue." }
$content = Get-Content -LiteralPath $source.FullName -Raw -Encoding UTF8
if ($content -notmatch '(?m)^# VERITY PROMPT') { throw 'The selected Markdown file does not have a valid Verity prompt header. Nothing was changed.' }

$activePrompts = @(Get-ChildItem -LiteralPath $activeDir -File -Filter 'VERITY_PROMPT_*.md' -ErrorAction SilentlyContinue)
if ($activePrompts.Count -gt 0) {
    $stamp = Get-Date -Format 'yyyyMMdd_HHmmss_fff'
    $archive = Join-Path $oldDir "active_$stamp"
    New-Item -ItemType Directory -Path $archive -Force | Out-Null
    foreach ($item in Get-ChildItem -LiteralPath $activeDir -Force) {
        Move-Item -LiteralPath $item.FullName -Destination $archive
    }
}

$destination = Join-Path $activeDir $source.Name
if (Test-Path -LiteralPath $destination) { throw "Destination already exists: $destination. Nothing was overwritten." }
Move-Item -LiteralPath $source.FullName -Destination $destination

$nowActive = @(Get-ChildItem -LiteralPath $activeDir -File -Filter 'VERITY_PROMPT_*.md')
if ($nowActive.Count -ne 1) { throw "Expected exactly one active prompt; found $($nowActive.Count). Inspect $activeDir before starting Codex." }
Write-Host "Installed active prompt: $destination" -ForegroundColor Green
Write-Host 'Previous active contents (if any) are archived under old\active_<timestamp>.'
Write-Host 'The source Markdown was MOVED from Downloads. The canonical queued copy remains in prompts\queue.'
Write-Host 'Start a fresh Codex session so it reads the new active prompt.'


