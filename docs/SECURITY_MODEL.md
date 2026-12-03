# Security Model — VERITY ALISA AI

## Assets and boundaries

Assets: tenant conversations/files/artifacts, memberships/roles, provider credentials, Verity API token hashes, provider usage and cost, credit balances, policy acceptance, audit events and operational secrets. Boundaries: client-to-1C server; tenant-to-tenant; 1C-to-DeepSeek/Kimi; customer API-to-1C HTTP service; support/operator-to-customer data.

## Mandatory controls

- Resolve tenant context from authenticated identity and membership on the server.
- Authorize every read, write, artifact, export, API call, usage record and support action.
- Never trust a client-supplied tenant ID by itself.
- Use least privilege and separate platform operator privileges from tenant administrator privileges.
- Provider keys are server-side secrets; verify the supported 1C/deployment secret store before implementation.
- Verity API tokens are high-entropy, shown once, hashed at rest, scoped, rotatable and revocable.
- Use HTTPS for provider and customer API communication.
- Redact secrets and personal data from logs; raw prompt text is not logged by default.
- Validate uploads and outputs; treat files and model content as untrusted.
- Deduplicate billable requests and usage events.
- Support export, deletion and documented retention.
- Backups, restore and incident response must be verified before public SaaS.

## Threat scenarios

Cross-tenant data access; stale member role; leaked provider key; stolen API token; prompt injection in uploaded content; untrusted model output; spend exhaustion; duplicate billing; support abuse; insecure HTTP publication; backup exposure; incomplete deletion.

## Release gate

No public multi-tenant pilot before tenant isolation review, credential handling review, HTTPS publication, redacted logging, data export/deletion review, restore verification and an incident response procedure.
