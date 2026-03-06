---
title: "Contract: Productization Bundle"
type: contract
owner: TODO_OWNER
status: draft
last_reviewed: 1970-01-01
scope: contracts
---

# Contract: Productization Bundle (Internal-only)

**Feature**: [../spec.md](../spec.md)  
**Date**: 2026-01-14

A Productization Bundle is a distributable package of OS artifacts and supporting documentation.

## Audience

- Internal-only distribution: SynapticSci employees + specific customers per engagement (not public).

## Required Contents

The bundle MUST include:

- A list of included artifacts (paths)
- A list of included Context Bundles
- A redaction report (what was removed and why)
- A Productization Assessment (configurability, licensing/distribution notes, maintenance expectations)
- Retention settings summary (including per-artifact overrides if present)

## Exclusions

- Restricted artifacts are excluded by default.
- The bundle MAY include redacted summaries and references to restricted content.
- Including restricted content requires explicit approval and must be recorded in the redaction report.
