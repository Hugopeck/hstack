# think-product-idea porting notes

This repo ports a narrow subset of `gstack/office-hours` into a lean personal skill.

## Source of truth

- Canonical ethos copy: `skills/ETHOS.md`
- Runtime portable copy: `.hstack/ETHOS.md`
- Primary skill: `skills/think-product-idea/SKILL.md`

## Brought over

From `office-hours`:

- Voice
- AskUserQuestion Format
- Completeness Principle — Boil the Lake
- Completion Status Protocol
- Phase 1: Context Gathering
- Phase 2B: Builder Mode — Design Partner
- Phase 2.5: Related Design Discovery
- Phase 2.75: Landscape Awareness
- Phase 4: Alternatives Generation (mandatory)
- Visual Design Exploration
- Visual Sketch (UI ideas only)
- Phase 5: Design Doc
- Spec Review Loop
- Phase 6: Handoff, rewritten as light continuity

From `ETHOS.md`:

- full file copied verbatim into `skills/ETHOS.md`
- runtime copy scaffolded into `.hstack/ETHOS.md`

## Intentionally dropped

- startup mode
- prior learnings system
- premise challenge
- cross-model second opinion flow
- founder signal synthesis
- telemetry and analytics
- gstack binaries and home-directory state
- tiered relationship closing and founder resources
- dependency on design binaries or browsing-specific runtime tools

## Local replacements

- `~/.gstack/projects/...` becomes `.hstack/ideas/`
- `~/.gstack/...builder profile...` becomes `.hstack/sessions/` markdown plus JSONL continuity
- gstack runtime setup becomes lightweight `.hstack/` scaffolding written directly by the skill
- upstream visual runtime becomes one saved static HTML mockup when the idea has a UI

## Why this version is smaller

The goal of `hstack` is selective incremental adoption. This version keeps the parts that directly help shape an idea and discards the broader operating system around them.
