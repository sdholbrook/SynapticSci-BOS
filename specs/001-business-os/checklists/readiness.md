# Readiness Checklist: Business Operating System (Business‑OS)

**Purpose**: Validate that requirements are complete, clear, consistent, and measurably testable for implementation planning—especially for test strategy, security/privacy posture, and onboarding UX.
**Created**: 2026-01-15
**Feature**: [spec.md](../spec.md)

**Note**: This checklist tests the *requirements writing* ("unit tests for English"), not the implementation.

## Requirement Completeness

- [ ] CHK001 Are acceptance-test artifacts defined for every P1 story (US1–US5), including what evidence must be captured? [Completeness, Spec §User Stories & Testing]
- [ ] CHK002 Are acceptance-test artifacts defined for every P2/P3 story (US6–US9), or is intentional deferral explicitly stated? [Completeness, Spec §User Stories & Testing]
- [ ] CHK003 Are requirements defined for the "Context Bundle" structure and minimum contents beyond entity-level description (e.g., where it lives, versioning, and lifecycle)? [Completeness, Spec §FR-005]
- [ ] CHK004 Are requirements defined for how owners/reviewers are identified (person vs role, naming convention, lookup source), so metadata is consistent? [Gap, Spec §FR-002, Spec §FR-009]
- [ ] CHK005 Are requirements defined for artifact taxonomy coverage (Policy/Workflow/SOP/Runbook/Template/Decision Record) and whether each type has mandatory sections? [Gap, Spec §FR-011, Spec §Key Entities]
- [ ] CHK006 Are requirements defined for required metadata fields for each artifact type (including Decision Records) and whether any fields are optional by type? [Completeness, Spec §Key Entities]
- [ ] CHK007 Are requirements defined for what constitutes an "authoritative artifact" versus "draft" beyond `status` (e.g., publication channel, visibility, governance body)? [Gap, Spec §FR-009]

## Requirement Clarity

- [ ] CHK008 Is “searchable QA interface” defined in requirements with a clear boundary between MVP (Markdown-first) and any future runtime (so FR-003 isn’t ambiguous)? [Ambiguity, Spec §FR-003, Spec §FR-013]
- [ ] CHK009 Is “ingest and index records from configurable data sources” defined with minimal required source types, metadata, and provenance rules (even if connectors are deferred)? [Clarity, Spec §FR-001]
- [ ] CHK010 Is “normalize and tag ingested content” defined with a clear metadata schema and how missing fields are handled (prompting/assignment) without relying on implementation specifics? [Clarity, Spec §FR-002]
- [ ] CHK011 Is “Restricted store” defined with clear operational requirements (allowed forms: separate repo vs controlled folder; access request/grant expectations; minimum auditability)? [Clarity, Spec §FR-008a, Spec §Clarifications Q5]
- [ ] CHK012 Is “redaction markers” defined (required syntax/format, required placement, and what constitutes a redaction decision) so exports are consistent? [Gap, Spec §FR-008]
- [ ] CHK013 Is “decision superseding” defined as a requirement with explicit relationship semantics and discoverability expectations (beyond examples)? [Clarity, Spec §User Story 5, Spec §Key Entities]
- [ ] CHK014 Is “health and data freshness indicators” defined with minimum indicator set and thresholds (e.g., time window), or explicitly deferred? [Ambiguity, Spec §FR-010, Spec §SC-006]

## Requirement Consistency

- [ ] CHK015 Are precedence rules stated consistently across User Story 1 edge case and FR-003a (including what “explicitly superseding” means)? [Consistency, Spec §User Story 1, Spec §FR-003a]
- [ ] CHK016 Are approval requirements consistent between FR-009 and the data model’s “status=current requires approvals” concept (Owner + 1 reviewer) without conflicting exceptions? [Consistency, Spec §FR-009]
- [ ] CHK017 Are retention requirements consistent between FR-007, assumptions, and any export/bundle requirements (3-year default, per-artifact override, and reporting)? [Consistency, Spec §FR-007, Spec §Clarifications Q1]
- [ ] CHK018 Are privacy posture statements consistent: “no PII in export unless approved” vs “restricted artifacts excluded by default” vs “redacted summaries included”? [Consistency, Spec §FR-006, Spec §FR-008, Spec §FR-008a]

## Acceptance Criteria Quality (Measurability)

- [ ] CHK019 Do all P1 user stories have measurable PASS/FAIL criteria that do not rely on subjective judgment (e.g., what counts as “clear answer” and “assumptions made”)? [Acceptance Criteria, Spec §User Story 1]
- [ ] CHK020 For US1’s 50-question set, are coverage requirements specified (functions to cover, difficulty mix, conflict/staleness cases, and definition of a valid citation)? [Clarity, Spec §User Story 1]
- [ ] CHK021 For US2’s 25 examples, are input classes specified (notes vs transcripts vs email) and what “acceptable draft” means (required placeholders, routing evidence)? [Clarity, Spec §User Story 2]
- [ ] CHK022 For US3, is “complete change cycle” defined with explicit required artifacts (proposal format, review record, decision record, change summary) so a reviewer can grade completeness? [Clarity, Spec §User Story 3]
- [ ] CHK023 For US4, is the sampling method and pass threshold specified (e.g., 100 artifacts, what counts as compliant, and how overdue is determined)? [Clarity, Spec §User Story 4]
- [ ] CHK024 For US5, is the definition of “recent decisions” and pass criteria specified (what qualifies as “major decision”, required evidence linkage)? [Clarity, Spec §User Story 5]
- [ ] CHK025 Are Success Criteria definitions operationally unambiguous (e.g., how to measure “system answers”, “targeted topics”, and “citation”) given the doc-first MVP? [Ambiguity, Spec §SC-001, Spec §SC-007]

## Scenario Coverage

- [ ] CHK026 Do P1 stories cover primary + exception + recovery scenarios with explicit requirement statements, not only narrative (e.g., rollback and emergency exception in US3)? [Coverage, Spec §User Story 3]
- [ ] CHK027 Are conflict scenarios covered consistently across US1 and FR-003a, including routing/ownership responsibility for resolution? [Coverage, Spec §User Story 1, Spec §FR-003a]
- [ ] CHK028 Are restricted-content scenarios covered end-to-end (capture → storage → linking → export → audit access), including explicit exclusions and approvals? [Coverage, Spec §User Story 2, Spec §User Story 8, Spec §FR-008a]
- [ ] CHK029 Are rename/move scenarios covered with explicit continuity requirements (redirects, link updates, stable identifiers) to prevent link rot? [Gap, Spec §User Story 6]

## Edge Case Coverage

- [ ] CHK030 Are “duplicate knowledge” behaviors specified in a requirements-friendly way (how similarity is determined, expected outcomes, and traceability), or is this intentionally deferred? [Ambiguity, Spec §User Story 2]
- [ ] CHK031 Are “no authoritative answer exists” behaviors specified with explicit wording requirements and what artifact is proposed (policy/workflow/decision) to close the gap? [Clarity, Spec §User Story 1]
- [ ] CHK032 Are “stale artifact” behaviors specified with explicit staleness thresholds and required warnings? [Gap, Spec §User Story 1, Spec §User Story 4]
- [ ] CHK033 Are “owner unknown” behaviors specified with clear routing rules and governance responsibilities? [Clarity, Spec §User Story 4]

## Non-Functional Requirements

- [ ] CHK034 Are portability requirements measurable (export/import bundle format, compatibility assumptions, and setup-time measurement method)? [Measurability, Spec §FR-014, Spec §SC-008]
- [ ] CHK035 Are deployability requirements measurable for the doc-first MVP (what “run locally using only skills + markdown repo” entails)? [Measurability, Spec §SC-007]
- [ ] CHK036 Are privacy requirements measurable (what counts as PII/customer-specific detail, approval criteria, and audit evidence)? [Measurability, Spec §FR-008]
- [ ] CHK037 Are audit log requirements bounded (minimum events, required fields, and what “all guidance or query results” means in doc-first mode)? [Clarity, Spec §FR-007]

## Dependencies & Assumptions

- [ ] CHK038 Are dependencies for approvals (who is a reviewer, how designation happens, and whether it is per artifact/role/team) explicitly defined? [Assumption, Spec §Clarifications Q3, Spec §FR-009]
- [ ] CHK039 Are assumptions about data connectors and ingestion explicitly separated into MVP vs future phases, so FR-001/FR-010/SC-006 aren’t mis-scoped? [Assumption, Spec §FR-001, Spec §FR-010, Spec §Assumptions]
- [ ] CHK040 Are “internal-only distribution” assumptions carried through to bundle/export requirements (audience, allowed sharing channels, and default exclusions)? [Consistency, Spec §Clarifications Q2, Spec §FR-006]

## Notes

- Mark items `[x]` only when the *requirements text* unambiguously satisfies the check.
- Use `[Gap]`, `[Ambiguity]`, `[Conflict]`, and `[Assumption]` tags to drive spec edits.
