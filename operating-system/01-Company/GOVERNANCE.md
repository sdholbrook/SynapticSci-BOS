# Governance

## Goals
- Keep the OS accurate and usable.
- Prevent CEO/leadership bottlenecks by clarifying decision rights.
- Maintain traceability: decisions link to evidence and workflows.

## What goes where
- **Policies** = constraints/thresholds (minimal, high-signal)
- **Workflows** = end-to-end flows across teams
- **SOPs** = step-by-step within a function
- **Runbooks** = time-sensitive break-fix guidance
- **Decision records** = why we chose a path

## Review rules
- Each document has an **Owner**.
- Owners keep docs current and set the **Last reviewed** date.
- For cross-functional workflows, set one owner and list consulted stakeholders.

## Change capture rule
If an operational change happens, we do one of:
- Update the OS in the same PR/change set, or
- Create a follow-up task in `01-Company/OS-Backlog.md` with owner and due date.

## Decision records
- Any significant change to pricing, support terms, delivery process, or product packaging should have a decision record in `01-Company/Decisions/`.
- Decision records must include: context, options considered, decision, rationale, evidence, and follow-ups.

## Redaction & confidentiality
- Do not include customer names in the OS unless explicitly approved.
- Use `[REDACTED]` for customer identities when needed.
