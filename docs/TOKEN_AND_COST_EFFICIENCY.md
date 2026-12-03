# Token, Cost and Resource Efficiency

## Separate accounting concepts

1. **Provider tokens:** input/output/cached/reasoning/total values returned by DeepSeek or Kimi.
2. **Provider cost:** amount calculated using a verified, effective-dated provider price table.
3. **Verity credits:** internal units sold or included in a plan.
4. **Tenant quota:** limits such as requests, seats, credits, output tokens or spend caps.
5. **Customer API usage:** external calls made with a Verity API key.

Never treat these as the same unit. Missing provider usage must be marked unavailable; estimates must be labelled.

## Request efficiency

- Send only relevant conversation history; use bounded rolling context and explicit summaries.
- Keep persona instructions compact and versioned.
- Avoid sending mascot/brand copy into every prompt unless needed for the selected persona.
- Use model/provider selection by task and tenant entitlement.
- Add max output limits and preflight spend caps.
- Avoid automatic retry loops for billable requests.
- Deduplicate requests and usage events with idempotency identifiers.
- Cache only safe, non-sensitive data where cache isolation is verified.
- Do not send repeated provider requests to “test” a model unless user authorizes paid calls.

## Reporting

Show organization, workspace, user, provider, model, period, input/output tokens, cost (when known), credits consumed, quota remaining, request status and timestamp. Billing views must disclose currency, price version and estimate status.

## Prompt/agent workflow

Read `AGENTS.md`, project state, active prompt and only referenced docs. Use focused diffs; one phase per run; no broad repo resummary. Keep Codex summaries brief and persist stable findings to reports so context does not need to be repeated.
