# ONE-TIME CODEX BOOTSTRAP — VERITY ALISA AI B2B SAAS STARTUP

**Expected working directory:** `D:\Windows-Lib\1C\Verity_alisa`  
**Reasoning:** High  
**Scope:** safely import this starter archive, study the startup brief and all source-of-truth documents, establish the repository, audit the 1C environment, execute Prompt 001 only.

## Mission

The user will copy `VERITY_ALISA_AI_B2B_SAAS_STARTUP.zip` into the project root and ask Codex to do the setup. You must inspect the ZIP, safely extract and merge its project files into this directory, study the project specifications, establish the repository structure, audit the local 1C/EDT environment, and write the project state. Do not ask the user to manually build folders or copy individual documents unless a real permission/path error prevents you.

## Required steps

1. Confirm the current working directory is exactly `D:\Windows-Lib\1C\Verity_alisa`. If not, stop and explain how to open Codex in the correct folder.
2. List the root directory. Find exactly `VERITY_ALISA_AI_B2B_SAAS_STARTUP.zip`. Do not use an arbitrary ZIP.
3. Inspect the ZIP entry list before extraction. Reject absolute paths, `..` traversal, duplicate/conflicting paths, unexpected binaries and entries that would escape the staging directory.
4. Extract to a unique staging folder inside this project root. Do not extract directly over existing user files.
5. Verify the staging root contains `AGENTS.md`, `README.md`, `CODEX_FIRST_MESSAGE.md`, `docs/INDEX.md`, this bootstrap file, and `prompts/queue/VERITY_PROMPT_001_ENVIRONMENT_AUDIT.md`.
6. Merge the package contents into the current project. Never delete user files. If a target exists and differs, copy it to `old/bootstrap_<timestamp>/<relative-path>` before replacing it. Preserve `.git`, all existing source, existing reports, `active/`, `old/`, generated assets and unrelated user work. Never overwrite existing 1C source without creating a backup and showing/recording the diff.
7. Keep the ZIP in the root as the imported package archive. Remove only the temporary staging directory created by this task.
8. Read `AGENTS.md`, `README.md`, `docs/INDEX.md`, `docs/PRODUCT_VISION.md`, `docs/B2B_SAAS_BUSINESS_MODEL.md`, `docs/ROADMAP.md`, `docs/ARCHITECTURE.md`, `docs/TECHNICAL_SPEC.md`, `docs/BRAND_AND_UX.md`, `docs/CANON_AND_TONE.md`, `docs/PROVIDER_MATRIX.md`, `docs/SECURITY_MODEL.md`, `docs/USER_AGREEMENT_DRAFT.md`, `docs/PRIVACY_NOTICE_DRAFT.md`, `docs/SAFETY_AND_CONTENT_POLICY.md`, `docs/TOKEN_AND_COST_EFFICIENCY.md`, `docs/QUALITY_GATES.md`, `docs/RESEARCH_AND_REFERENCES.md`, and Prompt 001. Inspect titles/objectives of all remaining queued prompts to confirm their sequence; do not load every prompt in full unless a conflict requires it.
9. Execute Prompt 001 only. Do not begin Prompt 002 automatically.
10. Create/update environment, project state, open decisions and asset provenance reports.

## Product identity — preserve exactly

- **VERITY ALISA AI — B2B SAAS STARTUP**.
- **POWERED BY 1C × DEEPSEEK × KIMI**.
- Signature: `HELLO!!! I'M VERITY!!! 💛 YOUR PERSONAL HELPER!!! ASK ME ANYTHING!!! I WILL DO EVERYTHING!!!`.
- Mascot: bright-yellow spherical smiley with dark oval eyes and an oversized toothy grin. Preserve `assets/generated/verity_mascot_master.png` as the visual master.
- UX: glossy, overdecorated, sticker-like, kid-brainrot parody; Clippy-like proactive helper; emoji-heavy copy; Calm/Reduced Motion mode remains available.
- App and SaaS runtime: 1C:Enterprise only. DeepSeek and Kimi are external LLM APIs called from server-side BSL. No separate app backend or web frontend framework.

## Prompt 001 guardrails

- Read-only inspection of Windows, Git, installed 1C/EDT and repository state; repository-local setup only.
- Do not install/upgrade software, drivers, DBMS, web server or 1C/EDT.
- Do not modify PATH, registry, system services, firewall, IIS or system-wide settings.
- Do not alter installed 1C binaries, DLLs, `techsys.dll`, HASP or license files; do not bypass licensing.
- Do not create provider credentials or send API requests.
- Do not run builds, tests, linters, EDT headless import/export, database creation/upgrade, publication or service actions. This is the standing user preference.
- Do not search the entire disk or inspect unrelated personal files. Search only the repository and known standard 1C install metadata/paths.
- Do not fabricate a 1C:EDT project or claim a configuration opens if the workflow is not verified.

## Required outputs

- `reports/ENVIRONMENT_REPORT.md` — facts, evidence paths, exact versions, assumptions and unknowns.
- `reports/PROJECT_STATE.md` — current phase, done, blockers, next prompt ID `002`.
- `reports/OPEN_DECISIONS.md` — unresolved platform, tenancy, secret storage and deployment choices.
- `reports/ASSET_REGISTER.md` — registered mascot asset, source/provenance and review status.
- Create missing folders described in `docs/PROJECT_STRUCTURE.md`.
- Merge `.gitignore` safely. If Git is available and the folder is not already in a parent repository, initialize local Git only; do not create commit or remote.

## Finish

Provide a concise report with files changed, commands actually run, commands intentionally not run, verified facts, blockers, and one exact manual next step. Stop after Prompt 001.
