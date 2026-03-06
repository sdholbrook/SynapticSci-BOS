---
title: "Tasks: Business Operating System (Business‑OS)"
type: tasks
owner: TODO_OWNER
status: draft
last_reviewed: 1970-01-01
scope: business-os
description: "Tasks for Business Operating System (Business‑OS) feature"
---

# Tasks: Business Operating System (Business‑OS)

**Input**: `plan.md`, `spec.md`, `quickstart.md`, `data-model.md`, `contracts/`
**Generated**: 2026-01-15

## Organization & Conventions

Format: `[ID] [P?] [Story] Brief description — files/targets`
- **[P]**: Can run in parallel (different files, no dependencies)
- **[Story]**: Maps to user story from `spec.md` (e.g., US1, US2...)
- Tests marked as **TEST-FIRST** must be written and verified to FAIL before implementation (TDD / test-first mandate)

---

## Phase: Setup (Shared Infrastructure)

Purpose: Initialize repo scaffolding, ownership, and project-level artifacts required before any feature work begins.

- [ ] T001 [P] [Setup] Create feature folder structure and README — `specs/001-business-os/` (add `checklists/`, `contracts/`, `tests/acceptance/`) 
- [ ] T002 [P] [Setup] Assign document Owners and set review cadence in frontmatter for existing artifacts (`specs/001-business-os/*.md` and `specs/001-business-os/contracts/*`) — update files in place
- [ ] T003 [P] [Setup] Add `CONSTITUTION_CHECK.md` and link `.specify/memory/constitution.md` — `specs/001-business-os/CONSTITUTION_CHECK.md` (Checkpoint: pass constitution gates for Phase 0/1)
- [ ] T004 [P] [Setup] Add speccit scaffolding scripts placeholder (PowerShell):
    - `.specify/scripts/powershell/validate-frontmatter.ps1` (frontmatter checks)
    - `.specify/scripts/powershell/scaffold-artifact.ps1` (template-based artifact creation)
    - `.specify/scripts/powershell/export-bundle.ps1` (Productization bundle export)
- [ ] T005 [Setup] Add `tests/acceptance/README.md` describing acceptance test process and how to run tests locally

**Checkpoint**: Setup complete → proceed to Tests phase

---

## Phase: Tests (Test-first / Acceptance)

Purpose: Define and implement the acceptance and contract tests that assert user stories and FRs. Tests are SPEC MANDATED (test-first). Many acceptance tests are checklist-based validations executed against repo artifacts.

- [ ] T010 [P] [US1-TEST] Create acceptance test harness and test definitions for "Grounded Answers" (US1) — `tests/acceptance/test_us1_grounded_answers.md` and `tests/acceptance/scripts/verify_grounded_answers.ps1` **TEST-FIRST** — (Dataset: 50 representative operational questions) 
- [ ] T011 [P] [US2-TEST] Create acceptance tests for "Convert informal inputs to draft artifacts" (US2) — `tests/acceptance/test_us2_create_artifact.md` and `tests/acceptance/scripts/verify_create_artifact.ps1` **TEST-FIRST** (25 examples)
- [ ] T012 [P] [US3-TEST] Create acceptance test for proposal/review/ratify cycle (US3) — `tests/acceptance/test_us3_review_and_ratify.md` and `tests/acceptance/scripts/verify_review_flow.ps1` **TEST-FIRST**
- [ ] T013 [P] [US4-TEST] Create artifact-health acceptance test (owner + last_reviewed enforcement) — `tests/acceptance/test_us4_artifact_health.md` **TEST-FIRST**
- [ ] T014 [P] [US5-TEST] Create Decision Record acceptance tests (structure & supersede relations) — `tests/acceptance/test_us5_decision_records.md` **TEST-FIRST**
- [ ] T015 [P] [US6-TEST] Create cross-linking acceptance tests (link discovery and bidirectional navigation) — `tests/acceptance/test_us6_crosslinking.md` **TEST-FIRST**
- [ ] T016 [P] [US7-TEST] Create onboarding / learning path acceptance tests (US7) — `tests/acceptance/test_us7_onboarding.md` **TEST-FIRST**
- [ ] T017 [P] [US8-TEST] Create audit/evidence acceptance tests (US8) — `tests/acceptance/test_us8_audit_traces.md` **TEST-FIRST**
- [ ] T018 [P] [US9-TEST] Create gap/detection acceptance tests for continuous improvement signals (US9) — `tests/acceptance/test_us9_gap_detection.md` **TEST-FIRST**

> Note: All acceptance tests are checklists/markdown-based and may be executed using the PowerShell scripts added in Setup (T004). Tests should be runnable locally and in CI.

---

## Phase: Core (Foundational / Implementation)

Purpose: Implement core artifacts, contracts, and lightweight validation tooling (Phase 1 & 2 items). This phase blocks user-story implementations that rely on tooling.

- [ ] T020 [P] [Core] Create `contracts/artifact-format.md` and `contracts/decision-record.md` (content refined from `spec.md`) — `specs/001-business-os/contracts/` (Files to author)
- [ ] T021 [P] [Core] Create `data-model.md` capturing Artifact frontmatter fields (Owner, Last reviewed, Status, Scope, Tags, Decision links, Retention) — `specs/001-business-os/data-model.md`
- [ ] T022 [Core] Implement frontmatter validator script and idempotent checker — `.specify/scripts/powershell/validate-frontmatter.ps1` (depends on T004)
- [ ] T023 [Core] Create scaffolding script to create new artifacts from templates and pre-populate metadata — `.specify/scripts/powershell/scaffold-artifact.ps1` (depends on T004)
- [ ] T024 [Core] Implement Validation & Export scaffolding for Productization Bundles (redaction rules, retention summary) — `.specify/scripts/powershell/export-bundle.ps1` (depends on T004, T020)
- [ ] T025 [Core] Add `specs/001-business-os/quickstart.md` improvements and operationalize guidelines (links to contracts & scripts) — `specs/001-business-os/quickstart.md`
- [ ] T026 [P] [Core] Create sample artifacts to seed repository for acceptance tests (Policies, Workflow, Runbook, Template, Decision Record) — `specs/001-business-os/samples/` (ensures tests have canonical targets)
- [ ] T027 [Core] Run Constitution Check and record results — `specs/001-business-os/CONSTITUTION_CHECK.md` (depends on T002)

**Checkpoint**: Core tooling & contracts in place — user-story implementation can begin

---

## Phase: Integration (User Stories Implementation & Integration)

Purpose: Implement user stories as independently testable units. Follow TDD: write small tests first, see them fail, implement until they pass, then run acceptance tests.

US1 — Grounded Answers (P1)
- [ ] T030 [US1-TEST] Write unit/integration tests that validate answers cite artifacts (`tests/unit/test_grounding.py` or `tests/acceptance/...`) — **TEST-FIRST** (depends on T010)
- [ ] T031 [P] [US1] Implement guidance surface rules (document-based citation strategy) — `specs/001-business-os/skills/grounding.md` or `.skills/manifest` & tests
- [ ] T032 [US1] Add acceptance scenario examples (50 Q/A pairs) — `tests/acceptance/us1_examples.md` (depends on T010, T026)

US2 — Convert informal inputs into artifacts (P1)
- [ ] T033 [US2-TEST] Create unit tests for Draft artifact creation flow — `tests/unit/test_draft_creation.py` **TEST-FIRST** (depends on T011)
- [ ] T034 [P] [US2] Implement `scaffold-artifact` operational flow and template wiring — `.specify/scripts/powershell/scaffold-artifact.ps1`, `specs/001-business-os/templates/`
- [ ] T035 [US2] Add examples of incomplete drafts and validation failures — `tests/acceptance/us2_examples.md`

US3 — Propose, Review, Ratify (P1)
- [ ] T036 [US3-TEST] Add tests to ensure review gating (Owner + 1 reviewer required) — `tests/acceptance/test_review_gate.md` **TEST-FIRST** (depends on T012)
- [ ] T037 [US3] Implement review gating guidance in `quickstart.md` and add a sample review log pattern — `specs/001-business-os/quickstart.md`
- [ ] T038 [US3] Add sample Decision Record flows (create → supersede → link updates) — `specs/001-business-os/samples/decision-records/`

US4 — Ownership, Review Cadence, Artifact Health (P1)
- [ ] T040 [US4] Implement artifact health checks & reminders (script) — `.specify/scripts/powershell/check-artifact-health.ps1` (depends on T022)
- [ ] T041 [US4-TEST] Acceptance test for artifact health enforcement — `tests/acceptance/test_us4_artifact_health.md` (depends on T013)

US5 — Decision Records as governance spine (P1)
- [ ] T042 [US5] Create Decision Record schema, examples, and tooling for supersede relations — `specs/001-business-os/contracts/decision-record.md`, sample records (depends on T020)
- [ ] T043 [US5-TEST] Tests verifying supersede relations are discoverable — `tests/acceptance/test_us5_decision_records.md`

US6 — Cross-linking & Discoverability (P2)
- [ ] T050 [P] [US6] Add link quality checks (frontmatter consistency & link resolution) — `.specify/scripts/powershell/validate-frontmatter.ps1` enhancements (depends on T022)
- [ ] T051 [US6-TEST] Cross-linking acceptance tests (depends on T015)

US7 — Onboarding & Learning Paths (P2)
- [ ] T060 [US7] Define onboarding generator (templates + checklist wiring) — `specs/001-business-os/onboarding/` (depends on T026)
- [ ] T061 [US7-TEST] Acceptance tests for onboarding completion flow — `tests/acceptance/test_us7_onboarding.md`

US8 — Audits & Evidence (P2)
- [ ] T070 [US8] Implement audit-log capture guidance and sample logs — `specs/001-business-os/audit/` and sample artifacts (depends on Core scripts)
- [ ] T071 [US8-TEST] Acceptance tests for reconstructable trail — `tests/acceptance/test_us8_audit_traces.md`

US9 — Continuous Improvement Signals (P3)
- [ ] T080 [US9] Implement gap-detection prototype (scripts + sample findings) — `.specify/scripts/powershell/detect-gaps.ps1`, `specs/001-business-os/metrics/`
- [ ] T081 [US9-TEST] Acceptance tests for gap detection accuracy — `tests/acceptance/test_us9_gap_detection.md`

---

## Phase: Polish & Cross-Cutting Concerns

Purpose: Final documentation, cleanup, security/hardening checks, user-facing polish, productization readiness.

- [ ] T900 [P] Documentation: update README, Quickstart, and all contract docs — `specs/001-business-os/README.md`, `specs/001-business-os/quickstart.md`
- [ ] T901 [P] Security & privacy checks: enforce redaction rules in export scripts and sample Productization Bundle — (See `checklists/security.md`) 
- [ ] T902 [P] Run all acceptance tests and validate they PASS — run `tests/acceptance/*` and fix regressions
- [ ] T903 [P] Finalize onboarding materials and UX checklists (`specs/001-business-os/checklists/ux.md`)
- [ ] T904 [P] Release: tag feature branch, produce a release checklist and Productization Assessment stub (`specs/001-business-os/productization_assessment.md`)

---

## Dependencies & Execution Order

- **Setup**: Start immediately (T001–T005) — many are [P]
- **Tests**: Acceptance tests (Phase: Tests) must be authored and run **before** implementation (TEST-FIRST). All acceptance tests are parallelizable per story.
- **Core**: Blocks story implementation (validate frontmatter, contracts, scaffold, export tooling)
- **Integration (User Stories)**: Implement stories after Core; follow TDD practices
- **Polish**: Run after stories are feature-complete and acceptance tests pass

### Parallelizable work
- Any task marked **[P]** is parallelizable
- Test authoring tasks (T010–T018) are [P] and can be done concurrently
- Sample artifact creation (T026) and contract drafting (T020) are [P]

---

## Files to Add / Modify (targets)
- `specs/001-business-os/tasks.md` (this file)
- `specs/001-business-os/contracts/*.md`
- `specs/001-business-os/data-model.md`
- `specs/001-business-os/quickstart.md` (updates)
- `specs/001-business-os/checklists/test.md`
- `specs/001-business-os/checklists/security.md`
- `specs/001-business-os/checklists/ux.md`
- `specs/001-business-os/samples/*` (seed artifacts)
- `.specify/scripts/powershell/*.ps1` (validators, scaffolds, export, health checks)
- `tests/acceptance/*.md` and `tests/acceptance/scripts/*.ps1`

---

## Notes & Assumptions
- Ambiguity: Implementation of "searchable QA interface" (FR-003) is deferred; MVP focuses on producing artifact contracts, scaffolding, and export tooling. A future Phase 3 may add a runtime/search implementation. 
- Assumption: Acceptance tests are primarily markdown-based checklists with helper scripts (PowerShell) to validate repository state — aligns with repo "Documentation-first" approach.
- Assumption: Restricted store integration is documented and example links are created; actual restricted store implementation (repo-level) may be out-of-scope for Phase 1 and deferred to Phase 2/3.
- TDD note: For every user-story task that includes "TEST-FIRST", the test must be committed and fail in CI before corresponding implementation commits are merged.

---

## Contacts
- Feature Owner(s): (to be filled in `specs/001-business-os/contracts/` frontmatter)
- Technical Lead(s): (to be assigned)

---

**END**
