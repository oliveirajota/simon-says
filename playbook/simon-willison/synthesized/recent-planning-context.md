# Simon Willison Recent Planning Context

Scope for this document:

- source window: November 1, 2025 through April 13, 2026
- source set: Simon Willison's blog and guide material only
- purpose: this is the planning context we should consult when creating development plans and later when designing a Codex CLI planning skill

## Why this source window matters

This is the period Simon himself describes as the post-inflection-point era for coding agents: the time when the models became reliable enough to materially change software workflow, not just autocomplete code faster.

For our purposes, this window is the most useful because it focuses on:

- how to work with coding agents day to day
- how to design safe and effective agent loops
- what to verify
- how to use subagents
- how to keep humans in charge of judgment and review

## Primary sources to use in our planning process

### 1. Code research projects with async coding agents like Claude Code and Codex

- date: November 6, 2025
- URL: https://simonwillison.net/2025/Nov/6/async-code-research/

Why it matters:

- establishes a strong pattern for using agents as researchers, not just implementers
- argues that executable experiments are a better way to answer technical questions than speculation
- recommends dedicated GitHub repositories for research tasks
- shows when broader permissions are acceptable: only in non-sensitive, isolated repos

How we should use it:

- for unknowns, ask the agent to run a research task before proposing a committed implementation plan
- prefer proof-by-code for technical decisions when feasible
- keep research outputs in a reusable repository

### 2. Six coding agents at once

- date: November 11, 2025
- URL: https://simonwillison.net/2025/Nov/11/six-coding-agents-at-once/

Why it matters:

- shows how parallel agents can help on repeated, bounded tasks
- reinforces that parallelism works best when tasks are independent and easy to review afterward

How we should use it:

- parallelize only when the work is clearly decomposed
- avoid overlapping agent ownership
- do not confuse “more agents” with “better planning”

### 3. Introducing Showboat and Rodney, so agents can demo what they’ve built

- date: February 10, 2026
- URL: https://simonwillison.net/2026/Feb/10/showboat-and-rodney/

Why it matters:

- reinforces that generated code needs demonstration and verification
- shifts emphasis from “the agent says it works” to “show me it working”

How we should use it:

- ask for runnable demos, screenshots, recordings, or test evidence where appropriate
- plans should specify what kind of proof the final result needs

### 4. Writing about Agentic Engineering Patterns

- date: February 23, 2026
- URL: https://simonwillison.net/2026/Feb/23/agentic-engineering-patterns/

Why it matters:

- this is the gateway to the structured guide
- it marks the point where Simon moved from isolated notes to a coherent operating model

How we should use it:

- treat the guide below as the main canonical recent source for planning behavior

## Core guide chapters we should encode into our planning workflow

### Red/green TDD

- date: February 24, 2026
- URL: https://simonwillison.net/guides/agentic-engineering-patterns/red-green-tdd/

Planning use:

- plans should specify tests before implementation when possible
- agents should be instructed to make tests fail first, then pass
- verification is part of implementation, not an afterthought

### First run the tests

- date: February 24, 2026
- URL: https://simonwillison.net/guides/agentic-engineering-patterns/first-run-the-tests/

Planning use:

- every session should start by finding and running the existing test or check command
- plans should begin from current repo health, not assumptions

### Linear walkthroughs

- date: February 25, 2026
- URL: https://simonwillison.net/guides/agentic-engineering-patterns/linear-walkthroughs/

Planning use:

- before changing unfamiliar or critical code, generate a walkthrough of the relevant path
- plans should include understanding work when the area is complex

### Interactive explanations

- date: February 28, 2026
- URL: https://simonwillison.net/guides/agentic-engineering-patterns/interactive-explanations/

Planning use:

- when complexity is visual or algorithmic, ask for an explanation artifact instead of just prose
- use this to reduce cognitive debt before planning larger changes

### Anti-patterns: things to avoid

- date: March 4, 2026
- URL: https://simonwillison.net/guides/agentic-engineering-patterns/anti-patterns/

Planning use:

- plans should bias toward smaller reviewable changes
- avoid giant agent-generated diffs with weak human review
- explicitly separate prototype-grade from production-grade work

### Agentic manual testing

- date: March 6, 2026
- URL: https://simonwillison.net/guides/agentic-engineering-patterns/agentic-manual-testing/

Planning use:

- plans should include manual validation when behavior matters
- automated tests alone are not enough for many product changes

### How coding agents work

- date: March 16, 2026
- URL: https://simonwillison.net/guides/agentic-engineering-patterns/how-coding-agents-work/

Planning use:

- understand that coding agents operate by iterating through tools, files, commands, and observations
- write plans that fit how agents actually work: concrete steps, concrete evidence, bounded scope

### Subagents

- date: March 17, 2026
- URL: https://simonwillison.net/guides/agentic-engineering-patterns/subagents/

Planning use:

- use subagents for scoped exploration or parallel side work
- avoid subagents when ownership overlaps or the main task is too tightly coupled

### Using Git with coding agents

- date: March 21, 2026
- URL: https://simonwillison.net/guides/agentic-engineering-patterns/using-git-with-coding-agents/

Planning use:

- plans should include Git-based checkpoints, review strategy, and change isolation
- recent history should be part of planning context

### Prompts I use

- created: February 28, 2026
- last modified in this review window: April 2, 2026
- URL: https://simonwillison.net/guides/agentic-engineering-patterns/prompts/

Planning use:

- maintain a prompt library for recurring tasks
- use custom instructions and small examples to shape agent output
- preserve prompts that repeatedly work well

## Operating rules we should adopt from this material

- Start from repo reality.
- Run tests or checks first.
- Generate walkthroughs before changing unfamiliar code.
- Treat research tasks as code-backed experiments.
- Keep tasks small enough to review.
- Use subagents only for bounded work.
- Require explicit verification for each task.
- Distinguish prototype confidence from production confidence.
- Save useful examples, prompts, and research outputs.
- Prefer isolated environments when agent autonomy increases.

## What this context says our plans should contain

Each development plan should include:

- goal
- scope
- likely files or subsystems
- risks
- verification steps
- manual testing needs
- whether research is needed first
- whether subagents are appropriate
- review checkpoints

## Important limitation in this recent window

The specific “starter project template” idea appears more clearly in older Simon material and in the podcast transcript than in the November 2025 to April 2026 blog window.

So for template-specific guidance, we should keep using:

- [podcast-development-takeaways.md](/home/jota/workspaces/ai-skills-builder/playbook/simon-willison/synthesized/podcast-development-takeaways.md)
- [agentic-planning-notes.md](/home/jota/workspaces/ai-skills-builder/playbook/simon-willison/synthesized/agentic-planning-notes.md)

The recent window is still the right primary source for:

- workflow
- planning behavior
- testing discipline
- subagent usage
- review discipline
- safety posture

## Default instruction for future planning work

When producing development plans in this repository, prefer the recent Simon Willison guidance in this order:

1. `Agentic Engineering Patterns` chapters
2. recent November 2025 to February 2026 blog posts on coding agents
3. podcast-derived notes and older template references for supplemental guidance
