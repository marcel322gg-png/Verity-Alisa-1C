# Quality Gates and Release Checklist

## Foundation gate
- Target folder and 1C installation verified.
- EDT version and its support for the installed platform verified.
- Git repository status understood.
- No system-wide changes or platform patching performed.
- All prompts, documents, and policies are in English.

## 1C design gate
- Configuration opens in the verified 1C:EDT version.
- Managed forms use native 1C controls.
- Server/client execution context is correct.
- No frontend framework, external application backend, or embedded web app exists.
- Object names and metadata conventions are consistent.

## AI integration gate
- Provider and model are visible.
- Provider credentials remain server-side and are not logged.
- Timeout and error handling are explicit.
- Token usage is actual or clearly marked unavailable/estimated.
- No paid API calls occurred without user approval.
- No raw prompt logging by default.

## Safety and privacy gate
- Under-18 access and adult-only Flirty mode are controlled server-side according to approved launch policy.
- No sexual content involving minors is supported.
- LGBTQ+ and disabled users are not discriminated against; hateful targeting is blocked.
- User agreement and privacy notice are reviewed by qualified counsel before public launch.
- Conversation, memory and artifact deletion controls exist.
- Provider data processing disclosures are current.

## Accessibility and UX gate
- Calm Mode exists.
- Reduced Motion exists.
- No flashing/strobing.
- Primary chat controls remain clear under maximum Brainrot styling.
- Popups are dismissible and frequency-limited.
- Error/status information does not rely on color alone.

## B2B / SaaS release gate (future)
- Tenant isolation verified manually and independently reviewed.
- API keys are hashed, one-time revealed, scoped, revocable and rate-limited.
- Billing and quota logic is transparent and auditable.
- Backup/restore drill completed.
- Incident response, support and security contacts are published.
- 1C server, DBMS, web server publication, licensing and hosting operations are reviewed.

## Testing policy

Do not run automated tests or builds through Codex unless the user explicitly authorizes them. Provide manual acceptance procedures and wait for the user's device-side verification.
