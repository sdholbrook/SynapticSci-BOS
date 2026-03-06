---
title: "Contract: Context Bundle"
type: contract
owner: TODO_OWNER
status: draft
last_reviewed: 1970-01-01
scope: contracts
---

# Contract: Context Bundle

**Feature**: [../spec.md](../spec.md)  
**Date**: 2026-01-14

A Context Bundle grounds guidance in canonical, owned context.

## Required Contents

A Context Bundle MUST include:

- Canonical description of the concept/guidance
- 3–5 canonical examples (input → expected output)
- Approved phrasing (user-facing language)
- Links to authoritative OS artifacts and Decision Records used
- Redaction notes (what is removed/withheld and why)

## Metadata Requirements

- Owner
- Last reviewed
- Scope
- Access classification (Public/Internal/Restricted)

## Privacy Rules

- Customer-sensitive/PII content SHOULD not appear in bundles intended for internal-only distribution.
- If restricted references are required, include redacted summaries + references and keep the authoritative content in the restricted store.
