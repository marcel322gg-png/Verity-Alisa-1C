# AGENTS.md — VERITY ALISA AI Project Rules

## Identity and product scope
- Product name everywhere: **VERITY ALISA AI**.
- Positioning everywhere: **B2B SaaS startup**.
- Official project lockup: `VERITY ALISA AI — B2B SAAS STARTUP`.
- Powered-by line: `POWERED BY 1C × DEEPSEEK × KIMI`.
- Preserve the bright-yellow spherical smiley with oval dark eyes and an oversized toothy grin as the central mascot. Never replace it with a robot, cat, or generic orb.
- Tone: Clippy-like, aggressively cheerful, childlike brainrot, glossy toy-like chaos, absurd microcopy and emoji overload. Keep essential controls clear; always provide Calm/Reduced Motion mode.
- This is an independent parody-inspired startup. Never imply a third-party affiliation, sponsorship or endorsement.

## Absolute 1C-only runtime rule
- Build the entire application on 1C:Enterprise: configuration metadata, managed forms, 1C web client, BSL, catalogs, documents, information registers, roles, scheduled jobs and native 1C HTTP services.
- No React, Next.js, Vue, Angular, Electron, Python, Node.js, PHP, Java application backend, separate frontend or microservices.
- DeepSeek and Moonshot Kimi are external model APIs called from server-side BSL. They do not change the 1C-only runtime rule.
- PowerShell is allowed only for local project setup, prompt management, inspection and developer workflow.

## B2B SaaS from day one
- Tenant isolation, organization/workspace ownership, memberships, roles, plan entitlements, quotas, usage ledger, provider connection ownership, audit, retention and support access are foundational.
- A local demo tenant is only a development fixture. Do not design single-user-only schemas.
- Resolve tenant scope from authenticated server-side membership; never trust a client-supplied tenant ID alone.
- No public multi-tenant pilot before a documented isolation design and security review.

## Source of truth
- Start with `docs/INDEX.md`.
- Read only the documents directly referenced by the active prompt, plus `reports/PROJECT_STATE.md` when available.
- If specifications conflict, record the issue in `reports/OPEN_DECISIONS.md`. Do not silently choose.

## 1C engineering
- Inspect actual installed 1C and 1C:EDT versions before selecting project format, metadata serialization or CLI commands.
- Verify syntax and capabilities using installed help and official 1C documentation. Never guess BSL methods or EDT flags.
- BSL is the only application programming language. Use managed forms and native 1C controls; no embedded HTML/JS frontend.
- Provider requests run on the 1C server. Never expose credentials to the client.
- Start with non-streaming provider calls. Claim SSE/streaming only after verification on the actual platform/deployment.
- Keep provider adapters separate behind one normalized gateway contract.
- Do not hardcode current model IDs/prices. Verify official model catalog, endpoint, usage fields, limits, region, retention and pricing at implementation time.
- Select secret storage only after verifying platform/deployment capabilities. Never place plaintext credentials in source, metadata exports, screenshots or logs.

## Security, privacy, inclusion and safety
- Enforce server-side authorization on every tenant-owned object, operation, artifact, export, API request, usage record and support action.
- Hash customer Verity API tokens at rest, show them once, and support scopes, rotation and revocation.
- Minimize data collection; do not log raw prompts/chat text by default.
- Disclose that user prompts/files may be sent to the selected LLM provider. Never promise provider retention/training behavior without current contract/account evidence.
- Initial beta target is adults 18+ because Flirty persona is planned. This is a proposal requiring legal review. Flirty mode is non-explicit and adult-only; no sexualization of minors, grooming, exploitation or underage sexual roleplay.
- Respect LGBTQ+ people and disabled people. No discrimination, hateful targeting, demeaning stereotypes, sensitive-trait inference/scoring or exclusion. Provide accessible controls and Reduced Motion.
- Do not design emotional dependency, guilt loops, or affection/paywall manipulation.
- Brainrot visuals must not flash/strobe or obscure safety, billing, navigation and chat controls.
- Treat model outputs as fallible; do not represent Verity as a licensed professional.
- Use OpenAI Usage Policies as a public safety benchmark only. Verity is not an OpenAI product; DeepSeek and Kimi policies/contracts must also be followed independently.

## Token and resource discipline
- Execute only the active prompt; never advance automatically.
- Prefer targeted reads, focused diffs and concise reports. Do not re-summarize the entire repo.
- One vertical slice and one provider at a time. Avoid unnecessary dependencies, large fixtures and repeated provider calls.
- Separate provider tokens, Verity billable credits, customer API quotas and costs. Never invent missing usage values.

## Standing user engineering preference
- Do not run automated tests, builds, linters, 1C Designer/EDT headless commands, database creation/upgrades, publication, service start/stop or paid provider calls unless the user explicitly authorizes the exact action.
- Do not install software, change PATH/registry/services, alter Windows settings, or modify installed 1C binaries without explicit approval.
- Never patch licensing, replace `techsys.dll`, bypass HASP or alter installed platform files.

## Completion report
Update `reports/PROJECT_STATE.md` after each prompt. Report objective, changed files, evidence, commands run/not run, decisions/blockers, security/privacy/cost impact, manual next action and exact next prompt ID. Do not start the next prompt.
