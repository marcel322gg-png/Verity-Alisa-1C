# VERITY PROMPT 004 — Core 1C Metadata Foundation

**Phase:** 3 | **Reasoning:** High

Read `AGENTS.md`, current project state, approved tenant architecture ADR, `docs/TECHNICAL_SPEC.md` and `docs/QUALITY_GATES.md`.

Implement only the minimal approved native 1C metadata for organizations, workspaces, memberships/roles, tenant context dependencies and policy/provider catalogs. Use the verified EDT project and exact platform version. Every tenant-owned object must have a documented tenant scope. Platform-global provider/model metadata must not be editable by tenant members.

Before editing, propose the small file/metadata change plan. Preserve unrelated source. Do not create fake XML metadata or invent EDT serialization. No build, test, database update, install, publish or API call without explicit approval. Update project state and stop before Prompt 005.
