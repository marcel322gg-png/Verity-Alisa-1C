# B2B SaaS Business Model — VERITY ALISA AI

## Startup thesis

VERITY ALISA AI sells an approachable, character-led AI workspace to businesses. The yellow mascot and hyperactive brainrot UX make the product memorable; organization controls, model choice, transparent usage, artifact workflows, and tenant isolation make it useful to business buyers.

## Ideal customer profiles

1. Small businesses adopting AI for drafting, research, summaries and internal knowledge work.
2. Agencies and studios that collaborate on documents and creative artifacts.
3. Technical teams that need API access, budgets and provider/model choice.
4. Organizations already operating 1C infrastructure and interested in 1C-native applications.

Do not claim that the 1C platform automatically provides data residency, compliance certifications or an SLA. These require validated deployment and contracts.

## Core entities

- Platform operator: operates the Verity SaaS installation.
- Organization / tenant: customer account and logical data boundary.
- Workspace: collaboration scope within an organization.
- Membership: user-to-organization relation.
- Roles: owner, administrator, member, billing manager, auditor, support (least privilege).
- Subscription / Plan: entitlements, seat limits and usage ceilings.
- Provider connection: platform-managed or customer-managed credential reference.
- Usage ledger: provider usage, cost attribution, credits and manual adjustments.
- Customer API key: tenant-scoped, hashed at rest, one-time reveal, revocable.

## Packaging hypotheses (not final prices)

| Plan | Audience | Candidate entitlements |
|---|---|---|
| Demo | Evaluation | Tight request cap, one test workspace, no SLA |
| Team | Small teams | Multiple seats, shared workspace, usage view |
| Business | Growing organizations | Roles, audit, more quotas, retention controls and support workflow |
| Enterprise | Larger customers | Contracted limits, optional dedicated infobase/deployment subject to validation, support terms |

Do not publish prices until provider prices, 1C licensing, hosting, support, tax and payment fees are validated.

## Revenue hypotheses

- Organization subscription and seat/workspace packaging.
- Included monthly Verity credits with clearly priced overage.
- API usage plan after public API release.
- Enterprise support and deployment contracts.

## Unit economics

Keep these separate:
1. DeepSeek/Kimi input, output, cached and reasoning tokens, if returned.
2. Actual provider invoice cost and effective-dated price version.
3. Verity customer credits and conversion rules.
4. Hosting/1C licensing, support, payment fees, taxes, refunds and chargebacks.

Never fabricate missing token counts or costs. Use a visible “not available” state where provider usage fields are absent.

## Go-to-market hypotheses

- Mascot-led meme clips, sticker drops and demo videos.
- Invite-only pilot with a small number of organizations.
- Self-serve trial after onboarding, terms and spend caps are complete.
- Developer API preview after tenant isolation and authentication reviews.

## Commercial risks

Provider price/availability changes; 1C licensing and hosting cost; tenant isolation; data processing regions and retention; brand/IP clearance; support/SLA expectations; credit accounting and payment disputes. Track evidence and unresolved assumptions in `reports/OPEN_DECISIONS.md`.
