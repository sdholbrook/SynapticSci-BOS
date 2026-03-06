<#
.SYNOPSIS
  Check artifact health (overdue reviews) under specs/001-business-os

.DESCRIPTION
  For each Markdown artifact, parses frontmatter `last_reviewed` and `review_cadence_days` and reports overdue artifacts.

.EXAMPLE
  .\check-artifact-health.ps1
#>
param(
    [string]$Root = "specs/001-business-os",
    [int]$ToleranceDays = 7
)

$today = Get-Date
$overdue = @()

$mdFiles = Get-ChildItem -Path $Root -Recurse -Include *.md -File | Where-Object { $_.FullName -notmatch '\\checklists\\' -and $_.FullName -notmatch '\\tests\\' }
foreach ($f in $mdFiles) {
    $content = Get-Content -Raw -Path $f.FullName
    $fmMatch = [regex]::Match($content, '(?s)^---\s*\r?\n(.*?)\r?\n---')
    if (-not $fmMatch.Success) { continue }
    $fm = $fmMatch.Groups[1].Value
    $last = $null; $cadence = $null
    $m1 = [regex]::Match($fm, '^\s*last_reviewed\s*:\s*(\S+)', [System.Text.RegularExpressions.RegexOptions]::Multiline)
    if ($m1.Success) { $last = $m1.Groups[1].Value }
    $m2 = [regex]::Match($fm, '^\s*review_cadence_days\s*:\s*(\d+)', [System.Text.RegularExpressions.RegexOptions]::Multiline)
    if ($m2.Success) { $cadence = [int]$m2.Groups[1].Value }
    if ($last -and $cadence) {
        try {
            $lr = [datetime]::ParseExact($last,'yyyy-MM-dd',$null)
            $due = $lr.AddDays($cadence)
            if ($today -gt $due.AddDays($ToleranceDays)) {
                $overdue += "Overdue: $($f.FullName) last_reviewed=$last cadence_days=$cadence due=$($due.ToString('yyyy-MM-dd'))"
            }
        } catch {
            Write-Warning "Could not parse last_reviewed for $($f.FullName): $last"
        }
    }
}

if ($overdue.Count -gt 0) {
    Write-Error "Artifact health check FAILED:`n$($overdue -join "`n")"
    exit 1
} else {
    Write-Output "No overdue artifacts found (tolerance_days=$ToleranceDays)"
    exit 0
}
