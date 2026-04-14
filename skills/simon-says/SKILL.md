---
name: simon-says
description: Use when the user wants a development plan, implementation plan, or execution strategy grounded in a shared cross-repo playbook based on Simon Willison-inspired workflow guidance. This skill locates or syncs a central playbook repository, reads its manifest and referenced planning docs, inspects the current repository, and produces a plan with explicit scope, risks, verification, manual testing, execution mode, and done criteria.
---

# Simon Says

This skill is for producing development plans that are informed by a shared playbook rather than only the current repository.

Use it when:

- the user wants a plan for implementation work
- the user wants planning consistency across repositories or sessions
- the user wants Codex to consult shared planning context before recommending steps

## Workflow

1. Locate the shared playbook.

- Run `scripts/sync-playbook.sh`.
- It prints the resolved playbook repository path.
- If it cannot locate the playbook, continue with local repo analysis only, but state that the shared playbook was unavailable.

2. Read the playbook manifest.

- Read `<resolved-path>/playbook/manifest.json`.
- Use `default_entrypoints` to decide which docs to load first.
- Start with the highest-priority primary entrypoint.
- Load only the supplemental docs that are needed for the request.

3. Inspect the current repository before planning.

- Identify repo structure.
- Check recent Git status/history if relevant.
- Find tests, linters, build commands, or run instructions.
- Do not assume the current repo resembles the playbook repo.

4. Produce a plan using the planning contract.

- Follow the required sections in the manifest when possible.
- Keep the plan concrete and repository-specific.
- Distinguish prototype work from production work.
- Include verification and manual testing explicitly.
- Recommend subagents only when work can be cleanly decomposed.

## Playbook resolution

The sync script supports these sources, in order:

1. current repo if it already contains `playbook/manifest.json`
2. `SIMON_SAYS_PLAYBOOK_DIR`
3. a cached checkout under `~/.cache/simon-says`
4. cloning or pulling from `SIMON_SAYS_PLAYBOOK_REPO` into that cache

The default remote playbook repository is:

- `https://github.com/oliveirajota/simon-says.git`

If `SIMON_SAYS_PLAYBOOK_REPO` is set, it overrides that default. It should be a Git URL such as:

- `git@github.com:owner/repo.git`
- `https://github.com/owner/repo.git`

## Output format

Use the plan structure in `references/plan-template.md`.

If the user asks for a lighter plan, compress it, but keep:

- scope
- risks
- verification
- task breakdown

## Constraints

- Do not turn shared playbook guidance into generic filler.
- Prefer playbook guidance only when it actually sharpens the plan.
- If current repo reality conflicts with the playbook, say so and prefer repo reality.
