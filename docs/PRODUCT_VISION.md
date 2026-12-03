# Product Vision — VERITY ALISA AI

## Identity

**VERITY ALISA AI — B2B SAAS STARTUP**  
**POWERED BY 1C × DEEPSEEK × KIMI**  
`HELLO!!! I'M VERITY!!! 💛 YOUR PERSONAL HELPER!!! ASK ME ANYTHING!!! I WILL DO EVERYTHING!!!`

VERITY ALISA AI is a character-first B2B SaaS assistant. The product combines an intentionally ridiculous yellow spherical helper mascot, Clippy-like proactive behavior, glossy childlike-brainrot UI, and practical team AI capabilities built entirely on 1C:Enterprise.

## Positioning

The mascot is the acquisition and delight layer. The real product is a tenant-safe AI workspace: team chat, provider selection, artifacts, controlled memory, usage budgets, organization controls, auditability, and eventually a customer API and billing. The joke targets the genre of overconfident assistants, not customers or protected groups.

## Target customers

- Small and medium businesses that want a simple AI workspace.
- Agencies and creative teams that need shared conversations and generated artifacts.
- Organizations that need roles, budget controls, usage visibility and tenant administration.
- Developers who need a tenant-scoped Verity API after the API gate is approved.
- Individual users may be supported only as a secondary self-service tier; the company, organization and team workspace are the primary customer and billing boundary.

## Startup positioning

VERITY ALISA AI is built and marketed as a B2B SaaS startup. The first implementation must prove an organization-scoped workspace, member access, provider usage visibility and tenant-safe conversations. Consumer-style self-service must not weaken the B2B tenant model.

## Product pillars

1. Real utility under silly presentation.
2. B2B tenant isolation and team collaboration from the domain-model start.
3. Native 1C user interface, backend, persistence and API.
4. DeepSeek and Kimi as the first provider integrations behind a normalized BSL gateway.
5. User-visible provider/model, token usage, Verity credits, quotas and estimated costs.
6. AI-generated artifacts with provenance.
7. Safety, privacy, accessibility and inclusive behavior.

## First demonstrable vertical slice

A test organization has an owner and a member. Both access a 1C-managed workspace. The user opens Verity chat, selects an enabled provider, sends a message, receives a response, and sees the provider/model and actual usage fields when returned. The conversation is stored under the authenticated tenant. A second test organization cannot read or mutate it.

The first slice can use a local test infobase and manually configured provider key; it must preserve the tenant-aware architecture. Public signup and commercial billing are later gates.

## Non-goals for the first slice

- Public production SaaS onboarding.
- Payment processing or published pricing.
- Voice cloning, desktop automation or arbitrary code execution.
- Claims of legal compliance or provider endorsement.
- Any application runtime outside 1C:Enterprise.

## Success metrics

- Active organizations and active workspaces.
- First successful conversation / new workspace.
- Successful model requests and provider error rate.
- Response latency and retry/deduplication rate.
- Provider cost per tenant and gross margin by plan.
- Usage budget utilization, overage and quota-block frequency.
- Artifact creation/export rate.
- Tenant-isolation findings (target zero).
- Safety-report handling time and data-deletion completion.
