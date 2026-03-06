<#
.SYNOPSIS
  Create a new artifact file from a template with required frontmatter placeholders.

.PARAMETER Title  Title of the artifact (required)
.PARAMETER Type   Artifact type: policy|workflow|sop|runbook|template|decision-record
.PARAMETER Path   Target folder (defaults to specs/001-business-os/samples)
.PARAMETER Owner  Owner (optional - default: TODO_OWNER)

.EXAMPLE
  .\scaffold-artifact.ps1 -Title "Example Policy" -Type policy -Owner "alice@example.com"
#>
param(
    [Parameter(Mandatory=$true)][string]$Title,
    [Parameter(Mandatory=$true)][ValidateSet('policy','workflow','sop','runbook','template','decision-record')] [string]$Type,
    [string]$Path = "specs/001-business-os/samples",
    [string]$Owner = "TODO_OWNER"
)

$slug = ($Title -replace '[^a-zA-Z0-9]','-').ToLower().Trim('-')
$ext = '.md'
$filename = Join-Path $Path "$slug$ext"
if (-not (Test-Path $Path)) { New-Item -ItemType Directory -Path $Path -Force | Out-Null }
if (Test-Path $filename) { Write-Error "File already exists: $filename"; exit 1 }

$front = @"---
title: "$Title"
type: $Type
owner: $Owner
status: draft
last_reviewed: "1970-01-01"
review_cadence_days: 365
scope: TODO_SCOPE
tags: []
decision_links: []
access: internal
retention:
  default_years: 3
---
"@

$body = @"
# $Title

> Purpose: Fill in the purpose and scope of this $Type.

## Sections

- Purpose
- Scope
- Responsibilities
- Steps / Procedure
- Exceptions
- Change Log

"@

$front + $body | Out-File -FilePath $filename -Encoding UTF8
Write-Output "Created $filename"
