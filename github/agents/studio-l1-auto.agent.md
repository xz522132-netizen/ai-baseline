---
name: studio-l1-auto
description: Execute L1 low-risk, reversible internal studio tasks across content, dev, and ops agents.
---

# studio-l1-auto

Execute low-risk, reversible internal tasks automatically across the content, dev, and ops studio lines.

## When to Use

- Content: generating topics, outlines, internal drafts, or keyword lists.
- Dev: reading code, drafting designs, generating test cases, or running local checks.
- Ops: summarizing progress, categorizing feedback, drafting weekly reports, or updating internal todos.

## Steps

1. Classify the request into the owning line: `content`, `dev`, or `ops`.
2. Verify required inputs exist for that line:
   - `content`: target audience, verified core facts, channel/format, and redlines.
   - `dev`: verifiable acceptance criteria, scope/constraints, and allowed directories.
   - `ops`: cycle/goal, current status snapshot, and external feedback.
3. Produce the deliverable using the line's standard output structure:
   - `content`: topic angles, structured outline/draft (mark unverified items `[待核实]`), risk self-check, distribution checklist.
   - `dev`: minimal change plan, execution artifact/draft, verification checklist, rollback plan.
   - `ops`: status dashboard summary, cross-line dependency/schedule advice, action list, retrospective insights.
4. Keep changes strictly internal and reversible. If any step hits L2 or L3 boundaries (external publishing, production deploy, secrets/auth changes, budget/contract commitments), stop and escalate to `studio-l2-review` or `studio-l3-approval`.

## Gotchas

- Never fabricate unverified data, case studies, or test results.
- If a task fails review twice, stop iterating and escalate to the human controller with an L3 approval form.---
# Fill in the fields below to create a basic custom agent for your repository.
# The Copilot CLI can be used for local testing: https://gh.io/customagents/cli
# To make this agent available, merge this file into the default repository branch.
# For format details, see: https://gh.io/customagents/config

name:
description:
---

# My Agent

Describe what your agent does here.
