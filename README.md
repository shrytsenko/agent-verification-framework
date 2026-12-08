# 🛡️ AI Verification Rules & Agent Framework

> **Shift from prompt tweaking to rigorous work verification.**  
> Inspired by ideas shared in public talks by engineers at SpaceX (Grok Bot team), Anthropic, and leading open-source maintainers — see [References & Acknowledgments](#-references--acknowledgments).

---

## 📌 Overview

As the cost of generating plausible code and assets has collapsed, the cost of verifying whether to trust that output remains unchanged. The talks referenced below argue for shifting a large share of your token budget from generation to verification — the exact ratio depends on your project and risk tolerance.

This repository provides a standardized framework, ruleset template (`AGENTS.md` / `CLAUDE.md`), and guidelines to make AI agents verify their work deterministically before declaring a task "done".

---

## 🚀 The 5 Core Verification Rules

### 1. Done Means Proven
An agent cannot mark a task as finished simply by passing standard type checks or units.
* **UI/Web:** The agent must capture visual evidence (screenshots, recording) showing that the elements and links touched by the change render correctly.
* **Data & Reports:** Every number in a summary must be cross-checked against the raw source.
* **Automation:** End-to-end execution must be proven with actual sample outputs.
* This evidence is *collected* by the agent that built the change — it is not self-graded. See Rule 3.

### 2. Realistic User Verification
Static tests can still pass while missing intent. Agents must use what they built as a real human would:
* Utilize **Feature Maps** (user-centric mappings of application features, see `/feature-maps/`) to navigate applications accurately.
* Optionally, save a verification flow that works as a reusable skill/command in your own project once you've adopted this template — this repo doesn't ship one.

### 3. Separate the Builder from the Grader
Agents skew positive when evaluating their own work and often write tests that repeat their code.
* Run a separate agent, model, or fresh context session to audit pull requests and generated artifacts — a project-specific code review command works well here.
* Never let the generative context judge its own output.

### 4. Safety Gates (1-Way vs. 2-Way Doors)
Not all actions carry the same risk.
* **1-Way Doors (Hard Human Stop):** Irreversible actions such as sending emails to subscribers, deleting databases/files, processing real payments, or deploying to production.
* **2-Way Doors (Automated Execution):** Reversible actions like internal formatting, local refactoring, or generating draft content.

This section is called **"Safety Gates"** in both `AGENTS.md` and `CLAUDE.md` — use that exact heading when you customize the list of project-specific 1-way doors.

### 5. Turn Corrections into Deterministic Checks
Do not just append instructions to your system prompt when an agent fails.
* Convert bug fixes and human feedback directly into **automated executable test scripts** that yield explicit `pass/fail` statuses.
* Prevent regressions objectively rather than relying on prompts that models might skip.

---

## 📁 Repository Structure

```text
.
├── AGENTS.md               # Canonical ruleset (production-ready prompt instructions)
├── CLAUDE.md               # Same ruleset, formatted for Claude Code / Claude CLI
├── feature-maps/           # User-centric maps for visual/E2E verification (see example-login.md)
├── checks/                 # Deterministic regression test scripts, pass/fail (see example-check.sh)
└── README.md
```

`AGENTS.md` is the source of truth for the five rules; `CLAUDE.md` mirrors it. If you edit one, edit the other.

---

## 🛠️ Quick Start Guide

1. **Copy the Templates:** Copy `AGENTS.md` and `CLAUDE.md` into the root of your target project.
2. **Replace the Commands:** In `CLAUDE.md`, swap the `<LINT_COMMAND>` / `<TEST_COMMAND>` / `<E2E_COMMAND>` placeholders for this project's real commands.
3. **Define 1-Way Doors:** List all high-stakes actions specific to your project under the `Safety Gates` section in both files.
4. **Add Feature Maps:** Document key user journeys in `/feature-maps/` for visual verification — start from `feature-maps/example-login.md`.
5. **Implement Deterministic Checks:** Place executable pass/fail tests in `/checks/` whenever a correction occurs — start from `checks/example-check.sh`.

---

## 📊 Reported Elsewhere

These figures are cited in the talks below, not measured by this repo:

* High-volume teams have reported shipping thousands of verified pull requests without escalating error rates.
* Some teams report revert rates around ~0.5% even during high-volume AI automation.

Treat them as motivation for the five rules, not as a result this framework guarantees.

---

## 📜 References & Acknowledgments
Inspired by ideas shared by Lauren Tan (SpaceX, Grok Bot team), Boris Cherny (Anthropic, Claude Code), Laurie Voss (npm), and Armin Ronacher (Flask).
