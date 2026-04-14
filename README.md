# simon-says

`simon-says` is a shared planning playbook plus Codex skill source for cross-repo development planning.

The intent is:

- keep Simon Willison-inspired planning guidance versioned in one repository
- install a global Codex skill that can sync or consult this repository from other working directories
- use the shared context to produce more consistent implementation plans across projects

## Main components

- [playbook/manifest.json](playbook/manifest.json)
  Machine-readable entrypoint for the shared planning context.
- [playbook/simon-willison/synthesized/recent-planning-context.md](playbook/simon-willison/synthesized/recent-planning-context.md)
  Primary recent-source planning context.
- [playbook/simon-willison/synthesized/agentic-planning-notes.md](playbook/simon-willison/synthesized/agentic-planning-notes.md)
  Broader synthesized planning notes.
- [playbook/simon-willison/synthesized/podcast-development-takeaways.md](playbook/simon-willison/synthesized/podcast-development-takeaways.md)
  Podcast-derived operational guidance and anti-patterns.
- [skills/simon-says/](skills/simon-says/)
  Skill source that can locate this playbook and use it when creating plans.

## Intended global setup

The future global skill should be installed under `~/.codex/skills/simon-says/`.

The skill can resolve this repository in several ways:

- use the current repository if it already contains `playbook/manifest.json`
- use `SIMON_SAYS_PLAYBOOK_DIR`
- use a cached checkout under `~/.cache/simon-says`
- clone or pull from `SIMON_SAYS_PLAYBOOK_REPO`

By default, the sync script uses:

```bash
https://github.com/oliveirajota/simon-says.git
```

Optional override:

```bash
export SIMON_SAYS_PLAYBOOK_REPO=git@github.com:oliveirajota/simon-says.git
```
