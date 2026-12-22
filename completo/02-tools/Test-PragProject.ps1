[CmdletBinding()]
param(
    [Parameter(Mandatory)]
    [string]$ProjectPath,
    [switch]$Strict
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$errors = [System.Collections.Generic.List[string]]::new()
$warnings = [System.Collections.Generic.List[string]]::new()

function Get-RelativePragPath {
    param([string]$FullPath, [string]$Root)
    return $FullPath.Substring($Root.TrimEnd('\').Length).TrimStart('\')
}

function Get-PragMetadata {
    param([string]$Content)
    $metadata = @{}
    if (-not $Content.StartsWith('---')) { return $metadata }
    $lines = $Content -split "`r?`n"
    for ($i = 1; $i -lt $lines.Count; $i++) {
        if ($lines[$i].Trim() -eq '---') { break }
        if ($lines[$i] -match '^([A-Za-z0-9_]+):\s*(.*)$') {
            $metadata[$matches[1]] = $matches[2].Trim().Trim('"').Trim("'")
        }
    }
    return $metadata
}

function Require-Metadata {
    param(
        [hashtable]$Metadata,
        [string[]]$Fields,
        [string]$RelativePath,
        [System.Collections.Generic.List[string]]$ErrorList
    )
    foreach ($field in $Fields) {
        if (-not $Metadata.ContainsKey($field) -or [string]::IsNullOrWhiteSpace([string]$Metadata[$field])) {
            $ErrorList.Add("Missing metadata '$field': $RelativePath")
        }
    }
}

if (-not (Test-Path -LiteralPath $ProjectPath -PathType Container)) {
    throw "Project path does not exist: $ProjectPath"
}
$ProjectPath = (Resolve-Path -LiteralPath $ProjectPath).Path

$requiredFiles = @(
    'START_HERE.md',
    'AGENT_PROTOCOL.md',
    'CURRENT_STATE.md',
    'PROJECT_CONTRACT.md',
    'PROJECT_INIT_BRIEF.md',
    'DIRECTOR_ACTIVATION_PROMPT.md',
    'DECISIONS.md',
    'ACTIVE_PLAN.md',
    'SOURCES.md'
)
$requiredDirectories = @('topics', 'sessions', 'handoffs', 'archive')

$manifestPath = Join-Path $ProjectPath 'PRAG_MANIFEST.md'
$schemaVersion = 1
if (Test-Path -LiteralPath $manifestPath -PathType Leaf) {
    $manifestContent = Get-Content -LiteralPath $manifestPath -Raw -Encoding utf8
    $manifestMetadata = Get-PragMetadata $manifestContent
    if ($manifestMetadata.ContainsKey('schema_version')) {
        $parsedVersion = 0
        if (-not [int]::TryParse([string]$manifestMetadata['schema_version'], [ref]$parsedVersion)) {
            $errors.Add('PRAG_MANIFEST.md has a non-numeric schema_version.')
        } else {
            $schemaVersion = $parsedVersion
        }
    } else {
        $errors.Add('PRAG_MANIFEST.md is missing schema_version.')
    }
}

if ($schemaVersion -eq 2) {
    $requiredFiles += @('PRAG_MANIFEST.md', 'COORDINATION_POLICY.md')
    $requiredDirectories += @('signals', 'work', 'work\results', 'runs')
} elseif ($schemaVersion -ne 1) {
    $errors.Add("Unsupported PRAG schema_version: $schemaVersion")
}

foreach ($relativePath in $requiredFiles) {
    $fullPath = Join-Path $ProjectPath $relativePath
    if (-not (Test-Path -LiteralPath $fullPath -PathType Leaf)) {
        $errors.Add("Missing required file: $relativePath")
        continue
    }
    $content = Get-Content -LiteralPath $fullPath -Raw -Encoding utf8
    $metadata = Get-PragMetadata $content
    if ($metadata.Count -eq 0) {
        $warnings.Add("Missing YAML-style metadata header: $relativePath")
    } else {
        Require-Metadata $metadata @('id', 'status') $relativePath $errors
    }
}

foreach ($relativePath in $requiredDirectories) {
    if (-not (Test-Path -LiteralPath (Join-Path $ProjectPath $relativePath) -PathType Container)) {
        $errors.Add("Missing required directory: $relativePath")
    }
}

$allMarkdown = @(Get-ChildItem -LiteralPath $ProjectPath -Recurse -File -Filter '*.md')
$seenIds = @{}
$actualRecords = @()

foreach ($file in $allMarkdown) {
    $relative = Get-RelativePragPath $file.FullName $ProjectPath
    $content = Get-Content -LiteralPath $file.FullName -Raw -Encoding utf8
    $metadata = Get-PragMetadata $content

    if ($content -match '\{\{[A-Z_]+\}\}') {
        $warnings.Add("Unresolved template token in: $relative")
    }

    $isTemplateFile = $file.Name -like '*_TEMPLATE.md'
    if ($isTemplateFile) {
        if ($schemaVersion -eq 2 -and (-not $metadata.ContainsKey('status') -or $metadata['status'] -ne 'template')) {
            $errors.Add("Template must use status 'template': $relative")
        }
        continue
    }

    $actualRecords += [pscustomobject]@{
        File = $file
        Relative = $relative
        Content = $content
        Metadata = $metadata
    }

    if ($metadata.ContainsKey('id')) {
        $id = [string]$metadata['id']
        if ($seenIds.ContainsKey($id)) {
            $errors.Add("Duplicate record id '$id': $relative and $($seenIds[$id])")
        } else {
            $seenIds[$id] = $relative
        }
    }

    foreach ($key in $metadata.Keys) {
        if ([string]$metadata[$key] -eq 'unassigned') {
            $warnings.Add("Unresolved active metadata '${key}: unassigned': $relative")
        }
    }
}

if ($schemaVersion -eq 2) {
    $signalKinds = @('idea', 'example', 'preference', 'observation', 'question', 'request', 'proposal', 'decision', 'approval', 'correction', 'constraint', 'revocation')
    $epistemicKinds = @('observed', 'sourced_fact', 'inference', 'assumption', 'hypothesis', 'recommendation')
    $authorityEffects = @('none', 'task_scope', 'contract_change', 'external_action', 'financial_action', 'revocation')
    $recordStatuses = @('captured', 'triaged', 'promoted', 'rejected', 'superseded')
    $workStatuses = @('draft', 'ready', 'active', 'blocked', 'done', 'accepted', 'rejected')
    $topologies = @('single', 'hub_spoke', 'peer_handoff', 'blackboard', 'hybrid')
    $risks = @('low', 'medium', 'high', 'critical')
    $modelTiers = @('economy', 'frontier', 'mixed')

    foreach ($record in $actualRecords) {
        $relative = $record.Relative
        $metadata = $record.Metadata

        if ($record.File.DirectoryName -eq (Join-Path $ProjectPath 'signals')) {
            Require-Metadata $metadata @('id', 'status', 'captured_at', 'captured_by', 'signal_kind', 'epistemic_kind', 'authority_effect', 'source_ref', 'decision_ref') $relative $errors
            if ($metadata.ContainsKey('signal_kind') -and $signalKinds -notcontains $metadata['signal_kind']) {
                $errors.Add("Invalid signal_kind in: $relative")
            }
            if ($metadata.ContainsKey('epistemic_kind') -and $epistemicKinds -notcontains $metadata['epistemic_kind']) {
                $errors.Add("Invalid epistemic_kind in: $relative")
            }
            if ($metadata.ContainsKey('authority_effect') -and $authorityEffects -notcontains $metadata['authority_effect']) {
                $errors.Add("Invalid authority_effect in: $relative")
            }
            if ($metadata.ContainsKey('status') -and $recordStatuses -notcontains $metadata['status']) {
                $errors.Add("Invalid signal status in: $relative")
            }
            if ($metadata.ContainsKey('signal_kind') -and @('idea', 'example', 'preference') -contains $metadata['signal_kind']) {
                if (-not $metadata.ContainsKey('authority_effect') -or $metadata['authority_effect'] -ne 'none') {
                    $errors.Add("Non-binding signal has authority in: $relative")
                }
            }
            if ($metadata.ContainsKey('signal_kind') -and @('decision', 'approval', 'revocation') -contains $metadata['signal_kind']) {
                Require-Metadata $metadata @('authorized_by', 'scope', 'source_ref', 'captured_at', 'decision_ref') $relative $errors
            }
        }

        if ($record.File.DirectoryName -eq (Join-Path $ProjectPath 'work')) {
            Require-Metadata $metadata @('id', 'status', 'kind', 'topology', 'risk', 'authority_ref', 'model_tier', 'write_scope', 'merge_owner', 'result_refs', 'created', 'updated') $relative $errors
            if ($metadata.ContainsKey('status') -and $workStatuses -notcontains $metadata['status']) {
                $errors.Add("Invalid work status in: $relative")
            }
            if ($metadata.ContainsKey('topology') -and $topologies -notcontains $metadata['topology']) {
                $errors.Add("Invalid topology in: $relative")
            }
            if ($metadata.ContainsKey('risk') -and $risks -notcontains $metadata['risk']) {
                $errors.Add("Invalid risk in: $relative")
            }
            if ($metadata.ContainsKey('model_tier') -and $modelTiers -notcontains $metadata['model_tier']) {
                $errors.Add("Invalid model_tier in: $relative")
            }
            if ($metadata.ContainsKey('status') -and @('ready', 'active', 'done', 'accepted') -contains $metadata['status']) {
                foreach ($heading in @('## Outcome', '## Non-goals', '## Deliverable', '## Acceptance', '## Validation', '## Status and evidence')) {
                    if ($record.Content -notmatch [regex]::Escape($heading)) {
                        $errors.Add("Work item missing '$heading': $relative")
                    }
                }
                if ($metadata['write_scope'] -eq '[]') {
                    $errors.Add("Executable work item has empty write_scope: $relative")
                }
            }
            if ($metadata.ContainsKey('status') -and @('done', 'accepted') -contains $metadata['status'] -and $metadata['result_refs'] -eq '[]') {
                $errors.Add("Completed work item has no result_refs: $relative")
            }
        }

        if ($record.File.DirectoryName -eq (Join-Path $ProjectPath 'work\results')) {
            Require-Metadata $metadata @('id', 'status', 'work_item', 'agent', 'role', 'evidence', 'validation', 'created') $relative $errors
            if ($metadata.ContainsKey('status') -and @('partial', 'complete', 'blocked', 'disputed') -notcontains $metadata['status']) {
                $errors.Add("Invalid result status in: $relative")
            }
        }

        if ($record.File.DirectoryName -eq (Join-Path $ProjectPath 'runs')) {
            Require-Metadata $metadata @('id', 'status', 'work_item', 'topology', 'steward', 'participants', 'model_tier', 'budget', 'max_depth', 'context_pack', 'stop_conditions', 'created') $relative $errors
            if ($metadata.ContainsKey('topology') -and $topologies -notcontains $metadata['topology']) {
                $errors.Add("Invalid run topology in: $relative")
            }
            if ($metadata.ContainsKey('max_depth') -and [string]$metadata['max_depth'] -ne '1') {
                $warnings.Add("Run delegation depth is not 1: $relative")
            }
        }
    }
}

$secretPatterns = @(
    '(?im)(api[_-]?key|secret|password|token|private[_ -]?key|seed[_ -]?phrase|mnemonic)\s*[:=]\s*[^\s<]{12,}',
    '(?m)-----BEGIN (RSA |EC |OPENSSH )?PRIVATE KEY-----',
    '(?im)\b0x[a-f0-9]{64}\b'
)
foreach ($record in $actualRecords) {
    foreach ($pattern in $secretPatterns) {
        if ($record.Content -match $pattern) {
            $errors.Add("Possible credential or private-key material in Markdown: $($record.Relative)")
            break
        }
    }
}

foreach ($warning in $warnings) { Write-Warning $warning }
if ($Strict -and $warnings.Count -gt 0) {
    $errors.Add('Strict mode treats warnings as errors.')
}
if ($errors.Count -gt 0) {
    $errors | ForEach-Object { Write-Error $_ }
    throw "PRAG project validation failed with $($errors.Count) error(s)."
}

Write-Host "PRAG v$schemaVersion project valid: $ProjectPath"
if ($warnings.Count -gt 0) {
    Write-Host "Completed with $($warnings.Count) warning(s)."
}
