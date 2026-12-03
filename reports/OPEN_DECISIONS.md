# Open Decisions — VERITY ALISA AI

Environment audit date: 2026-12-03. No decision below was silently resolved.

| ID | Decision / question | Evidence needed | Status |
|---|---|---|---|
| ENV-001 | Is a compatible 1C:EDT installation available, and what exact version/template does it support? | Verify installed EDT executable/version and its native configuration project workflow. | Open; Prompt 002 blocked |
| ENV-002 | Which 1C platform components and edition are installed for development? | Locate versioned Designer/client/server executables and verify versions. The 1cestart launcher reports 8.3.27.1859, but core executables were not found. | Open |
| ENV-003 | Which platform architecture and license mode are available? | Verify installed binaries and license entitlement without modifying licensing. | Open |
| ADR-002 | Shared infobase with native data separation vs. dedicated infobase per tenant. | Validate platform feature, operational cost, and licensing against installed platform/EDT documentation. | Open |
| ADR-003 | Provider secret storage for the actual deployment. | Verify supported 1C and operating-system storage capabilities before implementation. | Open |
| ADR-004 | Authentication and SSO model. | Requirements and supported integration/licensing review. | Open |
| ADR-005 | SaaS deployment topology, DBMS, web server, region, HTTPS, backups and operations. | Deployment and capacity/licensing review. | Open |
| ADR-006 | Payment provider, jurisdiction, taxes, refunds and subscription lifecycle. | Business and qualified legal review. | Open |
| ADR-007 | Adult age assurance and Flirty feature gating. | Target-market and qualified legal review. | Open |
| DOC-001 | Older docs/DECISIONS.md ADR-004 defers B2B and describes a single-organization prototype; the user brief, AGENTS.md, product vision and roadmap require B2B tenancy from the domain-model start. | Reconcile the stale ADR in an architecture review. The explicit current user requirement governs this bootstrap; tenant architecture remains a design task for Prompt 003. | Open; no single-tenant design adopted |
| LEGAL-001 | Operator identity, jurisdictions, provider terms/DPAs, data retention, privacy and brand/mascot rights. | Qualified legal review and current provider evidence before public use. | Open |
