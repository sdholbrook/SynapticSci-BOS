<#
.SYNOPSIS
  Export a Productization bundle (placeholder implementation for MVP).

.DESCRIPTION
  Scans specs/001-business-os for artifacts and produces an export bundle that excludes Restricted artifacts
  by default and produces a redaction report (stub). This is a minimal, doc-first placeholder to satisfy
  the FR-006 flow for Phase 1.

.PARAMETER OutputPath  Output folder for the bundle (defaults to ./out/bundle)
#>
param(
    [string]$OutputPath = "out/bundle"
)

if (Test-Path $OutputPath) { Remove-Item -Recurse -Force $OutputPath }
New-Item -ItemType Directory -Path $OutputPath -Force | Out-Null

$manifests = @()
$excluded = @()

$mdFiles = Get-ChildItem -Path "specs/001-business-os" -Recurse -Include *.md -File | Where-Object { $_.FullName -notmatch "checklists/" }
foreach ($f in $mdFiles) {
    $content = Get-Content -Raw -Path $f.FullName
    if ($content -match '^---\s*\r?\n(.*?)\r?\n---'s) {
        $fm = $matches[1]
        $access = 'internal'
        if ($fm -match "^\s*access\s*:\s*(\S+)"m) { $access = $matches[1].Trim() }
        if ($access -eq 'restricted') { $excluded += $f.FullName; continue }
    }
    $dest = Join-Path $OutputPath ($f.Name)
    Copy-Item -Path $f.FullName -Destination $dest
    $manifests += $f.FullName
}

"# Redaction Report`n" | Out-File -FilePath (Join-Path $OutputPath 'redaction_report.md') -Encoding UTF8
"Excluded artifacts (access=restricted):`n$($excluded -join "`n")" | Out-File -FilePath (Join-Path $OutputPath 'redaction_report.md') -Append -Encoding UTF8

"Created bundle at $OutputPath" | Write-Output
