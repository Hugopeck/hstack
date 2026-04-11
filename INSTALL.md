# hstack Installation

Clone the hstack repository into your Claude configuration directory:

```bash
git clone https://github.com/hugopeck/hstack.git ~/.claude/hstack
```

Then add hstack's skills directory to your Claude Code configuration. Create or edit `~/.claude/settings.json` and add the skills path:

```json
{
  "skills": [
    "~/.claude/hstack/skills"
  ]
}
```

## Verify Installation

Start a new Claude Code session in any project and say something like:

> I have a rough idea for a tool — help me think it through.

The `think-product-idea` skill should activate automatically.

## Updating

Pull the latest changes:

```bash
cd ~/.claude/hstack && git pull
```

Skills update immediately — no restart needed.

## Uninstalling

Remove the skills path from `~/.claude/settings.json`, then delete the directory:

```bash
rm -rf ~/.claude/hstack
```
