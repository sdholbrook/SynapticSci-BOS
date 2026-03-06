# Acceptance Tests: Business Operating System (Business‑OS)

Purpose: Describe the test-first acceptance test workflow for the Business‑OS.

Principles:
- Tests are authored before implementation (TEST-FIRST). Acceptance test files go under `tests/acceptance/*.md`.
- Each test should be runnable via its companion script in `tests/acceptance/scripts/*.ps1`.
- Tests MUST have explicit PASS/FAIL criteria and any required datasets referenced.

How to run a test (example):
- pwsh -NoProfile -ExecutionPolicy Bypass -File .\tests\acceptance\scripts\verify_grounded_answers.ps1

CI: Configure CI to fail the build if any acceptance verify script exits non-zero.
