<#
.SYNOPSIS
  Validate required frontmatter fields in Markdown artifacts under specs/

.DESCRIPTION
  Scans .md files under specs/ for YAML frontmatter and checks for required fields.
  Exits with code 0 if all checks pass; 1 if any missing.

.EXAMPLE
  .\validate-frontmatter.ps1 -RootPath . -Verbose
#>
param(
    [string]$RootPath = ".",
    [switch]$Verbose
)

$required = @('title','type','owner','status','last_reviewed','scope')
$errors = @()

$mdFiles = Get-ChildItem -Path (Join-Path $RootPath 'specs') -Recurse -Include *.md -File | Where-Object { $_.FullName -notmatch '\\checklists\\' -and $_.FullName -notmatch '\\tests\\' -and $_.FullName -notmatch '\\\.github\\' }
foreach ($f in $mdFiles) {
    $content = Get-Content -Raw -Path $f.FullName
    $fmMatch = [regex]::Match($content, '(?s)^---\s*\r?\n(.*?)\r?\n---')
    if ($fmMatch.Success) {
        $fm = $fmMatch.Groups[1].Value
        $fmKVs = @{}
        foreach ($line in $fm -split "\r?\n") {
            if ($line -match '^\s*([a-zA-Z0-9_\-]+)\s*:\s*(.*)$') {
                $k = $matches[1].ToLower()
                $v = $matches[2].Trim()
                $fmKVs[$k] = $v
            }
        }
        foreach ($r in $required) {
            if (-not $fmKVs.ContainsKey($r)) {
                $errors += "Missing frontmatter '$r' in $($f.FullName)"
            }
        }
    } else {
        $errors += "No frontmatter found in $($f.FullName)"
    }
}

if ($errors.Count -gt 0) {
    Write-Error "FRONTMATTER VALIDATION FAILED:`n$($errors -join "`n")"
    exit 1
} else {
    if ($Verbose) { Write-Output "All frontmatter checks passed." }
    exit 0
}
