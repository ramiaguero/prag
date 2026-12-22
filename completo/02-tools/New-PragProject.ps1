[CmdletBinding()]
param(
    [Parameter(Mandatory)]
    [ValidateNotNullOrEmpty()]
    [string]$Name,

    [ValidateSet('software', 'creative', 'research', 'business', 'personal', 'operations', 'other')]
    [string]$Kind = 'other',

    [string]$Description = 'Project scaffolded through PRAG.',

    [string]$Slug,

    [string]$Root
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

if (-not $Root) { $Root = Join-Path (Split-Path -Parent $PSScriptRoot) 'projects' }

function ConvertTo-PragSlug {
    param([string]$Value)

    $normalized = $Value.Normalize([Text.NormalizationForm]::FormD)
    $ascii = -join ($normalized.ToCharArray() | Where-Object {
        [Globalization.CharUnicodeInfo]::GetUnicodeCategory($_) -ne [Globalization.UnicodeCategory]::NonSpacingMark
    })
    $candidate = ($ascii.ToLowerInvariant() -replace '[^a-z0-9]+', '-' -replace '(^-+|-+$)', '')
    if ([string]::IsNullOrWhiteSpace($candidate)) {
        throw 'Could not derive a safe project slug. Supply -Slug explicitly.'
    }
    return $candidate
}

if ([string]::IsNullOrWhiteSpace($Slug)) {
    $Slug = ConvertTo-PragSlug $Name
} else {
    $Slug = ConvertTo-PragSlug $Slug
}

$projectPath = Join-Path $Root $Slug
if (Test-Path -LiteralPath $projectPath) {
    throw "Refusing to overwrite existing project path: $projectPath"
}

$pragRoot = Split-Path -Parent $PSScriptRoot
$templateRoot = Join-Path $pragRoot '01-templates\project'
$initBriefTemplate = Join-Path $pragRoot '01-templates\PROJECT_INIT_BRIEF.md'
if (-not (Test-Path -LiteralPath $templateRoot) -or -not (Test-Path -LiteralPath $initBriefTemplate)) {
    throw 'PRAG templates are missing. Run this script from a complete PRAG repository.'
}

New-Item -ItemType Directory -Path $projectPath | Out-Null
Get-ChildItem -LiteralPath $templateRoot -Force | Copy-Item -Destination $projectPath -Recurse
Copy-Item -LiteralPath $initBriefTemplate -Destination (Join-Path $projectPath 'PROJECT_INIT_BRIEF.md')

@('topics', 'sessions', 'handoffs', 'archive') | ForEach-Object {
    New-Item -ItemType Directory -Path (Join-Path $projectPath $_) -Force | Out-Null
}

$tokens = @{
    '{{PROJECT_NAME}}' = $Name
    '{{PROJECT_SLUG}}' = $Slug
    '{{PROJECT_KIND}}' = $Kind
    '{{PROJECT_DESCRIPTION}}' = $Description
    '{{DATE}}' = (Get-Date -Format 'yyyy-MM-dd')
    '{{FROM_ROLE}}' = 'unassigned'
    '{{TO_ROLE}}' = 'unassigned'
    '{{TOPIC_SLUG}}' = 'topic'
    '{{TOPIC_NAME}}' = 'Topic'
    '{{OWNER}}' = 'unassigned'
}

Get-ChildItem -LiteralPath $projectPath -Recurse -File | ForEach-Object {
    $content = Get-Content -LiteralPath $_.FullName -Raw -Encoding utf8
    foreach ($token in $tokens.Keys) {
        $content = $content.Replace($token, $tokens[$token])
    }
    Set-Content -LiteralPath $_.FullName -Value $content -Encoding utf8 -NoNewline
}

@"
Created PRAG v2 project:
  $projectPath

Next:
  1. Run intake with 00-coordination\COORDINATOR_START_PROMPT.md.
  2. Approve PROJECT_INIT_BRIEF.md and resolve accountable roles.
  3. For v2, create the first bounded work item under work\.
  4. Validate:
     powershell -NoProfile -ExecutionPolicy Bypass -File .\02-tools\Test-PragProject.ps1 -ProjectPath '$projectPath'
"@
