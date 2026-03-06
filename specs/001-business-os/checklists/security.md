# Security & Privacy Checklist: Business Operating System (Business‑OS)

**Purpose**: Ensure Restricted content handling, redaction, retention, and productization export controls align with the spec.
**Created**: 2026-01-15
**Feature**: [spec.md](../spec.md)

## Restricted Content & Store
- [ ] CHK-S001 Document Restricted Store posture and link pattern in `specs/001-business-os/contracts/restricted-store.md`
- [ ] CHK-S002 Ensure sample redacted summary artifacts exist for Restricted items (`specs/001-business-os/samples/restricted-summary.md`)

## Redaction & Export
- [ ] CHK-S003 Implement or document automated redaction heuristics in `export-bundle.ps1` (placeholder) and note manual approval steps
- [ ] CHK-S004 Produce a redaction report template included with productization bundles (`specs/001-business-os/productization_assessment.md`)

## Retention & Audit
- [ ] CHK-S005 Ensure frontmatter retention metadata is defined and enforced in `data-model.md` (default: 3 years) 
- [ ] CHK-S006 Add tests for retention reporting in acceptance tests (US8 audit tests)

## Access Controls & Approvals
- [ ] CHK-S007 Document Owner + 1 Reviewer approval requirement for `status: current` (in `contracts/artifact-format.md`)
- [ ] CHK-S008 Add guidance for emergency exceptions and restricted access flows to `quickstart.md`

## Notes
- Do not mark items `[x]` unless implementation or legal sign-off is completed and evidence exists.
- Legal/Privacy consult required before productization of bundles containing customer data.
