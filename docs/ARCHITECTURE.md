# Architecture — VERITY ALISA AI (1C-only B2B SaaS)

## Runtime boundary

The full application runtime is 1C:Enterprise. The UI is 1C managed forms and the 1C web client supplied by the platform. Application services, authorization, tenant resolution, chat, artifacts, usage, API routes and persistence are BSL and 1C metadata. No separate web frontend, app backend or microservice is permitted.

External dependencies: DeepSeek API and Moonshot Kimi API for inference. They are remote provider services called over HTTPS from server-side BSL.

## Logical layers

1. Presentation: chat, organization switcher, workspace, provider setup, usage, members/roles, billing and admin forms.
2. 1C application services: chat orchestration, conversation lifecycle, artifacts, memory, organizations, workspaces, subscriptions and usage.
3. Security: authenticated identity, tenant context, role/permission checks, policy acceptance, audit and quota preflight.
4. Provider gateway: provider-neutral contract and separate DeepSeek/Kimi BSL adapters.
5. Persistence: 1C catalogs, documents and information registers.
6. HTTP services: published tenant-scoped Verity developer API, implemented as native 1C HTTP services.

## SaaS deployment

Expected production pattern: 1C server cluster, supported DBMS, supported web server for the 1C web client and HTTP services, HTTPS, backups, monitoring and controlled admin access. Exact topology, 1C license, DBMS, web server, OS and scaling limits must be verified from the actual 1C version and licensing. Do not install or publish anything during the environment audit.

## Tenant isolation

Evaluate, do not guess, two candidate patterns:
- One shared infobase using native 1C data separation / tenant-scoped metadata and server-derived scope.
- Dedicated infobase per organization for stronger separation at greater operating cost.

Document isolation, support access, backup/restore, tenant export/deletion, analytics, caches, scheduled jobs and API key scoping. A caller-supplied tenant ID is never authorization. All server-side reads/writes must derive the tenant from authenticated identity and membership.

## Provider flow

1C managed form -> server-side authenticated operation -> tenant/role/policy/quota checks -> provider gateway -> DeepSeek or Kimi adapter -> HTTPS provider API -> normalized response -> immutable usage event -> tenant-owned conversation/artifact storage -> response to client.

No provider key is delivered to client forms. No external API request is sent merely by opening a form. Retries of billable requests require idempotency/deduplication.

## Streaming

Start with ordinary request/response. DeepSeek and Kimi document streaming APIs, but the implementation must verify how the installed 1C version and deployment mode handle incremental/SSE responses. Do not claim streaming works until manually proven.

## Resilience

Use bounded timeouts, bounded retry policy, provider health state, explicit failure messages, idempotency/deduplication, request size limits, token caps, spend caps and a no-duplicate response rule.

## Open architecture decisions

1C server edition/licensing; tenant data separation feature; shared vs dedicated infobases; DBMS; secret store; auth/SSO; HTTPS publication; SSE; billing/payment provider; backup/restore; data region; provider account retention and training options.
