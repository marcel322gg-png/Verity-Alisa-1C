# Provider Matrix — DeepSeek × Kimi

**Research snapshot:** 2026-12-03. Re-verify current model catalog, endpoint, authentication, usage fields, price, quota, data region, retention and terms immediately before implementation/release.

| Provider | Official documentation | API base / shape | Priority |
|---|---|---|---|
| DeepSeek | https://api-docs.deepseek.com/api/create-chat-completion/ | `https://api.deepseek.com`, `/chat/completions` | P1 |
| Moonshot Kimi | https://www.kimi.ai/help/kimi-api/api-overview | Kimi API Platform, OpenAI-compatible Chat Completions | P2 |

## Adapter contract

A provider adapter receives a normalized internal request and returns normalized text, finish state, provider/model IDs, provider request ID, actual usage values (if present), normalized error and safe diagnostics. Keep provider-specific fields inside each adapter.

## DeepSeek evidence

Official docs describe `POST /chat/completions`, messages, optional function/tool calls, JSON response formats and provider usage documentation. The current model/pricing page at research time lists `deepseek-flash` and `deepseek-v4-pro`. Treat IDs and prices as time-sensitive; verify the live model catalog before coding.

## Kimi evidence

Kimi API overview describes text generation, multi-turn conversation, file parsing, web search and OpenAI-format compatibility. It documents Chat Completions, streaming and non-streaming. Verify the current platform model list and exact API options before coding.

## Usage/cost contract

Capture input, output, cached, reasoning and total token fields only if returned by provider. If absent, store unavailable. Provider currency/cost is calculated only from effective-dated official prices and the correct billing tier. Verity credits are a separate customer billing unit.

## Secrets and disclosure

Provider keys are server-only secrets. Do not expose keys to client forms or source. Disclose selected provider/model and relevant data-sharing terms before sending prompts/files. Do not promise unverified retention/training behavior.

## Future providers

xAI, Cohere or other providers are not initial branded providers. They require a separate roadmap decision, official-doc review, privacy/security/cost review and new adapter prompt.
