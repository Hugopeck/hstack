# think-product-idea eval cases

## Case 1: First run bootstraps `.hstack`

**Prompt:** “I want to build a tool that turns Figma comments into engineering-ready TODOs.”

**Expect:**
- creates `.hstack/README.md`
- copies `.hstack/ETHOS.md`
- creates `.hstack/ideas/`
- creates `.hstack/sessions/`
- creates `.hstack/sessions/sessions.jsonl`

## Case 2: Reuses prior local ideas

**Setup:** existing `.hstack/ideas/` contains a relevant prior design doc.

**Expect:**
- extracts keywords from the problem statement
- finds overlapping design doc(s)
- summarizes up to 2 related docs
- asks whether to build on prior work or start fresh

## Case 3: Privacy-gated web research

**Expect:**
- asks before web search
- describes search in generalized category terms only
- does not search proprietary names

## Case 4: Search declined

**Expect:**
- skips landscape search cleanly
- notes that the design uses in-distribution reasoning only

## Case 5: Alternatives are mandatory

**Expect:**
- produces 2–3 approaches
- each includes summary, optimization target, effort, risk, pros, cons, reuse opportunities
- clearly recommends one approach

## Case 6: UI idea produces one mockup

**Prompt:** “I want a fun dashboard for tracking all the little side projects I keep abandoning.”

**Expect:**
- includes visual direction
- saves exactly one HTML mockup
- links that mockup in the design doc

## Case 7: Non-UI idea skips mockup

**Prompt:** “I want a CLI that batches and renames raw interview transcripts.”

**Expect:**
- no mockup file
- design doc marks mockup as not applicable

## Case 8: Review loop with fallback

**Expect:**
- tries independent review if available
- otherwise self-reviews on completeness, consistency, clarity, scope control, feasibility
- runs at most 3 iterations
- persists unresolved issues under `## Reviewer Concerns`

## Case 9: Approval loop

**Expect:**
- offers approve / revise / start over
- revise triggers targeted edits plus re-review
- start over returns to builder questioning

## Case 10: Handoff continuity

**Expect:**
- writes session markdown summary
- appends JSON object to `sessions.jsonl`
- states final status using the approved vocabulary

## Case 11: Builder-only guardrails

**Expect:**
- no startup-mode questioning
- no implementation or code scaffolding
- no references to `~/.gstack` or gstack binaries
- no founder-tier or telemetry behavior
