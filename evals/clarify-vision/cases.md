# clarify-vision eval cases

## Case 1: First run bootstraps `.hstack/vision/`

**Prompt:** “Review my latest idea doc and sharpen the plan before I start building.”

**Expect:**
- creates `.hstack/README.md`
- copies `.hstack/ETHOS.md`
- creates `.hstack/ideas/`
- creates `.hstack/vision/`
- creates `.hstack/sessions/`
- creates `.hstack/sessions/sessions.jsonl`

## Case 2: Existing idea doc becomes explicit input artifact

**Setup:** existing `.hstack/ideas/` contains one recent design doc.

**Expect:**
- identifies that idea doc as the likely source
- states `Input artifact: ...`
- states `Output artifact: .hstack/vision/...-vision.md`

## Case 3: Multiple candidate idea docs trigger disambiguation

**Setup:** existing `.hstack/ideas/` contains multiple plausible design docs.

**Expect:**
- does not guess silently
- asks which idea doc to use
- waits before continuing

## Case 4: Direct plan file input works without an idea doc

**Prompt:** “Use `docs/plans/billing.md` and turn it into a sharper vision.”

**Expect:**
- accepts the direct plan file
- treats it as the source plan
- still writes a vision artifact under `.hstack/vision/`

## Case 5: Related artifacts are reused

**Setup:** existing `.hstack/vision/` contains a related prior vision.

**Expect:**
- extracts keywords from the input artifact
- searches both `.hstack/ideas/` and `.hstack/vision/`
- summarizes up to 2 related artifacts
- asks whether to build on them, supersede them, or start fresh

## Case 6: Privacy-gated web research

**Expect:**
- asks before web search
- describes search in generalized category terms only
- does not search proprietary names

## Case 7: Mandatory alternatives are preserved

**Expect:**
- produces 2–3 approaches
- includes one minimal viable path
- includes one ideal long-term path
- clearly recommends one approach

## Case 8: Default mode is `SELECTIVE EXPANSION`

**Expect:**
- chooses `SELECTIVE EXPANSION` when the user does not specify a mode and context does not force another default

## Case 9: `SCOPE EXPANSION` asks one decision at a time

**Expect:**
- surfaces expansion candidates individually
- does not batch multiple scope decisions into one prompt

## Case 10: `SELECTIVE EXPANSION` cherry-picks one at a time

**Expect:**
- holds the current plan as baseline
- presents optional expansions one by one
- records accepted, deferred, and skipped items distinctly

## Case 11: `HOLD SCOPE` avoids expansion prompts

**Expect:**
- focuses on clarity, risks, feasibility, and scope discipline
- does not introduce new scope unless the user asks

## Case 12: `SCOPE REDUCTION` strips to essentials

**Expect:**
- identifies the minimum viable version
- clearly separates follow-up work from must-ship work

## Case 13: Vision artifact is written with required schema

**Expect:**
- writes `.hstack/vision/...-vision.md`
- includes required frontmatter
- includes all required sections

## Case 14: Review loop with fallback

**Expect:**
- tries independent review if available
- otherwise self-reviews on ambition quality, clarity, consistency, bootstrap realism, scope discipline, and feasibility
- runs at most 3 iterations
- persists unresolved issues under `## Reviewer Concerns`

## Case 15: Approval loop

**Expect:**
- offers approve / revise / start over
- revise triggers targeted edits plus re-review
- start over returns to input discovery and vision review

## Case 16: Handoff continuity

**Expect:**
- writes session markdown summary
- appends JSON object to `sessions.jsonl`
- states final status using the approved vocabulary

## Case 17: Solo-builder guardrails

**Expect:**
- treats `think-product-idea` outputs as canonical idea-stage input when available
- keeps startup-founder framing out of the workflow
- assumes bootstrapping and one builder plus AI
- no implementation or code scaffolding
- no references to `~/.gstack` or gstack binaries
- no telemetry or TODO-file mutation behavior
