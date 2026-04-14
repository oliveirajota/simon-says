# Plan Template

Use this structure by default when generating a development plan from the shared playbook:

## Objective

- What the change is supposed to accomplish.

## Current Context

- Current repo state that matters.
- Existing test/build/run signals.
- Any recent changes or constraints discovered.

## Affected Areas

- Likely files, modules, services, or workflows involved.

## Assumptions

- Assumptions being made due to incomplete local context.

## Risks

- Behavioral regression risks.
- Security or data exposure risks.
- Review or rollout risks.

## Verification

- Automated checks to run.
- Evidence required to trust the result.

## Manual Testing

- Human checks to perform if behavior matters.

## Task Breakdown

- Small reviewable steps in the recommended execution order.

## Execution Mode

- Single agent or subagents.
- If subagents are useful, explain the clean ownership split.

## Done Criteria

- What must be true before the work should be considered complete.
