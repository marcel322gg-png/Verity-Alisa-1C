# VERITY ALISA AI — B2B SaaS Startup

**Brand:** VERITY ALISA AI  
**Category:** B2B SaaS AI assistant startup  
**Signature:** `HELLO!!! I'M VERITY!!! 💛 YOUR PERSONAL HELPER!!! ASK ME ANYTHING!!! I WILL DO EVERYTHING!!!`  
**Powered by:** `1C × DeepSeek × Kimi`  
**Application runtime:** 1C:Enterprise 8.3 only  
**Implementation language:** BSL + 1C configuration metadata  
**Initial LLM providers:** DeepSeek API and Moonshot Kimi API

## What we are building

VERITY ALISA AI is a B2B SaaS AI assistant with an intentionally absurd, glossy, emoji-saturated, childlike-brainrot personality. Its recognizable mascot is a bright-yellow spherical smiley with dark oval eyes and an oversized toothy grin. The assistant is Clippy-like: cheerful, proactive, distractingly helpful, and occasionally suspicious. Under the joke is a real multi-tenant business product with organizations, workspaces, roles, chat, provider selection, usage metering, AI artifacts, user-controlled memory, API access, plans, and billing.

## Absolute 1C-only rule

The full application runtime must be built on 1C:Enterprise: managed forms, 1C web client, BSL server/client modules, catalogs, documents, information registers, roles, scheduled jobs, and native 1C HTTP services. Do not add React, Next.js, Vue, Electron, Python, Node.js, PHP, Java application backend, or separate microservices. DeepSeek and Kimi are external inference APIs called from server-side BSL, not app frameworks. PowerShell is permitted only for local repository/developer workflow tasks.

## B2B SaaS from day one

Tenant isolation is foundational. Organizations, members, roles, workspaces, tenant-owned data, plan entitlements, usage ledger, provider connections, audit, retention, support access, and customer API tokens must be represented in the initial domain design. A local single-organization prototype is allowed only as a development fixture; it must not force a single-user architecture. Do not expose public multi-tenant access before isolation and security gates pass.

## Brand line

`VERITY ALISA AI — B2B SAAS STARTUP`  
`POWERED BY 1C × DEEPSEEK × KIMI`

The phrase “I will do everything” is intentionally comic and must not become a literal capability guarantee. Clear limitations must appear in product help and legal notices.

## Start here — Codex does the setup

The user places this ZIP at `D:\Windows-Lib\1C\Verity_alisa\VERITY_ALISA_AI_B2B_SAAS_STARTUP.zip`.

1. Open Codex with the working directory set to `D:\Windows-Lib\1C\Verity_alisa`.
2. Paste the one-time instruction from `CODEX_FIRST_MESSAGE.md` (also provided alongside this ZIP by the project author).
3. Codex must safely stage and merge the ZIP, preserve existing project files, study the source-of-truth documents, and execute Prompt 001 only.
4. Codex records verified environment facts and blockers in `reports/`. The user reviews the report before Prompt 002.

The ZIP is a project starter, not a compiled or working 1C application. Codex must not claim that the 1C configuration opens until it has been created and verified using the installed 1C:EDT version.

Recommended reasoning effort: **High** for foundation, architecture, tenancy, provider/security design; **Medium** for focused BSL modules and small maintenance tasks.

No separate manual PowerShell installation step is required for the first import: Codex performs the safe ZIP staging/merge as directed by `CODEX_FIRST_MESSAGE.md` and `CODEX_BOOTSTRAP_AND_EXECUTE.md`. The bundled PowerShell scripts remain optional developer utilities for later prompt rotation and local workflow.

## Repository layout

- `AGENTS.md` — durable Codex rules.
- `CODEX_BOOTSTRAP_AND_EXECUTE.md` — one-time archive-import and first-run task.
- `docs/` — product, business, technical, brand, safety, privacy and legal specs.
- `prompts/queue/` — ordered English Codex prompts.
- `prompts/active/` — one active prompt at a time.
- `prompts/old/` — archived prompts.
- `src/1c/` — native 1C configuration/EDT source only.
- `assets/generated/` — generated artwork, mascot and artifact samples with provenance.
- `tools/` — PowerShell prompt and repository helpers.
- `reports/` — environment, project state, decisions and implementation evidence.

## Independence and IP note

Verity is an independent parody-inspired product. Do not claim affiliation, sponsorship, approval, licensing or endorsement from 1C, OpenAI, DeepSeek, Moonshot AI/Kimi, Yandex, Sber, ThatMob, or any other third party unless a signed agreement proves it. Do not copy protected logos, UI, code, audio, character models or screenshots. The project mascot asset must have documented creation/provenance rights. Legal drafts require review for the actual operator, jurisdiction and target markets before public use.
