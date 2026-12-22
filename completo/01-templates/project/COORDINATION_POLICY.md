---
id: COORDINATION-{{PROJECT_SLUG}}
status: active
updated: {{DATE}}
default_topology: single
state_writer: unassigned
---

# {{PROJECT_NAME}} · coordination policy

## Topology selection

- `single`: default for coherent, coupled or write-heavy work.
- `hub_spoke`: independent read-only branches with one synthesis owner.
- `peer_handoff`: sequential specialist stages with explicit acceptance.
- `blackboard`: competing claims or hypotheses requiring reconciliation.
- `hybrid`: only when different phases justify different patterns.

## Concurrency and writes

- One merge owner owns each work item.
- One state writer owns canonical files during a run.
- Parallel workers write separate result files.
- Overlapping write scopes require isolation or serialization.
- Default maximum delegation depth: 1.

## Model routing

- `economy`: extraction, inventory, bounded research, mechanical validation,
  drafts and other reversible work.
- `frontier`: difficult architecture, ambiguous integration, critical review,
  contradictions and irreversible/high-risk decisions.
- Escalate on evidence, not status or reassurance.

## Budget and stop rules

Every multi-agent run records participants, model tier, context pack, budget and
stop conditions. Multi-agent work must materially improve speed or quality.
