---
title: "Business Operating System (Business‑OS) Data Model"
type: data-model
owner: TODO_OWNER
status: draft
last_reviewed: 1970-01-01
scope: business-os
---

# Data Model: Business Operating System (Business‑OS)

**Feature**: [spec.md](spec.md)  
**Plan**: [plan.md](plan.md)  
**Date**: 2026-01-14

This data model defines the canonical entities implied by the spec and the minimum validation rules needed to keep the OS durable, auditable, and portable.

## Entity: Artifact

**Description**: A single OS document (Policy, Workflow, SOP, Runbook, Template) persisted as Markdown with required frontmatter.

**Required fields (frontmatter)**
- `title`: string
- `type`: enum: `policy | workflow | sop | runbook | template`
- `owner`: string (person or role)
- `status`: enum: `draft | current | deprecated`
- `last_reviewed`: ISO date (`YYYY-MM-DD`)
- `review_cadence_days`: integer (>= 1)
- `scope`: string (teams/products/customers affected)
- `tags`: string[]
- `decision_links`: string[] (relative paths or stable identifiers)
- `access`: enum: `public | internal | restricted`
- `retention`: object
  - `default_years`: integer (defaults to 3)
  - `override_years`: integer? (optional)

**Optional fields**
- `supersedes`: string[] (paths/IDs)
- `superseded_by`: string? (path/ID)
- `related_artifacts`: string[]
- `effective_date`: ISO date?

**Validation rules**
- `owner`, `last_reviewed`, `status`, `scope` MUST exist for all artifacts.
- `status=current` requires: `owner` + at least one reviewer approval recorded (see AuditLogEntry).
- `access=restricted` requires: authoritative version lives in Restricted Store; main OS repo contains a redacted summary + link/reference.

**State transitions**
- `draft -> current` requires approvals (Owner + 1 reviewer).
- `current -> deprecated` requires an explicit replacement link or rationale in the artifact body.

## Entity: DecisionRecord

**Description**: A durable decision artifact that records context, options, decision, rationale, evidence, and follow-ups.

**Required fields**
- `id`: string (stable)
- `title`: string
- `date`: ISO date
- `status`: enum: `proposed | approved | superseded`
- `owner`: string
- `context`: string
- `options_considered`: list
- `decision`: string
- `rationale`: string
- `evidence_links`: string[]
- `impacted_artifacts`: string[]
- `follow_ups`: list of { `owner`, `due_date`, `description` }

**Relationships**
- A DecisionRecord MAY supersede a prior DecisionRecord.
- A DecisionRecord SHOULD be linked from every impacted Artifact.

**Validation rules**
- If a DecisionRecord is `approved`, it MUST list at least one impacted artifact.
- Superseding MUST be explicit via `supersedes`/`superseded_by` relationship.

## Entity: ContextBundle

**Description**: A package of canonical examples, approved phrasing, and links used to ground operational guidance.

**Required fields**
- `id`: string
- `title`: string
- `owner`: string
- `last_reviewed`: ISO date
- `scope`: string
- `canonical_description`: string
- `examples`: list of { `input`, `expected_output`, `notes`? }
- `approved_phrasing`: string[]
- `referent_links`: string[] (links to OS artifacts/Decision Records)
- `redaction_notes`: string
- `access`: enum: `public | internal | restricted`

**Validation rules**
- Must include 3–5 examples.
- Must include referent links.

## Entity: SkillDescriptor

**Description**: A description of a capability (manual workflow or runnable manifest) that acts on artifacts and bundles.

**Required fields**
- `name`: string
- `purpose`: string
- `inputs`: list of { `name`, `type`, `required` }
- `outputs`: list of { `name`, `type` }
- `uses_context`: string[] (ContextBundle IDs or links)
- `produces`: string[] (Artifact types it can draft/modify)
- `audit_events`: string[] (what gets logged)

**Validation rules**
- Any skill that publishes `status=current` MUST enforce approval rules.

## Entity: ProductizationBundle

**Description**: A distributable package containing selected redacted artifacts plus an assessment.

**Required fields**
- `bundle_id`: string
- `audience`: enum: `internal_only`
- `customer_engagement`: string? (optional label)
- `included_artifacts`: string[] (paths)
- `included_context_bundles`: string[]
- `excluded_restricted_references`: string[] (what was excluded + why)
- `redaction_report`: string (summary)
- `productization_assessment`: string (configurability, licensing, maintenance)

**Validation rules**
- Restricted artifacts are excluded by default; include only redacted summaries + references unless explicitly approved.

## Entity: AuditLogEntry

**Description**: An immutable record of key actions affecting artifacts, bundles, and decisions.

**Required fields**
- `timestamp`: ISO date-time
- `actor`: string
- `action`: enum: `create | update | review | approve | publish | deprecate | export | access_request | access_grant`
- `target`: { `type`, `id_or_path` }
- `retention_years`: integer (default 3; may be overridden per artifact)
- `notes`: string?

**Validation rules**
- Publishing a `current` artifact requires both approvals to be logged.
- Access to restricted artifacts should generate `access_request`/`access_grant` events.

## Relationships Overview

- Artifact ↔ DecisionRecord: many-to-many via `decision_links` and `impacted_artifacts`.
- Artifact ↔ ContextBundle: many-to-many via `referent_links`.
- ProductizationBundle includes many Artifacts and ContextBundles.
- Restricted Store contains authoritative copies of `access=restricted` artifacts; main store contains redacted summaries.
