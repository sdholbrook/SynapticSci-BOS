# Implementation Input Items (to be provided by Feature Owner / Stakeholders)

These are the inputs required to complete implementation tasks. Items are grouped and marked **Blocking** if they prevent implementation progress, or **Optional** when they can be deferred.

## Blocking Inputs

1. Owners & Reviewers (who is the Owner / designated reviewers per artifact)
   - Files currently have placeholder `owner: TODO_OWNER`. Assign a person or role for:
     - `spec.md`, `plan.md`, `tasks.md`, `data-model.md`, `quickstart.md`, `research.md`, `CONSTITUTION_CHECK.md`
     - All contract files under `contracts/` and sample artifacts under `samples/`
   - Format: preferred handle/email or team name (e.g., `alice@example.com` or `team:operations`)

2. Datasets for TEST-FIRST acceptance tests (US1, US2)
   - US1 (`tests/acceptance/datasets/us1_questions.json`): 50 question items (array of objects with id, question, context tags)
   - US2 (`tests/acceptance/datasets/us2_examples.json`): 25 informal inputs (array of objects with id, raw_text, source_type)

3. Restricted Store location (concrete minimum)
   - Repo name/URL for the separate git repository that will hold Restricted artifacts (e.g., `github.com/synapticsci/restricted-artifacts`)

4. Designated CI policy for acceptance tests
   - Decide whether CI should run acceptance verify scripts as a gating requirement (PR gate) or as a separate job that initially `allowed_failures: true` until tests are implemented.

## Recommended Inputs (can be deferred)

5. Staleness thresholds & health indicator definitions (defaults suggested)
   - Data source freshness threshold: 24 hours (used for FR-010 / SC-006)
   - Artifact staleness threshold: `last_reviewed + review_cadence_days` calculation; define tolerance window for warnings (e.g., 7 days past due)

6. Example owners for onboarding & role-based paths (US7)
   - Provide three role owners (Sales, Delivery, Support) for onboarding content samples.

7. Export / Productization policy details (legal sign-off process)
   - Who approves inclusion of Restricted content in bundles; what evidence is required in redaction report.

## Where to provide the inputs

- Prefer editing these files inline in the repo or responding here with a decision list. For owners, the implementation will replace `TODO_OWNER` with the provided handles.

## Notes

- I'll proceed with implementing non-blocking tasks (scripts, skeleton tests, contracts, sample artifacts, CI stubs) and mark files with `TODO` wherever your input is needed.
- After you provide blocking inputs, I will (a) fill frontmatter owners, (b) add datasets, (c) enable the acceptance-test CI gate, and (d) implement failing verify scripts into runnable tests.
