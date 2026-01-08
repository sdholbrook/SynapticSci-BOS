---
WorkflowId: WF-003
Name: Project Implementation via Pathfinder/iVUS
Type: delivery
Owner: TBD
LastReviewed: 2026-01-08
Status: draft
WhereTruthLives: ["Pathfinder docs", "Project workflow deck", "Support terms"]
RelatedPolicies: []
RelatedDecisions: ["DR-2025-06-13-001", "DR-2025-11-20-003"]
SourceNotes: [SRC-003, SRC-005, SRC-006]
---

# WF-003 — Project Implementation via Pathfinder/iVUS

## Trigger
Signed Order/Master Agreement and kickoff.

## Inputs
- Project charter
- Backlog epics/stories
- Client reference data

## Outputs
- Slices delivered to test/prod
- UAT signoffs
- Go-live runbook

## Steps (happy path)
1. Understand phase: observe, question, plan; define slices and acceptance criteria.
   - Owner: Project Manager (TBD)
   - Done: approved scope and slice map.
2. Build phase: construct and validate in testable increments.
   - Owner: Engineering (TBD)
   - Done: slice passes demo/UAT criteria.
3. Adopt phase: training and onboarding; early production releases.
   - Owner: Customer Success (TBD)
   - Done: users trained; first features live.
4. Sustain phase: support, analysis, iteration.
   - Owner: Support (TBD)
   - Done: support runbook active; regular analysis.

## Handoffs
- Project Management → Engineering
  - Criteria: approved slices and UACs
- Engineering → Customer Success
  - Criteria: UAT signoff and release notes

## Escalation
- Escalate when: scope changes, blocked UAT, production incidents
- Escalate to: leadership (TBD)

## Known gaps / TODO
- Formal design review guardrails to prevent troubleshooting drift.
