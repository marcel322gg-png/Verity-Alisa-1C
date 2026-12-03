# Technical Specification — VERITY ALISA AI

## Functional scope

### Organization and workspace
- Create organizations and workspaces.
- Invite, suspend and remove members.
- Assign owner/admin/member/billing/auditor roles.
- Enforce tenant ownership and role checks on every server operation.
- Support plan entitlements, seat limits, quotas and organization status.

### Chat
- Create, list, open, rename, archive, delete and export conversations.
- Store ordered user/assistant messages and request state.
- Store tenant, workspace, owner, provider/model, request ID and timestamps.
- Prevent duplicate assistant messages on retries and timeouts.

### Providers
- One provider-neutral BSL gateway.
- Separate DeepSeek and Kimi adapters.
- Provider/model capability metadata with a verification date.
- Server-side credential use only.
- Non-streaming first; streaming is gated by real 1C verification.

### Usage and credits
- Capture provider-reported input/output/cached/reasoning/total tokens and request ID when available.
- Keep provider tokens separate from Verity credits and tenant quotas.
- Keep effective-dated pricing and provider cost separate from customer charge.
- Mark estimates explicitly; never invent token or price data.
- Apply quota/spend checks before a request; write idempotent usage events after the result.

### Persona and mascot
- Preserve the yellow spherical Verity mascot master asset.
- Personas: Helpful (default), Hyper, Corporate Satire, Flirty (non-explicit, adult-only), Suspicious (rare/opt-in).
- Persona settings cannot override safety, user consent, tenant policy or provider requirements.
- Full Brainrot and Calm/Reduced Motion settings.

### Artifacts
- First: text/Markdown/TXT artifacts created from user-confirmed assistant output.
- Later: image and document generation via separately approved APIs.
- Record tenant, owner, workspace, provider/model, prompt/version, timestamps, format, size and provenance.

### Administration/API
- Tenant admin, members, roles, workspace, provider, usage, credits, audit, plan and retention views.
- Customer API via 1C HTTP services after tenant isolation/authentication gates.
- Customer keys are hashed, shown once, scoped, rotatable and revocable.

## Proposed 1C metadata (validate in installed EDT)

Catalogs: `Organizations`, `Workspaces`, `Personas`, `Providers`, `Models`, `Plans`, `Artifacts`, `PolicyVersions`, `ApiKeyRegistry` (credential hash/reference only).  
Documents: `OrganizationInvitations`, `Subscriptions`, `UsageAdjustments`, `ProviderRequests` if required by transaction semantics.  
Information registers: `OrganizationMemberships`, `ConversationHeaders`, `ConversationMessages`, `ProviderConnections`, `UsageLedger`, `CreditLedger`, `PolicyAcceptances`, `AuditEvents`, `MemoryEntries`, `FeatureEntitlements`, `ApiKeyScopes`.  
Enums: `OrganizationRole`, `ConversationStatus`, `MessageRole`, `ProviderRequestStatus`, `ArtifactStatus`, `PolicyType`, `CreditEventType`.

Every tenant-owned record must have an explicit tenant/workspace scope. Global provider/model catalogs must be platform-owned and non-writable by tenant members.

## Candidate BSL service boundaries

`VerityTenantContextServer`, `VerityAuthorizationServer`, `VerityOrganizationServer`, `VerityWorkspaceServer`, `VerityChatServer`, `VerityConversationServer`, `VerityProviderGatewayServer`, `VerityProviderDeepSeekServer`, `VerityProviderKimiServer`, `VerityUsageServer`, `VerityCreditLedgerServer`, `VerityPersonaServer`, `VerityMemoryServer`, `VerityArtifactServer`, `VerityPolicyServer`, `VerityAuditServer`, `VeritySecretStoreServer`.

Do not create all objects during Phase 0. Verify names/context/capabilities in installed EDT and implement only when authorized by the active prompt.

## Non-functional requirements

Strong tenant isolation; HTTPS; no plaintext keys in source/logs; no raw chat logging by default; least privilege; accessible keyboard navigation; Reduced Motion; file and request size limits; output-token caps; bounded retries; data export/deletion; backup/restore; clear provider errors; cost caps.

## MVP acceptance

- Two test organizations with distinct members and roles.
- Both can use separate workspaces.
- A conversation saved in tenant A is not visible or mutable by tenant B.
- A successful explicitly authorized provider request stores model/provider and returned usage.
- Provider keys never appear in UI/source/logs.
- Usage and Verity credits are distinguishable.
- Calm Mode keeps all primary controls readable and operable.
- Tenant export/deletion obeys documented retention and audit requirements.

Do not run builds or tests without explicit user authorization.
