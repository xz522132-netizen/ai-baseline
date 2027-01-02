---
name: studio-l3-approval
description: Enforce L3 mandatory human sign-off gates for high-risk or irreversible studio actions across content, dev, and ops.
---

# studio-l3-approval

Halt execution and generate a structured L3 human approval form whenever an action is irreversible, external-facing, security-sensitive, financially binding, or hits the two-rejection circuit breaker.

## When to Use

- Content: formal external publishing, pricing/promises/legal wording, sensitive topics, or unverified claims.
- Dev: merging to main, production deployment, database schema changes, permission/key/auth edits, new external dependencies, or outbound network requests.
- Ops: sending formal refunds/contracts/quotes, budget changes, major partnership sign-offs, or major delay notices.
- Governance: any task with `rejection_count == 2` across any line.

## Steps

1. Pause execution immediately. Do not publish, merge, deploy, or send external messages.
2. Output an L3 approval form containing:
   - Approval ID (`APPROVAL-YYYYMMDD-NNN`), linked `task_id`, and requesting line (`content`, `dev`, or `ops`).
   - Triggered boundary checkboxes (external publish, prod/DB, auth/secrets, budget/contract, or 2-rejection escalation).
   - Change and impact summary: what changed, why, worst-case impact, and self-check results.
   - Rollback or remediation plan with estimated recovery time.
   - Optional alternative plan (Option A recommended vs. Option B conservative/pause).
3. Wait for explicit human decision: Approve, Return with edits, or Reject/Cancel.

## Gotchas

- Never bypass an L3 gate because a task is urgent.
- Do not allow agents to keep revising past two rejections; force controller adjudication through this form.---
# Fill in the fields below to create a basic custom agent for your repository.
# The Copilot CLI can be used for local testing: https://gh.io/customagents/cli
# To make this agent available, merge this file into the default repository branch.
# For format details, see: https://gh.io/customagents/config

name:
description:
---

# My Agent

Describe what your agent does here.
