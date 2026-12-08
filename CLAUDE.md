# Claude Code Project Guidelines

> Mirrors the canonical ruleset in `AGENTS.md`. Keep the two in sync.

## Build & Test Commands
> Placeholders — replace with this project's actual commands before use.
- Lint & static checks: `<LINT_COMMAND>`
- Deterministic verification suite: `<TEST_COMMAND>`
- End-to-end visual check: `<E2E_COMMAND>`

## Core Verification Rules
1. **Done Means Proven:** Never state a task is complete without objective evidence (logs, output files, visual confirmation) for the flow the change touches. The builder collects this evidence; it does not grade it (see Rule 3).
2. **Realistic User Verification:** Test features using realistic workflows and feature maps (`/feature-maps/`), not just isolated unit mocks.
3. **Separate Builder from Grader:** Never accept your own self-evaluation as sign-off. Use a fresh session, secondary agent, or separate review pipeline to accept or reject the evidence from Rule 1 before merging.
4. **Safety Gates (1-Way vs. 2-Way Doors):**
   - Ask for human confirmation before any 1-way door: external communication, real monetary transactions, hard deletes, or production releases/merges.
   - 2-way doors (internal code, formatting, local refactors, draft docs) can be done autonomously.
   - *(list this project's specific 1-way doors here)*
5. **Deterministic Checks Over Prompts:** For every fixed issue, add a pass/fail script to `/checks/` instead of relying on a prompt instruction that can be skipped.

## Code Style & Architecture
- Keep changes minimal and focused.
- Ensure every new feature includes a corresponding verification step.
