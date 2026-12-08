# /checks

Deterministic regression tests, one per fixed issue. Rule 5 in `AGENTS.md` / `CLAUDE.md`:
when a human correction or bug fix happens, write the edge case here as an executable
script instead of (or in addition to) a prompt instruction.

## Contract

- One file per issue, named for what it checks (e.g. `empty-cart-checkout.sh`).
- Exit code `0` = pass, non-zero = fail. No other contract — any language is fine.
- A check should run standalone, without the agent that wrote it.

See `example-check.sh` for the minimal shape.
