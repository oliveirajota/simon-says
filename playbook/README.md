# Simon Says Playbook

This repository is being organized as a shared playbook for Codex-assisted development planning.

The intended long-term usage is:

1. keep planning knowledge and examples versioned in this repository
2. install a global Codex skill that can locate or sync this repository
3. use that skill from other repositories and sessions to produce plans grounded in the shared playbook

## Structure

- `playbook/manifest.json`
  Central machine-readable index for the skill.
- `playbook/simon-willison/sources/`
  Raw source material we want to preserve.
- `playbook/simon-willison/synthesized/`
  Curated notes derived from those sources.
- `skills/simon-says/`
  The first skill source that knows how to consult this playbook.

## Current emphasis

The current playbook is centered on Simon Willison's recent writing and podcast material about:

- agentic engineering
- planning around verification
- testing discipline
- walkthroughs and explanation artifacts
- subagents
- Git-based review discipline
- prototype versus production standards
- security and containment concerns

## Default planning rule

For now, the main planning entrypoint is:

- `playbook/simon-willison/synthesized/recent-planning-context.md`

Supplement it with:

- `playbook/simon-willison/synthesized/agentic-planning-notes.md`
- `playbook/simon-willison/synthesized/podcast-development-takeaways.md`
