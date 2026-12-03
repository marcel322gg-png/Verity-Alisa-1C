# Project Operations and Professional Engineering Workflow

## Branching and change management

- Use Git from the start. Keep `main` stable. Create one short-lived branch per phase or coherent feature when collaboration requires it.
- Do not commit generated personal data, keys, local infobases, export dumps, logs, or binary installer files.
- Each change should map to one active prompt and one documented acceptance gate.
- Keep architecture decisions in `docs/DECISIONS.md`; do not silently change approved boundaries.
- Use semantic versioning for tagged configuration releases after a release process exists.

## Coding workflow

1. Read the active prompt and only its referenced docs.
2. Inspect the relevant 1C metadata and module before editing.
3. Write a short implementation plan and list affected objects.
4. Make the smallest change that meets the prompt.
5. Review the diff for secrets, rights, provider-specific leakage, duplicated logic and unsupported APIs.
6. Update concise documentation and `reports/PROJECT_STATE.md`.
7. Provide manual verification steps. Do not run tests/builds unless the user explicitly authorizes them.

## 1C source discipline

- The authoritative source is the 1C:EDT project/configuration source, not an opaque runtime infobase or a binary `.cf` copied from an unknown source.
- Confirm exact 1C/EDT versions before using any metadata feature or CLI option.
- Keep BSL modules small, server/client boundaries explicit and exported procedures minimal.
- Use common modules to separate provider transport, conversation domain, usage accounting and UI event handlers.
- Avoid duplicating provider logic in forms.
- Document any platform-version-specific workaround.

## Documentation discipline

- Product docs describe stable intent. Prompts describe one bounded task. Reports describe what actually happened. Do not blend these.
- Update docs only when behavior or decisions change.
- Mark unverified facts as `Unknown` or `Requires verification`.
- Keep exact command evidence short and redact private paths/user names when sharing reports.

## Release and operations discipline

- No public release before Terms and Privacy placeholders are completed and reviewed.
- No public API before key lifecycle, rate limits, quotas, abuse response and tenant authorization exist.
- No billing before price sources, refund/cancellation behavior and support procedures are confirmed.
- No production rollout before backup/restore, rollback, monitoring and incident response are ready.
