# PRAGs · Project Runtime and Agent Governance

PRAGs is a local, Markdown-first control plane for projects worked on by humans
and AI agents. It keeps authority, current state, evidence, work contracts and
handoffs recoverable without depending on one chat, model or vendor.

PRAG does not replace Git, backups, issue tracking, specifications or runtime
databases. It connects those systems and answers a different set of questions:

- What is true now?
- Which inputs are facts, ideas, hypotheses or approved decisions?
- Who may do what, within which scope?
- What evidence proves the result?
- How can a fresh agent resume without rereading the entire history?

## Two compatible schemas

- **v1:** compact project memory and one accountable director.
- **v2:** additive authority firewall, adaptive coordination and explicit work,
  result and run contracts.

Existing v1 projects remain valid. New projects default to v2.

## Quick start

`<PRAG_ROOT>` is the folder where you put this `completo/` directory.

1. Start intake with
   [`00-coordination/COORDINATOR_START_PROMPT.md`](00-coordination/COORDINATOR_START_PROMPT.md).
2. Create the project:

   ```powershell
   <PRAG_ROOT>\02-tools\New-PragProject.ps1 -Name "Project name" -Kind software
   ```

3. Bootstrap from the new project's `START_HERE.md`.
4. Validate it:

   ```powershell
   powershell -NoProfile -ExecutionPolicy Bypass -File <PRAG_ROOT>\02-tools\Test-PragProject.ps1 `
     -ProjectPath <PRAG_ROOT>\projects\project-name -Strict
   ```


## Adaptive operating model

PRAG does not require a permanent hierarchy. Choose the smallest topology that
fits each work item:

- `single` for coherent or write-heavy work;
- `hub_spoke` for independent read-only investigation plus synthesis;
- `peer_handoff` for sequential specialist work;
- `blackboard` for competing hypotheses that need reconciliation;
- `hybrid` only when phases genuinely differ.

Every run has one temporary steward and every canonical surface has one writer.
That provides accountability without turning the steward into strategic
authority or creating decorative layers of managers.

## Repository layout

```text
00-coordination/   intake and activation prompts
01-templates/      v1-compatible and v2 project templates
02-tools/          scaffolding and validation
projects/          one folder per real project
```

## Non-negotiables

- Chat is input, not durable authority.
- An idea, example or preference does not change scope or strategy.
- Current-state files override old logs; dated decisions override inference.
- One canonical fact has one canonical home.
- One writer owns each shared state surface during a run.
- Completion requires proportionate evidence and validation.
- Never store credentials, private keys, recovery phrases or raw secrets.
- Multi-agent work must earn its coordination and token cost.

## Recovery path

Read, in order:

1. `START_HERE.md`
2. `PRAG_MANIFEST.md` when present
3. `CURRENT_STATE.md`
4. `PROJECT_CONTRACT.md`
5. `COORDINATION_POLICY.md` and the active work item when present
6. only the topic, result or handoff explicitly referenced

Then act only within the recorded authority.
