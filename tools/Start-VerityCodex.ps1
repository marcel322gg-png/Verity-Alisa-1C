[CmdletBinding()]
param(
    [string]$ProjectRoot = 'D:\Windows-Lib\1C\Verity_alisa'
)
$ErrorActionPreference = 'Stop'
if (-not (Get-Command codex -ErrorAction SilentlyContinue)) { throw 'Codex CLI was not found on PATH. Open Codex manually or install it using the official OpenAI instructions.' }
if (-not (Test-Path (Join-Path $ProjectRoot 'AGENTS.md'))) { throw "AGENTS.md was not found in $ProjectRoot" }
$active = @(Get-ChildItem -LiteralPath (Join-Path $ProjectRoot 'prompts\active') -Filter 'VERITY_PROMPT_*.md' -File -ErrorAction SilentlyContinue)
if ($active.Count -ne 1) { throw "Expected exactly one active prompt. Found $($active.Count). Use Install-VerityPrompt.ps1 first." }
Write-Host "Starting Codex in $ProjectRoot with active prompt $($active[0].Name)" -ForegroundColor Green
Write-Host 'After launch, paste the task instruction from docs/CODEX_WORKFLOW.md.'
Push-Location -LiteralPath $ProjectRoot
try { & codex } finally { Pop-Location }


