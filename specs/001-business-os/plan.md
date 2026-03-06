---
title: "Business Operating System (Business‑OS) Plan"
type: plan
owner: TODO_OWNER
status: draft
last_reviewed: 1970-01-01
scope: business-os
---

# Implementation Plan: Business Operating System (Business‑OS)

**Branch**: `001-business-os` | **Date**: 2026-01-14 | **Spec**: [spec.md](spec.md)
**Input**: Feature specification from `specs/001-business-os/spec.md`

## Summary

Deliver a **Markdown-first Business Operating System** that makes operational knowledge durable, discoverable, and auditable.

Key outcomes:
- Clear, testable governance model (ownership, review cadence, approval rules, conflict precedence).
- Defined artifact formats (frontmatter + required sections) for Policies/Workflows/Runbooks/Templates/Decision Records.
- Defined packaging rules for internal-only distribution (SynapticSci employees + specific customers per engagement).
- Privacy posture: Restricted content lives in a separate restricted store and is referenced via redacted summaries.

## Technical Context

**Language/Version**: Documentation-first (Markdown + frontmatter). Optional automation via PowerShell 7+ (already used by `.specify/scripts`).

**Primary Dependencies**:
- Git (versioned artifacts, review workflows)
- Speckit/Specify scripts under `.specify/scripts/powershell/*` (plan/tasks scaffolding)

**Storage**:
- Main OS repository: Markdown artifacts in git
- Restricted store: separate repo or controlled location for Restricted artifacts (linked via redacted summaries)

**Testing**:
- Spec acceptance tests executed as checklist-based validations against repository artifacts
- Optional: lightweight validation scripts (frontmatter checks, link integrity) to be planned in Phase 2

**Target Platform**: Cross-platform local workflows (Windows/macOS/Linux) + git hosting (CI optional)

**Project Type**: Documentation-first system (no heavy centralized server in MVP)

**Performance Goals**: N/A for Phase 0/1 (document standards + contracts). Any future “search/QA” performance targets will be defined when an execution runtime is chosen.

**Constraints**:
- Tool-agnostic, Markdown-first, Skills-friendly
- No monolithic server required for core flows
- Restricted content must be separable and excluded by default from bundles

**Scale/Scope**:
- 100s–1000s of artifacts over time, versioned in git
- Multiple roles (Owner/Reviewer/Editor/Consumer)

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

- **Ownership**: PASS (artifact metadata requirements defined in spec; Owner + Last reviewed required).
- **Artifact Completeness**: PASS (artifact taxonomy and minimum standards defined).
- **Decision Capture**: PASS (Decision Records required; approval and superseding relationships defined).
- **Context Grounding**: PASS (`Context` bundle requirement defined; acceptance scenarios require links + assumptions).
- **Productization Readiness**: PASS (internal-only distribution model defined; Productization Bundle requirements defined).
- **Privacy & Compliance**: PASS (Restricted store posture defined; redaction + export exclusions defined).

Links:
- Constitution: [.specify/memory/constitution.md](../../.specify/memory/constitution.md)
- Feature Spec: [spec.md](spec.md)

## Project Structure

### Documentation (this feature)

```text
specs/001-business-os/
├── plan.md
├── research.md
├── data-model.md
├── quickstart.md
├── contracts/
└── tasks.md
```

### Source Code

No new application source code is required for Phase 0/1. Phase 2 may add lightweight validation and scaffolding scripts if needed.

**Structure Decision**: Documentation-first only (Phase 0/1). Any runtime implementation (index/search/QA) is explicitly deferred.

## Phase Plan

### Phase 0 — Outline & Research (outputs: `research.md`)

Goals:
- Convert key spec choices into explicit, shareable decisions with rationale and alternatives.
- Define what “tool-agnostic” means in practice for this BOS (interfaces are file formats + workflows).

Deliverables:
- Decision summary for:
  - Internal-only distribution model (employees + specific customers per engagement)
  - Authoritative publication approval (Owner + 1 reviewer)
  - Conflict precedence (Policy > superseding Decision Record > Workflow > Runbook > Template)
  - Restricted store posture + export exclusions by default

### Phase 1 — Design & Contracts (outputs: `data-model.md`, `contracts/*`, `quickstart.md`)

Goals:
- Define the data model and validation rules for OS artifacts.
- Define the contracts (schemas/requirements) for:
  - Artifact frontmatter + minimum sections
  - Decision Record structure + superseding rules
  - Context bundle structure
  - Skill descriptor structure
  - Productization Bundle manifest rules
- Provide contributor quickstart that operationalizes the governance model.

Re-check Constitution gates after Phase 1 and ensure all contracts enforce:
- Ownership metadata
- Review cadence
- Approval model for “Current”
- Restricted store posture

### Phase 2 — Implementation Planning (output: `tasks.md` via `/speckit.tasks`)

Planned work items (high-level):
- Add a lightweight validator that checks artifact frontmatter presence and link integrity.
- Add scaffolding helpers to create new artifacts from templates with required metadata.
- Add bundle export rules that exclude Restricted artifacts by default and include redacted summaries + references.

## Complexity Tracking

No Constitution violations are required for this plan.
