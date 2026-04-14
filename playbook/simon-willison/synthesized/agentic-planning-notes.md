# Simon Willison Notes for Agentic Software Planning

This document captures the most useful planning and execution patterns from Simon Willison's writing on coding agents, with emphasis on workflows that map well to Codex CLI and future skill design.

## Bottom line

Simon Willison's posts are most useful for:

- turning vague feature work into small, verifiable tasks
- improving agent reliability through tests, manual checks, and Git discipline
- reducing planning friction by generating walkthroughs, research notes, and reusable context
- parallelizing investigation and implementation without losing human review
- packaging working habits as lightweight skills or promptable instructions

They are less useful as a source of one universal process. His advice is pattern-oriented: use short prompts, strong verification loops, reusable examples, and small reviewable increments.

## What seems most applicable to our planning workflow

### 1. Plan around verification, not around one-shot prompting

His strongest recurring point is that coding agents become valuable when they can run code, tests, and checks in a loop. For planning, this means each task should include:

- the change goal
- the files or subsystem likely involved
- the verification method
- the stopping condition

Practical planning implication:

- avoid tasks like "improve auth flow"
- prefer tasks like "trace login failure, identify root cause, patch the smallest fix, run the auth tests, then summarize what changed"

Relevant sources:

- "First run the tests" (February 24, 2026)
- "Agentic manual testing" (February 24, 2026)
- "Setting up a codebase for working with coding agents" (October 25, 2025)

### 2. Start sessions by loading operational context fast

Willison recommends starting with the current test command and recent Git history. This is not just for coding. It is also a planning tactic because it gives the agent:

- current project health
- recent intent from commit messages
- likely active files and subsystems
- a sense of project scale

Good planning seed prompts from his writing:

- `First run the tests`
- `Review changes made today`
- `Discuss options for integrating changes from main`

For our future skill, this suggests a default opening phase:

1. read recent changes
2. run baseline checks
3. summarize current state
4. propose the smallest next steps

Relevant sources:

- "First run the tests" (February 24, 2026)
- "Using Git with coding agents" (February 26, 2026)

### 3. Small tasks and small PRs are a planning requirement, not just a code review preference

His anti-pattern warning is clear: do not dump huge, barely reviewed agent output on collaborators. The planning consequence is that work should be decomposed before implementation starts.

A good plan should produce tasks that are:

- narrow enough to review quickly
- independently testable
- easy to summarize
- safe to abandon or redo

This matters if we want a planning skill. The skill should bias toward:

- task slicing
- explicit risk flags
- staged implementation
- review checkpoints

Relevant source:

- "Anti-patterns: things to avoid" (March 6, 2026)

### 4. Agents are excellent scouts

One of the strongest planning patterns from Willison's later posts is using agents for reconnaissance before committing to a solution. He points to patterns like:

- ask an agent to find the sticky parts first
- ask for notes on where a feature is implemented
- ask for coverage gaps, threading issues, subprocess usage, or config paths

This is directly applicable to software planning. Before writing a plan, we can ask Codex to produce:

- a code map
- dependency and call-path notes
- likely failure modes
- missing tests
- rollout risks

These outputs are often better planning inputs than a raw code diff.

Relevant sources:

- "Embracing the parallel coding agent lifestyle" (October 5, 2025)
- "Use subagents and custom agents in Codex" (March 16, 2026)

### 5. Reusable examples are planning assets

Willison's "hoard things you know how to do" idea is one of the best inputs for a planning skill. The core idea is simple: once a team has solved a problem well, that example should become future context.

For planning, that means building a reusable library of:

- implementation examples
- issue writeups
- rollout checklists
- test patterns
- postmortem learnings
- prompts that worked

Then plans can explicitly say things like:

- base the new mocked HTTP tests on an existing example
- combine two known working patterns
- clone or inspect the reference implementation before proposing changes

Relevant source:

- "Hoard things you know how to do" (February 26, 2026)

### 6. Understanding code is part of planning, not a separate activity

Two of his most useful patterns are:

- linear walkthroughs
- interactive explanations

These matter because agent-written code can create cognitive debt. If we no longer understand the system, planning quality drops.

Planning implication:

- before large changes, generate a walkthrough of the current area
- for complex algorithms or UI flows, ask for an explanation artifact, not just prose
- save good walkthroughs because they become future planning context

This is especially relevant for legacy code, vibe-coded code, and unfamiliar subsystems.

Relevant sources:

- "Linear walkthroughs" (February 25, 2026)
- "Interactive explanations" (February 28, 2026)

### 7. Manual testing should appear in plans whenever behavior matters

Willison is explicit that passing tests is not enough. For planning, tasks should specify whether they need:

- unit tests
- integration tests
- browser checks
- API exploration with `curl`
- quick scripts for edge cases

A planning skill should probably insist on a verification section for each task, with both automated and manual checks when appropriate.

Relevant sources:

- "Agentic manual testing" (February 24, 2026)
- "Setting up a codebase for working with coding agents" (October 25, 2025)

### 8. Good tools and good error messages make plans sharper

He repeatedly points out that coding agents benefit from:

- automated tests
- linters
- formatters
- type checkers
- dev-server instructions
- detailed error messages

For planning this means we should assess the environment before promising a workflow. A plan that assumes easy validation will underperform if the repo lacks:

- a stable test command
- a runnable app
- useful assertions
- fast feedback tools

Relevant source:

- "Setting up a codebase for working with coding agents" (October 25, 2025)

### 9. Parallel agent workflows are useful, but only after the task is decomposed

Willison's posts on parallel agents and Codex subagents point toward a useful rule:

- parallelize exploration and bounded execution
- do not parallelize vague ownership

Good use cases:

- one agent maps the code path
- one agent checks tests and failure modes
- one agent drafts the smallest implementation

Bad use cases:

- three agents all "fix the bug" in overlapping ways

This is important for our future skill design. The skill should recommend parallel work only when scopes are clean and outputs can be integrated safely.

Relevant sources:

- "Embracing the parallel coding agent lifestyle" (October 5, 2025)
- "Use subagents and custom agents in Codex" (March 16, 2026)

### 10. Skills are lightweight and portable

Willison's writing on skills matters for our next phase. His main point is that skills do not need heavy infrastructure. A folder of Markdown instructions, maybe plus a few scripts, is often enough.

That aligns well with Codex CLI. For our planning skill, we should prefer:

- clear instructions over excessive framework
- optional helper scripts only where they improve reliability
- reusable prompt templates
- explicit outputs such as plan docs, task lists, and risk summaries

Relevant source:

- "Claude Skills are awesome, maybe a bigger deal than MCP" (October 16, 2025)

## Best prompt patterns to adapt later

These are not copied as a full system, but they are strong building blocks for our own planning skill:

- `First run the tests`
- `Review changes made today`
- `Discuss options for integrating changes from main`
- `Sort out this git mess for me`
- ask for a linear walkthrough of the target subsystem before planning changes
- ask for notes on where a capability is set, read, validated, or persisted
- ask the agent to explore an API or feature using `curl`, browser tooling, or a quick script
- ask one agent to scout and another to implement only after the failure mode is clear

## Proposed planning principles for our future Codex skill

If we turn these notes into a skill, the skill should likely enforce this sequence:

1. Load context

- inspect recent Git changes
- run baseline tests or checks
- summarize repository health and current work

2. Map the target area

- identify files, data flow, external dependencies, and likely risks
- produce a small code map or walkthrough when the area is unfamiliar

3. Decompose work

- split into small, reviewable tasks
- define done criteria and verification per task
- mark any task that needs manual testing or rollout care

4. Choose execution mode

- single-agent for tightly coupled work
- subagents for bounded exploration or parallel side tasks

5. Preserve useful output

- save walkthroughs, findings, and successful prompt patterns
- convert repeated process into reusable skill guidance

## What his posts do not give us directly

We should not overread his material. It does not give us:

- a complete product-planning methodology
- automatic prioritization rules for business value
- a guaranteed decomposition format for every repo
- a substitute for human code review or technical judgment

What it does give us is a strong operating model for agent-assisted engineering work: short prompts, strong verification loops, reusable context, and disciplined decomposition.

## Sources reviewed

- Simon Willison, "OpenAI Codex" (May 16, 2025)  
  https://simonwillison.net/2025/May/16/openai-codex/
- Simon Willison, "Setting up a codebase for working with coding agents" (October 25, 2025)  
  https://simonwillison.net/2025/Oct/25/coding-agent-tips/
- Simon Willison, "Embracing the parallel coding agent lifestyle" (October 5, 2025)  
  https://simonwillison.net/2025/Oct/5/parallel-coding-agents/
- Simon Willison, "Claude Skills are awesome, maybe a bigger deal than MCP" (October 16, 2025)  
  https://simonwillison.net/2025/Oct/16/claude-skills/
- Simon Willison, "First run the tests" (February 24, 2026)  
  https://simonwillison.net/guides/agentic-engineering-patterns/first-run-the-tests/
- Simon Willison, "Agentic manual testing" (February 24, 2026)  
  https://simonwillison.net/guides/agentic-engineering-patterns/agentic-manual-testing/
- Simon Willison, "Linear walkthroughs" (February 25, 2026)  
  https://simonwillison.net/guides/agentic-engineering-patterns/linear-walkthroughs/
- Simon Willison, "Hoard things you know how to do" (February 26, 2026)  
  https://simonwillison.net/guides/agentic-engineering-patterns/hoard-things-you-know-how-to-do/
- Simon Willison, "Interactive explanations" (February 28, 2026)  
  https://simonwillison.net/guides/agentic-engineering-patterns/interactive-explanations/
- Simon Willison, "Anti-patterns: things to avoid" (March 6, 2026)  
  https://simonwillison.net/guides/agentic-engineering-patterns/anti-patterns/
- Simon Willison, "Use subagents and custom agents in Codex" (March 16, 2026)  
  https://simonwillison.net/2026/Mar/16/codex-subagents/
