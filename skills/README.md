# skills

Use `skills/` for installable agent skills.

## Structure

Each skill should live in its own subdirectory and include at minimum:

- `SKILL.md` for the skill definition and workflow
- `README.md` for human-facing notes

Optional additions:

- `references/` for load-on-demand source material
- `scripts/` for deterministic helpers
- `assets/` for templates or bundled files

## Shared assets

- `ETHOS.md` — canonical local copy of the upstream gstack ethos, currently used by `think-product-idea`

## Current skills

- `clarify-vision/` — vision-stage review for solo builders, turning idea docs or rough plans into saved pre-implementation visions
- `think-product-idea/` — builder-only idea development with saved briefs, alternatives, and optional mockups
