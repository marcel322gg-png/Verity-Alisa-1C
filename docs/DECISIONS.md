# Architecture Decisions

## ADR-001 — 1C-only application

**Status:** Accepted.  
All application UI, business logic, persistence and API exposure are implemented in 1C:Enterprise. External APIs are service dependencies only.

## ADR-002 — Native managed forms

**Status:** Accepted.  
The app uses native 1C managed forms. No React, HTML, embedded web app or desktop shell.

## ADR-003 — Provider-neutral gateway

**Status:** Accepted.  
The first live provider adapters are DeepSeek and Moonshot Kimi, implemented one at a time. Provider-specific payloads are isolated in BSL adapter modules.

## ADR-004 — B2B SaaS domain from day one

**Status:** Accepted.  
Start with a local infobase and one user. Multi-tenant B2B and public HTTP APIs are deferred until core chat, privacy and provider handling are stable.

## ADR-005 — 18+ beta proposal

**Status:** Proposed; legal review required.  
Initial public beta is planned for adults because the product may include adult-only flirt persona. Do not permit minors into Flirty mode. Confirm jurisdictional requirements before launch.

## ADR-006 — Provider token transparency

**Status:** Accepted.  
Provider tokens, Verity credits and Verity API keys are different concepts and must never be merged in UI, storage or legal text.

## ADR-007 — AI-generated brand assets

**Status:** Accepted.  
Generate original mascot, icons and stickers with a documented AI asset workflow. Do not reuse original ThatMob footage, actor voice, logos or unlicensed models.

## Open decisions

- Exact supported 1C platform build and EDT version on developer workstation.
- Whether local prototype can safely store provider key using a verified 1C + OS mechanism.
- Which local database mode is available under installed license.
- Official image generation provider and artifact terms.
- Legal entity, jurisdiction, age assurance, retention periods and provider DPAs before public beta.
- Whether initial beta exposes a Verity developer API (recommended: no).
