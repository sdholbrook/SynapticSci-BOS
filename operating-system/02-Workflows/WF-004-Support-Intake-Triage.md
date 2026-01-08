---
WorkflowId: WF-004
Name: Support Intake & Triage
Type: support
Owner: TBD
LastReviewed: 2026-01-08
Status: draft
WhereTruthLives: ["Order & Master Agreement (Support Terms)"]
RelatedPolicies: []
RelatedDecisions: ["DR-2025-11-20-003"]
SourceNotes: [SRC-006]
---

# WF-004 — Support Intake & Triage

## Trigger
Client submits issue via Sustain Portal or agreed channel.

## Inputs
- Issue description
- Environment details
- Severity classification

## Outputs
- Acknowledgement
- Triage notes
- Resolution or escalation

## Steps (happy path)
1. Intake ticket; classify severity and route.
   - Owner: Support (TBD)
   - Done: ticket created; SLA clock started.
2. Troubleshoot standard functionality issues.
   - Owner: Support (TBD)
   - Done: issue resolved or escalated.
3. Escalate non-standard/custom needs to Professional Services.
   - Owner: Support Lead (TBD)
   - Done: escalation handoff documented.

## Handoffs
- Support → Professional Services
  - Criteria: non-standard requests or workflow redesign needed

## Escalation
- Escalate when: severity A (critical) after-hours; unresolved standard issues
- Escalate to: support manager / leadership

## Known gaps / TODO
- Publish severity classification runbook.
