# Acceptance Test: US2 — Convert Informal Inputs to Artifacts (P1)

**Purpose**: Verify the Create-Artifact flow produces acceptable drafts from informal inputs.

## Requirements
- Dataset: 25 example informal inputs (file: `tests/acceptance/datasets/us2_examples.json`) — **TODO: provide examples**

## Test checklist
- [ ] For each example, confirm a draft artifact is created with required frontmatter placeholders and routed to the proposed owner.
- [ ] Confirm drafts missing required fields are marked incomplete and cannot be published as `status:current`.

## Run
- pwsh .\tests\acceptance\scripts\verify_create_artifact.ps1
