# Acceptance Test: US3 — Propose, Review, Ratify (P1)

**Purpose**: Verify the proposal → review → ratify cycle and change recording with Decision Records.

## Test checklist
- [ ] Execute a full change cycle: proposal, collect review input, record approval (Owner + 1 reviewer), publish new version, link Decision Record.
- [ ] Verify rollback and emergency exception flows are captured as Decision Records and tracked.

## Run
- pwsh .\tests\acceptance\scripts\verify_review_flow.ps1
