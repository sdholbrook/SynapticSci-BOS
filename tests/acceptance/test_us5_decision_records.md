# Acceptance Test: US5 — Decision Records (P1)

**Purpose**: Verify Decision Records are created with required fields and linked from impacted artifacts.

## Test checklist
- [ ] Verify each selected decision has: title, date, status, owner, context, options_considered, decision, rationale, evidence_links, impacted_artifacts.
- [ ] Verify supersede relationships are explicit when applicable.

## Run
- pwsh .\tests\acceptance\scripts\verify_decision_records.ps1
