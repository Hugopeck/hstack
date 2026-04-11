# hstack

A lean, personal AI software factory built on composable skills and builder-first principles.

hstack gives your coding agent sharp product thinking, structured idea development, and a builder ethos that prizes completeness over shortcuts. It started as a personal fork of [gstack](https://github.com/garrytan/gstack), stripped down to the pieces that actually earn their place.

## How It Works

Skills activate automatically when your agent detects a matching context. Ask your agent to think through a product idea, and it will run a structured design workflow — questioning, landscape research, alternatives generation, visual sketches, and a saved design brief — without you configuring anything.

Because skills are just Markdown files with clear instructions, they are easy to read, edit, and delete. Nothing is a black box.

## Installation

Clone hstack and symlink the skills into Claude Code's skills directory:

```bash
git clone --depth 1 https://github.com/hugopeck/hstack.git ~/.hstack
mkdir -p ~/.claude/skills
ln -s ~/.hstack/skills/clarify-vision ~/.claude/skills/clarify-vision
ln -s ~/.hstack/skills/think-product-idea ~/.claude/skills/think-product-idea
ln -s ~/.hstack/skills/ETHOS.md ~/.claude/skills/ETHOS.md
```

Start a new Claude Code session — skills activate automatically.

### Updating

```bash
cd ~/.hstack && git pull
```

Symlinks point to the clone, so updates take effect immediately.

### Uninstalling

```bash
rm ~/.claude/skills/clarify-vision ~/.claude/skills/think-product-idea ~/.claude/skills/ETHOS.md
rm -rf ~/.hstack
```

## What's Inside

### Skills

- **clarify-vision** — Review an idea doc or rough feature plan before implementation. Runs a structured vision workflow: premise challenge, existing-leverage check, dream-state mapping, alternatives, mode-based scope review, and a saved vision artifact under `.hstack/vision/`.
- **think-product-idea** — Explore and sharpen a rough product idea before writing code. Runs a structured workflow: context gathering, builder questioning, landscape awareness, alternatives generation, optional UI mockup, and a saved design brief under `.hstack/`.

### Principles

hstack follows three core principles from its [builder ethos](skills/ETHOS.md):

1. **Boil the Lake** — Completeness costs near-zero with AI. Do the complete thing. Every time.
2. **Search Before Building** — Check what exists before designing from scratch. Three layers: tried-and-true, new-and-popular, first-principles.
3. **User Sovereignty** — AI recommends. You decide. Always.

### Project Structure

```
hstack/
├── skills/
│   ├── ETHOS.md                    # Builder principles
│   ├── clarify-vision/             # Vision review skill
│   │   ├── SKILL.md
│   │   └── assets/
│   └── think-product-idea/         # Product idea skill
│       ├── SKILL.md
│       └── assets/
├── evals/                          # Evaluation artifacts
└── docs/                           # Notes and playbooks
```

## Philosophy

- **Builder mode, not startup mode.** Think about users and craft, not fundraising decks.
- **One question at a time.** Structured dialogue, not information dumps.
- **Alternatives are mandatory.** Never stop at the first idea.
- **Complete outputs over fragments.** Full design briefs, not scattered notes.
- **Delete anything that adds drag.** Every file earns its place or gets cut.

## Contributing

Skills live directly in the repository. To contribute:

1. Fork the repository
2. Create a branch for your skill
3. Submit a PR

## License

MIT License — see LICENSE file for details.
