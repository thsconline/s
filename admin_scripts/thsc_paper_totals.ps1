
Set-Location $PSScriptRoot

# ---------------------------------------------------------
# Locate repository root
# ---------------------------------------------------------

$repoRoot = $PSScriptRoot

if (!(Test-Path (Join-Path $repoRoot 'yr11\index.html'))) {
    $repoRoot = Split-Path $repoRoot -Parent
}

# ---------------------------------------------------------
# Load AngleSharp
# ---------------------------------------------------------

Add-Type -Path (Join-Path $PSScriptRoot '.\AngleSharp.dll') -ErrorAction SilentlyContinue
Add-Type -Path (Join-Path $PSScriptRoot '.\System.Text.Encoding.CodePages.dll') -ErrorAction SilentlyContinue
Add-Type -Path (Join-Path $PSScriptRoot '.\System.Buffers.dll') -ErrorAction SilentlyContinue
Add-Type -Path (Join-Path $PSScriptRoot '.\System.Runtime.CompilerServices.Unsafe.dll') -ErrorAction SilentlyContinue

$parser = [AngleSharp.Html.Parser.HtmlParser]::new()

# ---------------------------------------------------------
# Extract subject names from a year-level index
# ---------------------------------------------------------

function Get-SubjectList {
    param([string]$Path)

    $subjects = @()

    if (!(Test-Path $Path)) {
        return $subjects
    }

    $document = $parser.ParseDocument(
        (Get-Content $Path -Raw)
    )

    $webList = $document.QuerySelector('#web-list')

    if ($null -eq $webList) {
        return $subjects
    }

    # Exclude expandable sections
    $webList.QuerySelectorAll('details') |
        ForEach-Object { $_.Remove() }

    foreach ($link in $webList.QuerySelectorAll('a')) {
        $name = $link.TextContent.Trim()

        if ($name -and $name -notin $subjects) {
            $subjects += $name
        }
    }

    return $subjects
}

# ---------------------------------------------------------
# Extract paper totals from all index pages in a year
# ---------------------------------------------------------


function Get-YearResults {
    param(
        [int]$Year,
        [string]$Directory
    )

    $results = [System.Collections.Generic.List[object]]::new()

    if (!(Test-Path $Directory)) {
        return $results
    }

    Get-ChildItem -Path $Directory -Filter index.html -Recurse -File |
        ForEach-Object {

            $file = $_

            try {
                $document = $parser.ParseDocument(
                    (Get-Content $file.FullName -Raw)
                )

                $webList = $document.QuerySelector('#web-list')

                if ($null -eq $webList) {
                    return
                }

                # Remove expandable sections
                $webList.QuerySelectorAll('details') |
                    ForEach-Object { $_.Remove() }

                # Process individual links
                foreach ($link in $webList.QuerySelectorAll('a')) {

                    $title = [System.Net.WebUtility]::HtmlDecode(
                        $link.TextContent
                    ).Trim()

                    if (!$title -or $title -match 'HSC papers') {
                        continue
                    }

                    # The count is in the enclosing span
                    $parent = $link.ParentElement

                    if ($null -eq $parent) {
                        continue
                    }

                    $text = $parent.TextContent

                    # Some entries have additional wrapper elements
                    # Check parent and grandparent for the count
                    $countMatch = [regex]::Match(
                        $text,
                        '([\d,]+)\s+papers?\s+online(?:,\s*([\d,]+)\s+w\.\s*sol)?',
                        [System.Text.RegularExpressions.RegexOptions]::IgnoreCase
                    )

                    if (!$countMatch.Success -and $parent.ParentElement) {
                        $text = $parent.ParentElement.TextContent

                        $countMatch = [regex]::Match(
                            $text,
                            '([\d,]+)\s+papers?\s+online(?:,\s*([\d,]+)\s+w\.\s*sol)?',
                            [System.Text.RegularExpressions.RegexOptions]::IgnoreCase
                        )
                    }

                    if (!$countMatch.Success) {
                        continue
                    }

                    # Extract subject and assessment category
                    $subject = $title
                    $category = 'Other'

                    if ($title -match '^English Trial Paper 1') {
                        $subject = 'English'
                        $category = 'Trial Paper 1'
                    }
                    elseif ($title -match '^English Trial Paper 2') {
                        $subject = 'English'
                        $category = 'Trial Paper 2'
                    }
                    elseif ($title -match '^(.*?)\s+(?:Year\s+\d+\s+)?(Yearly Papers|Internal Assessment Tasks|Trial Papers|Assessment Tasks)$') {
                        $subject = $Matches[1].Trim()
                        $category = $Matches[2]
                    }

                    $papers = [int]($countMatch.Groups[1].Value -replace ',', '')

                    $solutions = if ($countMatch.Groups[2].Success) {
                        [int]($countMatch.Groups[2].Value -replace ',', '')
                    } else {
                        $null
                    }

                    $results.Add([PSCustomObject]@{
                        Year      = $Year
                        Subject   = $subject
                        Category  = $category
                        Papers    = $papers
                        Solutions = $solutions
                        Page      = $file.Directory.Name
                    })
                }
            }
            catch {
                Write-Warning "Failed: $($file.FullName) - $_"
            }
        }

    return $results
}



# ---------------------------------------------------------
# Year-level subject lists
# ---------------------------------------------------------

$yearSubjects = @{
    9  = @('Maths')
    10 = @('Maths', 'Science')
    11 = @(Get-SubjectList (Join-Path $repoRoot 'yr11\index.html'))
    12 = @(
        (Get-SubjectList (Join-Path $repoRoot 'yr12\index.html'))
        (Get-SubjectList (Join-Path $repoRoot 'yr12\LOTE\index.html'))
    )
}

# ---------------------------------------------------------
# Extract all year-level results
# ---------------------------------------------------------

$allResults = [System.Collections.Generic.List[object]]::new()

foreach ($year in 9..12) {

    $directory = Join-Path $repoRoot "yr$year"

    Write-Host "Scanning Year $year..." -ForegroundColor DarkGray

    $yearResults = Get-YearResults -Year $year -Directory $directory

    foreach ($item in $yearResults) {
        $allResults.Add($item)
    }
}

# Exclude unclassified material entries
$allResults = @(
    $allResults | Where-Object {
        $_.Category -ne 'Other'
    }
)

# ---------------------------------------------------------
# REPORT - THREE TABLES
# ---------------------------------------------------------

$yearOrder = @(9, 10, 11, 12)

$orderedResults = @(
    $allResults | Sort-Object Year, Subject, Category
)

# ---------------------------------------------------------
# TABLE 1 - MATERIAL BREAKDOWN
# ---------------------------------------------------------

Write-Host "`nTHSC ONLINE - V1 ARCHIVE TOTALS" -ForegroundColor Cyan
Write-Host ("=" * 110) -ForegroundColor Cyan

Write-Host "`n1. TOTAL BY MATERIAL BREAKDOWN" -ForegroundColor Cyan
Write-Host ("-" * 110)

Write-Host ("{0,-45} {1,10} {2,-32} {3,10} {4,10}" -f `
    "SUBJECT", "YEAR", "MATERIAL", "PAPERS", "W. SOL") -ForegroundColor White

foreach ($item in $orderedResults) {

    $solutions = if ($null -ne $item.Solutions) {
        $item.Solutions.ToString("N0")
    } else {
        "-"
    }

    Write-Host ("{0,-45} {1,10} {2,-32} {3,10:N0} {4,10}" -f `
        $item.Subject,
        $item.Year,
        $item.Category,
        $item.Papers,
        $solutions)
}

# ---------------------------------------------------------
# TABLE 2 - SUBJECT TOTALS
# ---------------------------------------------------------

$subjectTotals = @(
    $orderedResults |
    Group-Object Year, @{
        Expression = {
            if ($_.Subject -match '^English Trial Paper 1\s*\(') {
                'English Trial Paper 1'
            } else {
                $_.Subject
            }
        }
    } |
    ForEach-Object {

        $first = $_.Group[0]

        $subject = if ($first.Subject -match '^English Trial Paper 1\s*\(') {
            'English Trial Paper 1'
        } else {
            $first.Subject
        }

        [PSCustomObject]@{
            Subject   = $subject
            Year      = $first.Year
            Papers    = ($_.Group | Measure-Object Papers -Sum).Sum
            Solutions = (
                $_.Group |
                Where-Object { $null -ne $_.Solutions } |
                Measure-Object Solutions -Sum
            ).Sum
        }
    } |
    Sort-Object Year, Subject
)

Write-Host "`n`n2. TOTAL BY SUBJECT" -ForegroundColor Cyan
Write-Host ("-" * 110)

Write-Host ("{0,-45} {1,10} {2,12} {3,12}" -f `
    "SUBJECT", "YEAR", "PAPERS", "W. SOL") -ForegroundColor White

foreach ($item in $subjectTotals) {

    Write-Host ("{0,-45} {1,10} {2,12:N0} {3,12:N0}" -f `
        $item.Subject,
        $item.Year,
        $item.Papers,
        $item.Solutions)
}

# ---------------------------------------------------------
# TABLE 3 - YEAR LEVEL TOTALS
# ---------------------------------------------------------

$yearTotals = @(
    $subjectTotals |
    Group-Object Year |
    ForEach-Object {

        [PSCustomObject]@{
            Year      = [int]$_.Name
            Papers    = ($_.Group | Measure-Object Papers -Sum).Sum
            Solutions = ($_.Group | Measure-Object Solutions -Sum).Sum
        }
    } |
    Sort-Object Year
)

Write-Host "`n`n3. TOTAL BY YEAR LEVEL" -ForegroundColor Cyan
Write-Host ("-" * 110)

Write-Host ("{0,-45} {1,10} {2,12}" -f `
    "YEAR LEVEL", "PAPERS", "W. SOL") -ForegroundColor White

foreach ($item in $yearTotals) {

    Write-Host ("{0,-45} {1,10:N0} {2,12:N0}" -f `
        "Year $($item.Year)",
        $item.Papers,
        $item.Solutions)
}

# ---------------------------------------------------------
# FINAL TOTAL
# ---------------------------------------------------------

$grandPapers = ($yearTotals | Measure-Object Papers -Sum).Sum
$grandSolutions = ($yearTotals | Measure-Object Solutions -Sum).Sum

Write-Host ("-" * 110) -ForegroundColor DarkGray

Write-Host ("{0,-45} {1,10:N0} {2,12:N0}" -f `
    "FINAL TOTAL",
    $grandPapers,
    $grandSolutions) -ForegroundColor Green

Write-Host ""

