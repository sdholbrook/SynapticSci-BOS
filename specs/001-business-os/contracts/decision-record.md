---
title: "Contract: Decision Record"
type: contract
owner: TODO_OWNER
status: draft
last_reviewed: 1970-01-01
scope: contracts
---

# Contract: Decision Record

**Feature**: [../spec.md](../spec.md)  
**Date**: 2026-01-14

Decision Records are the governance spine of the OS.

## Required Sections

A Decision Record MUST include:

- Title
- Date
- Status (Proposed / Approved / Superseded)
- Owner
- Context
- Options Considered
- Decision
- Rationale
- Evidence (links)
- Impacted Artifacts (links)
- Follow-ups (owner + due date)

## Superseding Rules

- If a Decision Record replaces a prior decision, it MUST explicitly state it **supersedes** the prior record.
- Superseded decisions remain accessible for historical context.

## Linkage Requirements

- Any impacted Artifact SHOULD link back to the Decision Record in `decision_links`.
- Any change that affects customer-facing contracts, pricing, support, or delivery MUST be represented by a Decision Record.
