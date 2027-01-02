---
name: studio-l2-review
description: Handle L2 spot-checked studio actions across content, dev, and ops agents with mandatory three-sentence change logs.
---

# studio-l2-review

Execute quasi-external or shared internal studio actions that are traceable and reversible, attaching a mandatory three-sentence audit summary for human spot-checking.

## When to Use

- Content: preparing final-ready publish drafts, asset packs, or social media schedules.
- Dev: submitting Draft PRs, editing non-core documentation, or adding non-blocking validation rules.
- Ops: sending internal follow-ups, adjusting non-critical path schedules, or drafting customer reply templates.

## Steps

1. Confirm the request is L2 (reversible, logged, no external binding commitment or production impact). If it crosses into L3, stop and switch to `studio-l3-approval`.
2. Assign the owning line (`content`, `dev`, or `ops`) and validate required task card fields (`task_id`, `goal`, `acceptance_criteria`, `constraints`).
3. Produce the line-specific deliverable and ensure all unverified facts are explicitly marked `[待核实]`.
4. Append the mandatory three-sentence change log:
   - **What changed**: exact files, drafts, or schedules modified.
   - **Why changed**: goal or task ID driving the update.
   - **How to rollback**: exact command, revert step, or backup state.
5. Set task status to `REVIEW` so the controller can spot-check when needed.

## Gotchas

- Never omit the rollback step in the three-sentence summary.
- Track rejection count strictly; on the 2nd rejection, stop agent-to-agent edits and escalate to `studio-l3-approval`.
