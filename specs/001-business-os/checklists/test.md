# Test Checklist: Business Operating System (Business‑OS)

**Purpose**: Ensure acceptance tests and test-first practices for all mandatory user stories and functional requirements.
**Created**: 2026-01-15
**Feature**: [spec.md](../spec.md)

## Acceptance Test Authoring
- [ ] CHK-T001 Author `tests/acceptance/test_us1_grounded_answers.md` (50 questions dataset)
- [ ] CHK-T002 Author `tests/acceptance/test_us2_create_artifact.md` (25 informal inputs)
- [ ] CHK-T003 Author `tests/acceptance/test_us3_review_and_ratify.md` (complete review scenario)
- [ ] CHK-T004 Author acceptance tests for US4–US9 (`test_us4_artifact_health.md`, `test_us5_decision_records.md`, `test_us6_crosslinking.md`, `test_us7_onboarding.md`, `test_us8_audit_traces.md`, `test_us9_gap_detection.md`)

## Test Execution & CI
- [ ] CHK-T005 Add PowerShell scripts to run acceptance tests locally and in CI (`tests/acceptance/scripts/*.ps1`)
- [ ] CHK-T006 Ensure every acceptance test is runnable and has clear PASS/FAIL criteria
- [ ] CHK-T007 Configure CI to fail if any acceptance tests fail
- [ ] CHK-T008 Ensure unit tests exist for helper scripts and frontmatter validators

## Test-First Practices
- [ ] CHK-T009 Ensure tests for a story are committed and failing before implementation commits are merged (TDD enforcement)
- [ ] CHK-T010 Document test-first workflow in `tests/acceptance/README.md`

## Notes
- Mark items `[x]` only when clearly completed and verified.
- Link tests to related tasks in `tasks.md`.
