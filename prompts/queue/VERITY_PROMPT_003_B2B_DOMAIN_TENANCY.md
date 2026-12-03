# VERITY PROMPT 003 — B2B Domain and Tenant Architecture

**Phase:** 2 | **Reasoning:** High | **Scope:** design/review only unless explicitly approved

Read `AGENTS.md`, `reports/PROJECT_STATE.md`, `reports/ENVIRONMENT_REPORT.md`, `docs/ARCHITECTURE.md`, `docs/TECHNICAL_SPEC.md`, `docs/B2B_SAAS_BUSINESS_MODEL.md` and `docs/SECURITY_MODEL.md`.

Design the 1C-native B2B SaaS domain: organizations, workspaces, memberships, roles, tenant context, tenant-owned objects, platform-global objects, provider connections, plan entitlements, usage and support/audit access. Compare shared-infobase native data separation with dedicated-infobase-per-tenant deployment. Use official documentation and the detected 1C/EDT version. Do not guess data separation behavior.

Deliver a concise architecture decision record, entity ownership matrix, authorization matrix, request-context flow, cross-tenant threat scenarios and unresolved deployment/licensing questions. Do not create metadata or change installed software in this prompt. No tests/builds. Stop and name Prompt 004.
