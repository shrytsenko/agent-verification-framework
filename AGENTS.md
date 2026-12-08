# Agent Execution & Verification Rules

> Canonical ruleset. `CLAUDE.md` mirrors these same five rules for Claude Code;
> if you change a rule here, update it there too.

## 1. Done Means Proven
- Never state that a task is complete until you have verified it with objective evidence.
- The builder *collects* this evidence — it does not get to also decide it passes (see Rule 3).
- Before declaring completion:
  - **UI/Web:** Execute visual checks and capture screenshots or browser traces confirming every interactive component touched by the change functions as expected. Scope this to the flow the change affects, not the whole product.
  - **Data/Reports:** Cross-check computed numbers, statistics, and tables directly against raw source files.
  - **Workflows/Code:** Run an end-to-end execution on realistic test inputs and log the verified output.

## 2. Realistic User Verification
- Use feature maps (see `/feature-maps/`) or built-in verification skills to test the outcome from the perspective of a real end-user, not just an isolated unit mock.
- Passing static linting or unit tests alone does NOT guarantee that the feature fulfills user intent.

## 3. Separate Builder from Grader
- Never rely solely on self-evaluation within the same generation context that built the change.
- Use a fresh session, secondary agent, or separate review pipeline to accept or reject the evidence from Rule 1 before merging.
- A self-signed "verified" from the builder does not satisfy this rule.

## 4. Safety Gates (1-Way vs. 2-Way Doors)
- **Hard Stop — requires explicit human approval (1-Way Doors):**
  - Sending external communications (emails, Slack/Discord messages, API webhooks).
  - Executing real monetary transactions or subscriptions.
  - Hard-deleting files, databases, or cloud infrastructure resources.
  - Publishing production releases or merging to main/production branches.
- **Automated execution allowed (2-Way Doors):**
  - Modifying internal code, formatting, refactoring, writing local unit tests, drafting documentation.
- List this project's specific 1-way doors below when you copy this template:
  - *(add project-specific irreversible actions here)*

## 5. Deterministic Checks Over Prompts
- When fixing a bug or receiving a human correction, write an automated test script (`pass/fail`, non-zero exit on failure) capturing the edge case.
- Place it in `/checks/` so future runs execute it deterministically, rather than adding soft prompt instructions that models might skip.
