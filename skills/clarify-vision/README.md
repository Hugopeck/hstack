# clarify-vision

Solo-builder skill for turning an idea doc or rough feature plan into a saved vision before implementation.

## What it does

- takes a saved idea from `think-product-idea` or a rough plan file as input
- challenges premises, compares 2–3 approaches, and clarifies scope
- uses the same core mode-based review process as gstack’s `plan-ceo-review`, adapted for solo builders
- keeps scope changes explicit and one decision at a time
- saves a vision artifact plus light session continuity under `.hstack/`

## Saved artifacts

On first use in an adopting repo, the skill should scaffold:

```text
.hstack/
├── README.md
├── ETHOS.md
├── ideas/
├── vision/
└── sessions/
    └── sessions.jsonl
```

Typical outputs:

- `.hstack/vision/...-vision.md`
- `.hstack/sessions/...-clarify-vision.md`
- `.hstack/sessions/sessions.jsonl`

## How it differs from `think-product-idea`

- `think-product-idea` explores a rough concept and saves an idea doc
- `clarify-vision` takes that idea doc, or a rough plan, and turns it into a sharper vision artifact before implementation
- `think-product-idea` is about discovering the thing
- `clarify-vision` is about choosing the right version of the thing

## What it does not do

- no implementation or scaffolding
- no VC or startup-founder coaching
- no `.gstack`, telemetry, or gstack binaries
- no full engineering review pipeline

## Shared references

- `skills/ETHOS.md` is the canonical local copy of the builder ethos.
- The runtime `.hstack/ETHOS.md` file is a portable working copy inside the adopting repo.

## Audience

This skill is for solo builders and indie hackers.

It assumes bootstrapping by default and tries to make the ambitious version fit one person plus AI, not a venture-backed org chart.
