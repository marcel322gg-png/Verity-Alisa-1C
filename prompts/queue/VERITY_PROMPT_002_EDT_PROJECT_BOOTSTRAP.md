# VERITY PROMPT 002 — Native 1C:EDT Project Bootstrap

**Phase:** 1 | **Reasoning:** High | **Scope:** create the minimum native 1C configuration project.

Read `AGENTS.md`, `reports/PROJECT_STATE.md`, `reports/ENVIRONMENT_REPORT.md`, `docs/ARCHITECTURE.md`, `docs/TECHNICAL_SPEC.md`, and the approved B2B tenant architecture decision.

Use only the verified 1C:EDT version and its documented project workflow. Create a native configuration project for VERITY ALISA AI under `src/1c/`, preserving the B2B SaaS domain model and the strict 1C-only runtime boundary. Do not create application metadata beyond the minimum configuration skeleton and managed application entry required by the verified template. Keep project metadata/source in version control.

Before writing, inspect the current repository and produce a short plan. Preserve all existing source. Do not install or upgrade software. Do not use web frameworks, embedded HTML/JS, non-1C application code, or a second backend. Do not build, test, run a database upgrade, or launch a client unless the user explicitly authorizes it. If the installed EDT cannot create a valid project in the available environment, report the exact blocker instead of fabricating files.

Update `reports/PROJECT_STATE.md`, document the exact EDT version/template and manual open steps, and stop. Do not start Prompt 003.
