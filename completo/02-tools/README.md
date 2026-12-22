# PRAG local tools

## Create a project

New projects use the additive v2 schema:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File <PRAG_ROOT>\02-tools\New-PragProject.ps1 `
  -Name "My Project" -Kind software
```

Existing v1 projects remain valid; the scaffolder does not create new v1 nests.

## Validate

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File <PRAG_ROOT>\02-tools\Test-PragProject.ps1 `
  -ProjectPath <PRAG_ROOT>\projects\my-project -Strict
```

v1 validation checks structure, template tokens and secret-like values. v2
also checks the manifest, coordination directories, record IDs, template
statuses, authority signals and executable work/result/run metadata.

The validator is a guardrail, not proof of product behavior. Project-specific
commands and human gates remain in `PROJECT_CONTRACT.md`.
