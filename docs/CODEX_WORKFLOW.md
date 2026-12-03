# Codex Workflow

## Recommended reasoning

- High for foundation, architecture, security, data model, and release review.
- Medium for small BSL modules, form wiring, copy, and focused documentation changes.

## Start

```powershell
Set-Location "D:\Windows-Lib\1C\Verity_alisa"; codex
```

Start a fresh Codex session after installing a new active prompt. `AGENTS.md` is discovered when Codex starts; do not assume a running session reloads changed instructions.

## Message to Codex

```text
Read AGENTS.md. Execute the single Markdown prompt in prompts/active/ and only that prompt. Read only the canonical documents it references. Follow its scope and safety rules. Do not start the next phase. Do not run automated tests, builds, installers, database upgrades, provider calls, or deployment unless the active prompt explicitly authorizes the exact action and I have approved it. Report changed files, evidence, blockers, commands run/not run, and my next manual action.
```

## Install next prompt

Download the exact prompt from the ChatGPT attachment to Windows Downloads, then run. If it is not in Downloads, the manager copies the canonical queued prompt there first:

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "D:\Windows-Lib\1C\Verity_alisa\tools\Install-VerityPrompt.ps1" -PromptId 002
```

Prompt manager archives every active file to `prompts/old/active_<timestamp>/` before moving the new one into `prompts/active/`. It does not auto-start Codex.

## Token-saving rules

- Do not paste the roadmap into Codex; `AGENTS.md` and the active prompt point to the canonical docs.
- One phase per prompt, one provider per provider-adapter prompt.
- Do not start new phases without the user.
- Use concise phase reports and reference exact source paths.


