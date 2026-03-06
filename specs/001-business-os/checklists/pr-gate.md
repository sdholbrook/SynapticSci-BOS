# PR Gate Checklist: Business Operating System (Business‑OS)

**Purpose**: Reviewer gate to validate the requirements are complete, unambiguous, consistent, and objectively testable before implementation work is merged.
**Created**: 2026-01-15
**Feature**: [spec.md](../spec.md)

**Note**: This checklist tests the *requirements writing*, not the implementation.

## Requirement Completeness

- [ ] CHK001 Are all P1 user stories (US1–US5) backed by independent tests with explicit required evidence (citations/links/assumptions/approvals)? [Completeness, Spec §User Stories & Testing]
- [ ] CHK002 Are all P2/P3 user stories (US6–US9) either fully test-specified or explicitly deferred with boundaries (what is NOT required yet)? [Completeness, Spec §User Stories & Testing]
- [ ] CHK003 Are required OS artifact types explicitly enumerated (Policy/Workflow/SOP/Runbook/Template/Decision Record/Context Bundle/Productization Bundle) with required metadata and required sections? [Gap, Spec §FR-011, Spec §Key Entities]
- [ ] CHK004 Are minimum required roles and responsibilities defined (Owner/Reviewer/Editor/Consumer) and consistently referenced across governance requirements? [Gap, Spec §Key Entities, Spec §FR-009]
- [ ] CHK005 Are approval requirements fully defined (designation of reviewers, evidence of approval, what counts as approval) for publishing `status=current`? [Gap, Spec §Clarifications Q3, Spec §FR-009]
- [ ] CHK006 Are audit logging requirements bounded with a defined minimum event set and required fields (so “all guidance or query results” is not open-ended)? [Gap, Spec §FR-007]
- [ ] CHK007 Are bundle/export requirements fully defined (bundle content types, required manifests, and required reports: redaction + retention summary + Productization Assessment)? [Completeness, Spec §FR-006, Spec §FR-014]

## Requirement Clarity

- [ ] CHK008 Is FR-001 implementable in doc-first MVP terms (minimum ingest/index behaviors, provenance requirements, and what constitutes a “data source” snapshot)? [Ambiguity, Spec §FR-001]
- [ ] CHK009 Is FR-003 implementable in doc-first MVP terms (what “searchable QA interface” means without a heavy server; what inputs/outputs and citation rules are required)? [Ambiguity, Spec §FR-003, Spec §FR-013]
- [ ] CHK010 Is FR-010 implementable in doc-first MVP terms (minimum indicators, freshness definition, and threshold semantics)? [Ambiguity, Spec §FR-010, Spec §SC-006]
- [ ] CHK011 Are “citations” defined as a requirement (allowed citation forms, minimum count, and how to cite decisions vs artifacts)? [Gap, Spec §User Story 1, Spec §FR-003]
- [ ] CHK012 Is “conflict routing” defined (who owns resolution, required escalation path, and required documentation output) beyond “route for resolution”? [Gap, Spec §FR-003a]
- [ ] CHK013 Is “restricted content” defined (minimum classification scheme, what qualifies as Restricted, and how to avoid propagating sensitive content)? [Clarity, Spec §FR-008, Spec §FR-008a]

## Requirement Consistency

- [ ] CHK014 Are precedence rules consistent everywhere they appear (US1 edge case, FR-003a, clarifications) and do they define “explicitly superseding” unambiguously? [Consistency, Spec §User Story 1, Spec §FR-003a, Spec §Clarifications Q4]
- [ ] CHK015 Are retention defaults and overrides consistent across FR-007, assumptions, and any export reporting requirements? [Consistency, Spec §FR-007, Spec §Clarifications Q1]
- [ ] CHK016 Is the “doc-first MVP” constraint consistent with FR-001/FR-003/FR-010 and success criteria measurement language? [Consistency, Spec §FR-013, Spec §SC-007]

## Acceptance Criteria Quality

- [ ] CHK017 For US1, are the 50 questions dataset requirements specified (coverage, inclusion of conflict/stale/no-answer cases, and grading rubric)? [Clarity, Spec §User Story 1]
- [ ] CHK018 For US2, is “acceptable draft artifact” objectively defined (required placeholders, required routing evidence, and restricted-data handling expectations)? [Clarity, Spec §User Story 2]
- [ ] CHK019 For US3, are rollback and emergency exception requirements objectively defined (required records, expiry, and follow-up requirements)? [Clarity, Spec §User Story 3]
- [ ] CHK020 For US4, are staleness thresholds and “overdue” definitions specified (cadence, tolerance window, and how warnings must be expressed)? [Gap, Spec §User Story 4]
- [ ] CHK021 For US5, are decision record minimum fields and evidence linkage requirements objectively defined (what counts as evidence and minimum count)? [Clarity, Spec §User Story 5]

## Scenario Coverage

- [ ] CHK022 Are exception flows specified as requirements (conflicts, no authoritative answer, stale artifacts, restricted artifacts, duplicate knowledge, rename/move)? [Coverage, Spec §User Stories & Testing]
- [ ] CHK023 Are recovery flows specified as requirements wherever state changes occur (rollback, supersede, deprecate, access request/grant)? [Coverage, Spec §User Story 3, Spec §FR-007]

## Security, Privacy, and Restricted Store (Concrete Minimum)

- [ ] CHK024 Is the restricted store defined with a concrete minimum requirement (separate git repository) and any allowed alternates explicitly spelled out with equivalent controls? [Gap, Spec §Clarifications Q5, Spec §FR-008a]
- [ ] CHK025 Are the required behaviors for restricted artifacts fully specified (authoritative copy location, redacted summary requirements, and reference format)? [Clarity, Spec §FR-008a]
- [ ] CHK026 Are export rules measurable: default exclusion of Restricted artifacts, explicit approval override, and required evidence of approval in bundle artifacts? [Measurability, Spec §FR-006, Spec §FR-008]

## Non-Functional Requirements (Measurable)

- [ ] CHK027 Are portability requirements measurable and testable (bundle format, import expectations, and setup-time measurement method)? [Measurability, Spec §FR-014, Spec §SC-008]
- [ ] CHK028 Are deployability requirements measurable for doc-first MVP (what must run locally; what constitutes “skills”; what artifacts are required)? [Measurability, Spec §SC-007]

## Traceability

- [ ] CHK029 Is there an explicit traceability mapping requirement from acceptance tests to FRs/CCs (e.g., ID referencing scheme)? [Gap, Spec §Constitution Compliance, Spec §Traceability note]
- [ ] CHK030 Are Decision Records required whenever governed areas change, and is the set of governed areas enumerated or referenced (pricing/support/delivery/contracts)? [Clarity, Spec §CC-003]

## Notes

- Mark items `[x]` only when the requirements text unambiguously satisfies the check.
- For any unchecked item, open a PR comment describing the missing or ambiguous requirement and the exact spec section to update.
