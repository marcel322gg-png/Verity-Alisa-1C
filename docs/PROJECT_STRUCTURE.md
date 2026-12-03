# Project Structure

```text
VERITY_ALISA_AI/
├── AGENTS.md
├── active/  # legacy placeholder; use prompts/active/
├── README.md
├── CODEX_BOOTSTRAP_AND_EXECUTE.md
├── .gitignore
├── docs/
├── prompts/
│   ├── queue/
│   ├── active/
│   ├── old/
│   └── assets/
├── src/
│   └── 1c/
├── assets/
│   ├── generated/
│   └── reference/
├── tools/
├── reports/
└── old/
```

Only native 1C configuration project files and BSL belong under `src/1c/`. Markdown specs, prompt documents and image assets remain in their dedicated folders. Keep generated AI assets under `assets/generated/` with manifest provenance. Never commit secrets, provider API keys, production data, exports containing customer information or local environment dumps.



