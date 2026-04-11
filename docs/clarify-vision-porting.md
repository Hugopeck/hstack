# clarify-vision porting notes

This repo ports a narrow subset of `gstack/plan-ceo-review` into a lean personal skill for solo builders.

## Source of truth

- Canonical ethos copy: `skills/ETHOS.md`
- Runtime portable copy: `.hstack/ETHOS.md`
- Existing idea-stage source skill: `skills/think-product-idea/SKILL.md`
- Primary vision-stage skill: `skills/clarify-vision/SKILL.md`

## Brought over

From `plan-ceo-review`:

- Voice
- AskUserQuestion Format
- Completeness Principle — Boil the Lake
- Completion Status Protocol
- Step 0 philosophy and mode framing
- `0A. Premise Challenge`
- `0B. Existing Code Leverage`
- `0C. Dream State Mapping`
- `0C-bis. Implementation Alternatives (MANDATORY)`
- `0D. Mode-Specific Analysis`
- `0E. Temporal Interrogation`
- `0F. Mode Selection`
- Scope-change decisions one question at a time
- Adversarial review loop
- Approval gate

From `think-product-idea`:

- repo-local `.hstack/` scaffolding model
- template-based saved artifacts
- light continuity via markdown summary plus `sessions.jsonl`
- privacy-gated landscape awareness

From `ETHOS.md`:

- full file copied verbatim into `skills/ETHOS.md`
- runtime copy scaffolded into `.hstack/ETHOS.md`

## Intentionally dropped

- gstack preamble and update checks
- telemetry and analytics
- routing injection and team-mode migration
- vendoring warnings
- base-branch detection and hosting-platform logic
- home-directory persistence under `~/.gstack`
- context recovery tied to gstack project state
- outside-voice and cross-model review flow
- review logs and `GSTACK REVIEW REPORT`
- `TODOS.md` mutation flow
- docs promotion workflow
- handoff cleanup tied to gstack home-dir files
- the full 11-section mega engineering audit
- any implementation behavior

## Local replacements

- `~/.gstack/projects/...` becomes `.hstack/vision/`
- upstream CEO plan artifact becomes a saved repo-local vision artifact
- upstream handoff and timeline state becomes `.hstack/sessions/` markdown plus JSONL continuity
- gstack runtime setup becomes lightweight `.hstack/` scaffolding written directly by the skill
- idea-stage input comes from `.hstack/ideas/` when available

## Solo-builder adaptation

The upstream skill is CEO- and founder-framed. This version keeps the underlying method but retargets it to solo builders and indie hackers.

- assume bootstrapping, not VC funding
- optimize for one person plus AI, not an org chart
- expansion still has to fit bootstrap reality
- no founder-mode questioning, PMF theater, or fundraising posture

## Dependencies and templates

Required local dependencies:

- `skills/ETHOS.md`
- `skills/clarify-vision/assets/vision-template.md`
- `skills/clarify-vision/assets/session-summary-template.md`

Deliberately not carried over:

- gstack binaries
- `.claude/skills/review/TODOS-format.md`
- analytics sinks and review logs
- plan-file mutation helpers
- diagram or docs-promotion helpers

## Why this version is smaller

The goal of `hstack` is selective incremental adoption. This version keeps the parts of `plan-ceo-review` that directly help a builder turn an idea or rough plan into a sharper pre-implementation vision, and discards the broader gstack operating system around it.
