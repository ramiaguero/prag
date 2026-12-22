---
id: START-{{PROJECT_SLUG}}
status: active
updated: {{DATE}}
---

# {{PROJECT_NAME}} · start here

## Read first

1. [AGENT_PROTOCOL.md](AGENT_PROTOCOL.md)
2. [PRAG_MANIFEST.md](PRAG_MANIFEST.md), when present
3. [CURRENT_STATE.md](CURRENT_STATE.md)
4. [PROJECT_CONTRACT.md](PROJECT_CONTRACT.md)
5. [COORDINATION_POLICY.md](COORDINATION_POLICY.md), when present
6. [ACTIVE_PLAN.md](ACTIVE_PLAN.md)
7. Only the active work item, result or handoff named there.

## Project in one sentence

{{PROJECT_DESCRIPTION}}

## Fast orientation

- Schema: `2`
- Current phase: `intake`
- Accountable integrator: `unassigned`
- State writer: `unassigned`
- Source of truth: `define in PROJECT_CONTRACT.md`
- Required validation: `define in PROJECT_CONTRACT.md`
- Protected boundaries: `define in PROJECT_CONTRACT.md`

## Memory routing

- Authority and acceptance: `PROJECT_CONTRACT.md`
- Current truth: `CURRENT_STATE.md`
- Coordination rules: `COORDINATION_POLICY.md`
- Current work index: `ACTIVE_PLAN.md`
- Work contracts: `work/`
- Agent outputs: `work/results/`
- Material input signals: `signals/`
- Run envelopes and budgets: `runs/`
- Durable choices: `DECISIONS.md`
- Domain knowledge: `topics/`
- Dated evidence: `sessions/`
- Responsibility transfers: `handoffs/`
- Superseded material: `archive/`

Do not start from a session log or bulk-read history unless the active work
contract explicitly sends you there.
