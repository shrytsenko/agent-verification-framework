# 🛡️ AI Verification Rules & Agent Framework

> **Shift from prompt tweaking to rigorous work verification.**  
> Based on modern AI engineering standards from SpaceX (Grockbot team), Anthropic, and leading open-source maintainers.

---

## 📌 Overview

As the cost of generating plausible code and assets has collapsed, the cost of verifying whether to trust that output remains unchanged. Modern AI development requires shifting **up to 70% of your token budget from generation to verification**. 

This repository provides a standardized framework, ruleset template (`AGENTS.md` / `CLAUDE.md`), and guidelines to make AI agents verify their work deterministically before declaring a task "done".

---

## 🚀 The 5 Core Verification Rules

### 1. Done Means Proven
An agent cannot mark a task as finished simply by passing standard type checks or units. 
* **UI/Web:** The agent must capture visual evidence (screenshots, recording) showing that elements and links render correctly.
* **Data & Reports:** Every number in a summary must be cross-checked against the raw source.
* **Automation:** End-to-end execution must be proven with actual sample outputs.

### 2. Test Like a Real User
Static tests can still pass while missing intent. Agents must use what they built as a real human would:
* Utilize **Feature Maps** (user-centric mappings of application features) to navigate applications accurately.
* Run `/verify` flows and save successful steps into reusable project skills.

### 3. Separate the Builder from the Grader
Agents skew positive when evaluating their own work and often write tests that repeat their code.
* Run a separate agent, model, or fresh context session (`/codereview`) to audit pull requests and generated artifacts.
* Never let the generative context judge its own output.

### 4. Classify 1-Way vs. 2-Way Doors
Not all actions carry the same risk.
* **1-Way Doors (Hard Human Stop):** Irreversible actions such as sending emails to subscribers, deleting databases/files, processing real payments, or deploying to production.
* **2-Way Doors (Automated Execution):** Reversible actions like internal formatting, local refactoring, or generating draft content.

### 5. Turn Corrections into Deterministic Checks
Do not just append instructions to your system prompt when an agent fails.
* Convert bug fixes and human feedback directly into **automated executable test scripts** that yield explicit `pass/fail` statuses.
* Prevent regressions objectively rather than relying on prompts that models might skip.

---

## 📁 Repository Structure

```text
.
├── AGENTS.md               # Production-ready prompt instruction template
├── CLAUDE.md               # Config template for Claude Code / Claude CLI
├── feature-maps/           # User-centric maps for visual/E2E verification
├── checks/                 # Deterministic regression test scripts (pass/fail)
└── README.md
```

---

## 🛠️ Quick Start Guide

1. **Copy the Template:** Copy `AGENTS.md` or `CLAUDE.md` into the root of your target project.
2. **Define 1-Way Doors:** List all high-stakes actions specific to your project under the `Safety Gates` section.
3. **Add Feature Maps:** Document key user journeys in `/feature-maps/` for visual verification.
4. **Implement Deterministic Checks:** Place executable tests in `/checks/` whenever a correction occurs.

---

## 📊 Impact & Results

* **Higher Throughput:** Enables shipping thousands of verified pull requests without escalating error rates.
* **Reduced Reverts:** Maintains a low revert rate (~0.5%) even during high-volume AI automation.
* **No AI Slop:** Replaces vague prompts with objective validation gates.

---

## 📜 References & Acknowledgments
Inspired by insights shared by Lauren Tan (SpaceX Grockbot Team), Boris Cherny (Anthropic Claude Code), Lori Voss (npm), and Armin Ronacher (Flask).
