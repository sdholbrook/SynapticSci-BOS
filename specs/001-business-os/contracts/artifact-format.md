---
title: "Contract: Artifact Format"
type: contract
owner: TODO_OWNER
status: draft
last_reviewed: 1970-01-01
scope: contracts
---

# Contract: Artifact Format (Markdown + Frontmatter)

**Feature**: [../spec.md](../spec.md)  
**Date**: 2026-01-14

This contract defines the minimum, tool-agnostic structure for OS Artifacts.

## Applies to

- Policy
- Workflow
- SOP
- Runbook
- Template

## Required Frontmatter

Frontmatter MUST be present at the top of the file.

Required keys:
- `title`
- `type` (`policy|workflow|sop|runbook|template`)
- `owner`
- `status` (`draft|current|deprecated`)
- `last_reviewed` (`YYYY-MM-DD`)
- `review_cadence_days`
- `scope`
- `tags` (list)
- `decision_links` (list)
- `access` (`public|internal|restricted`)
- `retention` (object with default/override)

## Required Body Sections

Artifacts MUST include the following headings (exact wording may vary slightly but intent must be preserved):

- Purpose
- Scope
- Definitions (if needed)
- Procedure / Steps (for workflows/SOPs/runbooks)
- Responsibilities (roles)
- Inputs / Outputs (as applicable)
- Exceptions (when deviation is allowed, and how it is logged)
- Change Log (what changed, when, and link to decision)

## Publication Rules

- `status=current` requires: Owner + at least 1 reviewer approval.
- If `access=restricted`, the authoritative version MUST live in the Restricted Store; the main OS repo contains a redacted summary and a reference link.

## Conflict Precedence

When authoritative artifacts conflict, precedence is:

Policy > Decision Record (explicitly superseding) > Workflow > Runbook > Template

Conflicts must still be surfaced and routed for resolution.
