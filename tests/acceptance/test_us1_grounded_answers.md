# Acceptance Test: US1 — Grounded Answers (P1)

**Purpose**: Verify that operational answers are grounded in authoritative artifacts and include citations.

## Requirements
- Dataset: 50 representative operational questions (file: `tests/acceptance/datasets/us1_questions.json`) — **TODO: provide dataset**

## Test checklist
- [ ] Verify each answer includes: the answer text, at least one citation to an OS artifact or Decision Record, and any assumptions if artifacts don't fully determine the answer.
- [ ] Include conflict/stale/no-answer cases per spec edge cases.

## Run
- pwsh .\tests\acceptance\scripts\verify_grounded_answers.ps1
