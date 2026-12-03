# VERITY PROMPT 001 — Environment Audit and Repository Bootstrap

**Phase:** 0  
**Reasoning:** High  
**Mode:** inspect first, then repository-local setup only  
**Network / paid APIs:** prohibited  
**Builds / tests:** prohibited  

## Read first

- `AGENTS.md`
- `README.md`
- `docs/ROADMAP.md`
- `docs/ARCHITECTURE.md`
- `docs/TECHNICAL_SPEC.md`
- `docs/QUALITY_GATES.md`
- `docs/OPENAI_SAFETY_BENCHMARK.md`
- `docs/SECURITY_MODEL.md`
- `docs/PROJECT_OPERATIONS.md`

## Objective

Prepare the VERITY ALISA AI B2B SaaS Startup repository for 1C-only development and produce an evidence-based report of the machine's 1C environment. Do not implement application features yet.

## Required read-only inspection

Inspect only relevant, non-secret information:
- Windows version and PowerShell version.
- `git --version` and Git availability.
- 1C platform versions visible in standard installation locations / uninstall registry metadata.
- The exact 1C platform executable paths and file versions, if discoverable.
- Whether 1C:EDT is installed; capture its version and executable location.
- Whether the existing platform is x64 and what client components are installed, only if verifiable.
- Whether a local project already exists in this repository.

Do not search the whole disk. Do not inspect user documents, browser profiles, credential stores, or unrelated folders. Never print secrets.

## Repository-local work allowed

- Create the directory structure in `docs/PROJECT_STRUCTURE.md` if missing.
- Create or update `.gitignore` without deleting unrelated entries.
- Create `reports/ENVIRONMENT_REPORT.md` with verified facts, assumptions, unknowns, exact detected versions and evidence paths (redact personal account names where possible).
- Create `reports/PROJECT_STATE.md` with current phase, completed items, blockers, and next prompt ID.
- Create `reports/OPEN_DECISIONS.md` for unresolved environment / architecture questions.
- If Git is available and this folder is not already inside another repository, initialize Git here. Do not create a commit.
- Preserve all existing files. Back up any file you need to replace under `old/` before changing it.

## 1C project handling

If 1C:EDT is installed, inspect its documented supported project creation mechanism for the detected version. Do not guess command-line flags or handcraft binary configuration files. Do not create a fake `.cf` or claim the configuration opens. If the correct safe EDT project bootstrap cannot be confirmed, record the exact missing prerequisite and stop before creating 1C metadata.

## Explicit non-goals

- No UI, forms, metadata objects, BSL modules, provider integration, user accounts, user agreement UI, or API implementation.
- No 1C installation or upgrade.
- No licensing changes, HASP bypass, `techsys.dll` replacement, platform patching, or modification of installed 1C files.
- No build, test, lint, database creation, configuration import/export, publication, or service start/stop.
- No API key creation and no external provider request.

## Completion report

Update `reports/PROJECT_STATE.md`. Summarize:
1. Detected environment and evidence.
2. Repository directories/files created.
3. Whether EDT project creation is ready or blocked, and why.
4. Commands run and commands intentionally not run.
5. One precise manual next step.
6. The next prompt ID: `002`.

Do not start Prompt 002.
