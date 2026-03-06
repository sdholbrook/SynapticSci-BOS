---
title: "Contract: Skill Descriptor"
type: contract
owner: TODO_OWNER
status: draft
last_reviewed: 1970-01-01
scope: contracts
---

# Contract: Skill Descriptor

**Feature**: [../spec.md](../spec.md)  
**Date**: 2026-01-14

A Skill Descriptor defines a capability that acts on OS artifacts (manually or via automation).

## Required Fields

A Skill Descriptor MUST define:

- Name
- Purpose
- Inputs (name, type, required)
- Outputs (name, type)
- Preconditions (what must be true before running)
- Produces/Modifies (artifact types)
- Uses Context (which Context Bundles or referent links)
- Audit Events (what gets logged)

## Governance Rules

- Any skill that can publish an artifact as `status=current` MUST enforce Owner + 1 reviewer approval.
- Any skill that exports bundles MUST exclude Restricted artifacts by default and include redacted summaries + references.
