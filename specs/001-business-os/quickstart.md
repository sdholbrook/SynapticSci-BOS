---
title: "Business Operating System (Business‑OS) Quickstart"
type: quickstart
owner: TODO_OWNER
status: draft
last_reviewed: 1970-01-01
scope: business-os
---

# Quickstart: Business Operating System (Business‑OS)

**Feature**: [spec.md](spec.md)  
**Plan**: [plan.md](plan.md)  
**Date**: 2026-01-14

This quickstart explains how to contribute to the BOS as a human-first operating system.

## What you do here

- Find authoritative guidance (Policies/Workflows/Runbooks/Templates/Decision Records)
- Capture new knowledge into durable artifacts
- Propose changes safely, with approvals and decision traceability
- Package internal-only bundles for specific customer engagements

## Core rules (summary)

- Every artifact has an `owner` and `last_reviewed`.
- “Current/authoritative” requires **Owner + 1 reviewer**.
- Conflicts are surfaced; default precedence is:

Policy > Decision Record (explicitly superseding) > Workflow > Runbook > Template

- Restricted content lives in a **separate restricted store**; main OS repo links via redacted summaries.

## Create a new artifact

1. Choose the artifact type: Policy, Workflow, SOP, Runbook, Template.
2. Create the Markdown file in the OS directory.
3. Add required frontmatter (see contracts):
   - [contracts/artifact-format.md](contracts/artifact-format.md)
4. Write the body sections (Purpose/Scope/Responsibilities/Steps/Exceptions/Change Log).
5. Set `status=draft` until approved.

## Publish as authoritative

To publish as `status=current`:

- Owner approves
- At least one reviewer approves
- Record the approval in the change record (and in audit logs if you’re using a logging mechanism)

## Capture a decision

When you make a significant decision:

1. Create a Decision Record using the contract:
   - [contracts/decision-record.md](contracts/decision-record.md)
2. Link the decision from every impacted artifact (`decision_links`).
3. If it supersedes a prior decision, make the superseding explicit.

## Handle restricted content

- If content is customer-sensitive or includes PII, store the authoritative artifact in the restricted store.
- In the main OS repo, write a redacted summary and link/reference the restricted artifact.

## Create an internal-only Productization Bundle

Use the bundle contract:
- [contracts/productization-bundle.md](contracts/productization-bundle.md)

Default posture:
- Exclude Restricted artifacts
- Include redacted summaries + references
- Include the redaction report and retention summary

## Next step

Run `/speckit.tasks` to generate `tasks.md` once this plan is accepted.
