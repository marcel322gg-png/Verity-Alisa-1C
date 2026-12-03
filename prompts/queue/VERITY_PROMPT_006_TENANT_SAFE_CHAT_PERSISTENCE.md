# VERITY PROMPT 006 — Tenant-Safe Chat Persistence

**Phase:** 5 | **Reasoning:** High

Read the approved tenant model, technical spec, state report and quality gates. Implement conversation/message persistence in native 1C metadata and BSL. Store organization, workspace, owner, sequence, role, status, provider/model and timestamps. Resolve scope from authenticated server-side membership; do not trust client-supplied tenant IDs. Prevent cross-tenant reads/writes and duplicate assistant records on retries.

Implement create/list/open/rename/archive/delete/export as authorized by the spec. Provider calls are not part of this prompt. No tests/builds/database updates without explicit approval. Stop and name Prompt 007.
