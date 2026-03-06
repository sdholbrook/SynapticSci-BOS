# Acceptance Test: US4 — Artifact Health & Ownership (P1)

**Purpose**: Verify every artifact has Owner, Status, Last reviewed and overdue artifacts are flagged.

## Test checklist
- [ ] Sample 100 artifacts (or all artifacts if fewer than 100) and verify `owner`, `status`, and `last_reviewed` present.
- [ ] Verify overdue artifacts are flagged when `last_reviewed` + `review_cadence_days` < today.

## Run
- pwsh .\tests\acceptance\scripts\verify_artifact_health.ps1
