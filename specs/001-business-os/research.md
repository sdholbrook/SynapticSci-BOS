---
title: "Business Operating System (Business‑OS) Research"
type: research
owner: TODO_OWNER
status: draft
last_reviewed: 1970-01-01
scope: business-os
---

# Phase 0 Research: Business Operating System (Business‑OS)

**Feature**: [spec.md](spec.md)  
**Plan**: [plan.md](plan.md)  
**Date**: 2026-01-14

This document resolves Phase 0 research decisions and removes ambiguity for Phase 1 contracts.

## Decision 1 — Documentation-first, Markdown-first MVP (no monolith)

**Decision**: The MVP is documentation-first: the canonical system is a Markdown repository with frontmatter metadata, plus lightweight workflows (“Skills”) that can be executed manually or automated later.

**Rationale**:
- Aligns with Constitution principle “Markdown‑first & Skills‑friendly (Lightweight portability)”.
- Keeps the BOS portable and auditable; avoids platform lock-in.
- Lets governance and quality standards ship before any runtime/search/QA tooling.

**Alternatives considered**:
- Build a centralized web app first (rejected: violates “lightweight” and creates early lock-in).
- Build an indexing/search runtime first (rejected: puts execution ahead of governance and contracts).

## Decision 2 — Internal-only distribution model (SynapticSci employees + specific customers)

**Decision**: Distribution is **internal-only**: SynapticSci employees + specific customers per engagement (shared bundles as needed; not a public commercial offer).

**Rationale**:
- Matches current commercialization posture and reduces legal/compliance surface area.
- Still forces packaging, redaction, and documentation discipline.

**Alternatives considered**:
- Employees-only (rejected: conflicts with “SynapticSci customers” intent).
- Public commercial product (rejected: explicitly deferred).

## Decision 3 — Authoritative publication requires Owner + 1 Reviewer

**Decision**: An artifact can be marked “Current/authoritative” only with **Owner + at least 1 designated reviewer** approval.

**Rationale**:
- Prevents single-person drift while remaining lightweight.
- Enables auditable ratification for changes that impact operations.

**Alternatives considered**:
- Owner-only (rejected: too easy for unreviewed drift).
- Governance approval for all publications (rejected: too heavy for day-to-day work).

## Decision 4 — Conflict handling: precedence + escalation

**Decision**: When authoritative artifacts conflict, default precedence is:

Policy > Decision Record (explicitly superseding) > Workflow > Runbook > Template

Conflicts must still be surfaced and routed for resolution.

**Rationale**:
- Provides deterministic guidance while still forcing resolution.
- Preserves “why” via superseding Decision Records.

**Alternatives considered**:
- “Most recently ratified wins” (rejected: encourages churn and can silently override Policy intent).
- “No guidance; always escalate” (rejected: blocks operations too often).

## Decision 5 — Restricted content posture: separate restricted store

**Decision**: Restricted artifacts (customer-sensitive/PII) live in a **separate restricted store** (separate repo or controlled location). The main OS repository references them via links and uses redacted summaries by default.

**Rationale**:
- Works in a git+markdown world without relying on magical per-file access control.
- Supports bundle export exclusions by default.

**Alternatives considered**:
- Redaction-only, single repo (rejected: too easy to leak data; auditing is harder).
- Single repo with “system enforced RBAC” (rejected: not tool-agnostic; not reliable across git workflows).

## Decision 6 — Contracts are file-format contracts (not network APIs)

**Decision**: Phase 1 contracts will be defined as **artifact format contracts** (frontmatter + required sections) and **bundle manifest rules**.

**Rationale**:
- Tool-agnostic and consistent with documentation-first MVP.
- Provides a stable interface for future automation without committing to a runtime.

**Alternatives considered**:
- OpenAPI/REST contracts first (rejected: implies a server architecture that is explicitly deferred).

## Resolved Clarifications

- Retention: configurable per artifact, default 3 years.
- Productization: internal-only distribution (employees + specific customers per engagement).
- Publication authority: Owner + 1 reviewer.
- Conflicts: precedence rule + escalation.
- Restricted content: separate restricted store + redacted summaries.
