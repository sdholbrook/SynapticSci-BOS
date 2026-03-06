# US1 verify script: Basic repo-grounding check (first-pass)
# Purpose: For each question, attempt to find at least one authoritative artifact citation
# by matching question tags/keywords to artifact frontmatter `tags`, `title`, or body text.
param(
    [string]$Dataset = 'tests/acceptance/datasets/us1_questions.json',
    [double]$PassRateThreshold = 0.80
)

Write-Output "Running US1 verify: grounded answers (first-pass)"
if (-not (Test-Path $Dataset)) {
    Write-Error "Dataset not found: $Dataset - provide dataset to run test"
    exit 1
}

$questions = Get-Content -Raw -Path $Dataset | ConvertFrom-Json
$artifactFiles = Get-ChildItem -Path 'specs/001-business-os' -Recurse -Include *.md -File | Where-Object { $_.FullName -notmatch '\\checklists\\' -and $_.FullName -notmatch '\\tests\\' }

$results = @()
foreach ($q in $questions) {
    $qtags = $q.tags
    $found = $false
    $matches = @()
    foreach ($f in $artifactFiles) {
        $content = Get-Content -Raw -Path $f.FullName
        $title = '';
        $fmMatch = [regex]::Match($content, '(?s)^---\s*\r?\n(.*?)\r?\n---')
        if ($fmMatch.Success) {
            $fm = $fmMatch.Groups[1].Value
            $titleMatch = [regex]::Match($fm, '^\s*title\s*:\s*"?(.+?)"?\s*$', [System.Text.RegularExpressions.RegexOptions]::Multiline)
            if ($titleMatch.Success) { $title = $titleMatch.Groups[1].Value }
        }
        $body = [regex]::Replace($content, '(?s)^---.*?---\s*','')
        # match tags in frontmatter
        $tagsMatch = [regex]::Match($content, 'tags\s*:\s*\[([^\]]*)\]', [System.Text.RegularExpressions.RegexOptions]::IgnoreCase)
        $ftags = @()
        if ($tagsMatch.Success) { $ftags = ($tagsMatch.Groups[1].Value -split ',') | ForEach-Object { $_ -replace '[`"\s]','' } }
        foreach ($t in $qtags) {
            if ($ftags -contains $t -or ($title -and $title.ToLower().Contains($t.ToLower())) -or $body.ToLower().Contains($t.ToLower())) {
                $found = $true
                $matches += $f.FullName
                break
            }
        }
        if ($found) { break }
    }
    $results += [pscustomobject]@{ id = $q.id; question = $q.question; pass = $found; matches = $matches }
}

$passed = ($results | Where-Object { $_.pass }).Count
$total = $results.Count
$rate = if ($total -gt 0) { [double]$passed / $total } else { 0 }
Write-Output "Results: $passed / $total passed (rate = $([math]::Round($rate*100,2))%)"

if ($rate -lt $PassRateThreshold) {
    Write-Error "US1 verify FAILED: pass rate ($([math]::Round($rate*100,2))%) is below threshold ($([math]::Round($PassRateThreshold*100,0))%)"
    foreach ($r in ($results | Where-Object { -not $_.pass })) {
        Write-Error "FAILED: $($r.id) - $($r.question)"
    }
    exit 1
} else {
    Write-Output "US1 verify PASSED: pass rate meets threshold"
    exit 0
}
