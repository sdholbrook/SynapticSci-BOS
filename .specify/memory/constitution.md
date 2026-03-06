<!--
SYNC IMPACT REPORT
- Version change: 1.1.0 → 1.1.1
- Modified principles: (removed tool-specific wording; increased neutrality)
  - Knowledge as First‑class Asset
  - Single Source of Truth & Grounding
  - Markdown‑first & Skills‑friendly (Lightweight portability)
  - Durable Decision Capture
  - Productizable & Portable Design
  - Governance, Change Management & Compliance
- Added sections:
  - Minimum Artifact Standards
  - Development & Review Workflow
- Removed sections: none
- Templates updated:
  - `.specify/templates/plan-template.md` ✅ updated
  - `.specify/templates/spec-template.md` ✅ updated
  - `.specify/templates/tasks-template.md` ✅ updated
- Follow-up TODOs:
  - Review agent workflows for explicit enforcement of Constitution gates (.github/agents/*.md) ⚠ pending
  - Add CI checks for "Context" bundle validation to CI pipeline ⚠ pending
--> 

# SynapticSci Business Operating System (BOS) Constitution

## Core Principles

### Knowledge as First‑class Asset
All operational knowledge is a first‑class asset and MUST be captured as durable, structured artifacts (Policies, Workflows, SOPs, Runbooks, Decision Records, Templates). Artifacts MUST be discoverable, linked, and maintained under the OS directory structure.

Rationale: Capturing knowledge in durable artifacts reduces onboarding friction, prevents duplicated effort, and preserves institutional memory as the organization scales.

### Single Source of Truth & Grounding
The operating system (the OS) is the authoritative source for how SynapticSci operates. Every operational or customer-facing directive MUST reference the OS artifact that defines it. Any interaction (human or automated) that relies on company context MUST be anchored to an explicit `Context` bundle that contains canonical examples, approved phrasing, and links to OS artifacts.

Rationale: Anchoring guidance to a single, owned reference prevents divergence, misalignment, and ambiguous outputs from downstream systems.

### Markdown‑first & Skills‑friendly (Lightweight portability)
Artifacts SHOULD be stored as Markdown with frontmatter metadata making them readable and editable in plain text editors and suitable for git workflows. The system SHOULD support a small set of **Skills** (human workflows or machine-run manifests) that operate on these Markdown artifacts and Context bundles, enabling lightweight, tool-agnostic workflows and lowering the barrier to adoption.

Rationale: A Markdown-first, Skills‑friendly approach makes the OS portable, reduces platform lock-in, and favors simple, auditable artifacts that can be packaged or sold without a heavy runtime dependency.

### Durable Decision Capture
Significant operational or product decisions MUST be recorded as Decision Records containing: context, options considered, chosen decision, rationale, evidence, owner, and follow-up actions with owners and due dates. Decision Records MUST be linked from affected artifacts and code changes.

Rationale: Traceable decisions allow future readers to understand why things are the way they are and enable safe change over time.

### Productizable & Portable Design
Work that could be externally distributed or sold MUST be designed to be configurable and free of SynapticSci‑specific lock‑ins. Documentation and examples used for productization MUST be redacted of customer‑specific or confidential information and include a Productization Assessment describing configurability, licensing, and distribution considerations.

Rationale: Designing for portability from the outset preserves optionality to commercialize the BOS and lowers the cost of packaging for external customers.

### Governance, Change Management & Compliance
Changes to the OS MUST include a change description, impact analysis, versioning plan, and acceptance criteria. Owners MUST keep artifacts current and record `Last reviewed` dates. Amendments to the Constitution itself MUST follow the Governance rules below.

Rationale: Explicit change controls ensure stability, auditability, and organizational alignment.

## Minimum Artifact Standards

All OS artifacts (Policies, Workflows, SOPs, Runbooks, Decision Records, Templates) MUST include the following metadata at the top of the document:

- **Owner**: primary responsible person or role
- **Last reviewed**: ISO date
- **Status**: Draft / Active / Deprecated
- **Scope**: teams, products, customers affected
- **Tags**: searchable keywords
- **Decision links**: related Decision Record IDs or file paths

Context bundle (when required) MUST include:

- A concise canonical description of the concept or guidance
- 3–5 canonical examples (input → expected output) demonstrating intended behavior
- Approved phrasing for user-facing text
- Links to the authoritative OS artifacts referenced
- Redaction notes for any PII/customer data

Productization Assessment (required for outward‑facing work) MUST document:

- Configurable knobs and defaults
- Required redactions of customer data
- Licensing and distribution notes
- Packaging and maintenance expectations

Compliance & confidentiality: Do not include customer identities in publicable artifacts unless explicitly approved. Use `[REDACTED]` as specified in the Governance policy.

## Development & Review Workflow

- All project plans MUST include a **Constitution Check** summary with gate results and links to created or updated artifacts.
- PRs that change operational behavior MUST reference affected OS artifacts and any Decision Records.
- Owners are responsible for keeping artifacts current; cross‑functional artifacts MUST name a single owner and list consulted stakeholders.
- When the Constitution gates are violated, the project MUST document the violation, justify the need, and include a mitigation or remediation plan in `plan.md`.

Constitution Check (minimum gates): Ownership, Artifact Completeness, Decision Capture, Context Grounding (if applicable), Productization Readiness (if applicable), Privacy & Compliance. See `.specify/templates/plan-template.md` for the exact gate language used in plans.

## Governance

Amendments
- Minor edits, clarifications, and non‑semantic wording fixes (typos, reformatting) MAY be merged as a **patch** release (increment PATCH in semver) with the `Owner` and one reviewer sign‑off.
- New Principles, removals, or semantic changes to principles MUST be treated as **MAJOR** changes and require a proposal (Decision Record), a public comment period (at least 7 business days), review by the OS Steering Committee (Owner, Head of Operations, CEO), and explicit ratification (merge of the amendment PR) before the change is effective.
- New required gates or mandatory artifact types SHOULD be treated as **MINOR** changes (increment MINOR in semver) and require a Decision Record, owner review, and notification to the org.

Versioning
- Follow MAJOR.MINOR.PATCH semantic versioning for the Constitution: MAJOR for incompatible governance changes, MINOR for new principles or mandatory gates, PATCH for clarifications and fixes.
- `RATIFICATION_DATE` is the original adoption date and `LAST_AMENDED` is updated to the merge date of any amendment.

Compliance
- The Constitution is the authoritative governance document for the OS. Non‑conformance is considered a critical issue and MUST be remediated by the Owner and tracked until closed.
- Automated checks (where practical) SHOULD validate the presence of required metadata, Decision Record links, and Context bundles in CI; teams SHOULD add tests to CI as needed.

**Version**: 1.1.1 | **Ratified**: 2026-01-14 | **Last Amended**: 2026-01-14
