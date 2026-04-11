# hstack

A lean, personal AI software factory built on composable skills and builder-first principles.

hstack gives your coding agent sharp product thinking, structured idea development, and a builder ethos that prizes completeness over shortcuts. It started as a personal fork of [gstack](https://github.com/garrytan/gstack), stripped down to the pieces that actually earn their place.

## How It Works

Skills activate automatically when your agent detects a matching context. Ask your agent to think through a product idea, and it will run a structured design workflow — questioning, landscape research, alternatives generation, visual sketches, and a saved design brief — without you configuring anything.

Because skills are just Markdown files with clear instructions, they are easy to read, edit, and delete. Nothing is a black box.

## Installation

Run the setup script — it clones hstack and symlinks all skills into Claude Code:

```bash
curl -fsSL https://raw.githubusercontent.com/hugopeck/hstack/main/setup.sh | bash
```

Or tell your agent: *"Install hstack: `curl -fsSL https://raw.githubusercontent.com/hugopeck/hstack/main/setup.sh | bash`"*

Start a new Claude Code session — skills activate automatically.

### Updating

Re-run the same script. It pulls the latest changes and symlinks any new skills:

```bash
~/.hstack/setup.sh
```

Or tell your agent: *"Run `~/.hstack/setup.sh` to update hstack"*

### Uninstalling

```bash
rm -rf ~/.hstack
# Remove symlinks pointing to the now-deleted clone
find ~/.claude/skills -maxdepth 1 -type l ! -exec test -e {} \; -delete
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
├── setup.sh                        # Install & update script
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
