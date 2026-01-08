---
WorkflowId: WF-002
Name: Pricing & Quote Creation
Type: revenue
Owner: TBD
LastReviewed: 2026-01-08
Status: draft
WhereTruthLives: ["Costing templates", "RFP training doc", "Proposal template"]
RelatedPolicies: ["05-Policies/Pricing-and-Discounting-Policy.md", "05-Policies/Packaging-Guardrails.md"]
RelatedDecisions: ["DR-2024-04-04-002"]
SourceNotes: [SRC-007, SRC-008, SRC-010]
---

# WF-002 — Pricing & Quote Creation

## Trigger
Qualified opportunity requiring pricing/quote.

## Inputs
- License/user counts
- Hosting model (self-hosted vs SaaS)
- Module selections

## Outputs
- Draft pricing workbook
- Client quote
- Proposal pricing section

## Steps (happy path)
1. Select appropriate costing template and populate with counts/tiers.
   - Owner: Finance (TBD)
   - Done: workbook populated; assumptions noted.
2. Apply licensing model (named users; SaaS bundling where applicable).
   - Owner: Product (TBD)
   - Done: pricing aligns to current licensing approach.
3. Generate quote and integrate into proposal.
   - Owner: BD (TBD)
   - Done: quote delivered; proposal updated.

## Handoffs
- Finance → BD
  - Criteria: validated pricing workbook and assumptions

## Escalation
- Escalate when: discount requests, exceptions, edge-case licensing
- Escalate to: leadership (TBD)

## Known gaps / TODO
- Document discount policy and approval thresholds.
- Define pricing exception process and documentation.
- Standardize billing frequency options.
