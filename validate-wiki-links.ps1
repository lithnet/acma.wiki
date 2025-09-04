# Script to validate that all GitHub wiki links point to existing files
# Handles both [[PageName]] and [[Display Text|PageName]] formats

$wikiPath = "d:\dev\git\lithnet\acma.wiki"
$files = Get-ChildItem -Path $wikiPath -Filter "*.md" | Where-Object { $_.Name -ne "validate-wiki-links.ps1" }

# Get list of all available .md files (without extension)
$availablePages = $files | ForEach-Object { $_.BaseName }

Write-Host "Available pages: $($availablePages.Count)" -ForegroundColor Cyan
Write-Host "Validating wiki links..." -ForegroundColor Yellow

$brokenLinks = @()
$totalLinksChecked = 0

foreach ($file in $files) {
    Write-Host "`nProcessing: $($file.Name)" -ForegroundColor Yellow
    
    $content = Get-Content -Path $file.FullName -Raw
    
    # Pattern 1: [[Display Text|PageName]] format (not escaped)
    $pattern1 = '(?<!\\)\[\[([^\|\]]+)\|([^\]]+)\]\]'
    $matches1 = [regex]::Matches($content, $pattern1)
    
    foreach ($match in $matches1) {
        $displayText = $match.Groups[1].Value
        $pageName = $match.Groups[2].Value
        $totalLinksChecked++
        
        if ($availablePages -notcontains $pageName) {
            $brokenLinks += [PSCustomObject]@{
                SourceFile = $file.Name
                LinkText = $match.Value
                DisplayText = $displayText
                TargetPage = $pageName
                LinkType = "Pipe format"
                Issue = "Target page does not exist"
            }
            Write-Host "  ❌ BROKEN: $($match.Value) → '$pageName' not found" -ForegroundColor Red
        } else {
            Write-Host "  ✅ OK: $($match.Value)" -ForegroundColor Green
        }
    }
    
    # Pattern 2: [[PageName]] format (simple, not escaped)
    $pattern2 = '(?<!\\)\[\[([^\|\]]+)\]\]'
    $matches2 = [regex]::Matches($content, $pattern2)
    
    foreach ($match in $matches2) {
        $pageName = $match.Groups[1].Value
        $totalLinksChecked++
        
        if ($availablePages -notcontains $pageName) {
            $brokenLinks += [PSCustomObject]@{
                SourceFile = $file.Name
                LinkText = $match.Value
                DisplayText = $pageName
                TargetPage = $pageName
                LinkType = "Simple format"
                Issue = "Target page does not exist"
            }
            Write-Host "  ❌ BROKEN: $($match.Value) → '$pageName' not found" -ForegroundColor Red
        } else {
            Write-Host "  ✅ OK: $($match.Value)" -ForegroundColor Green
        }
    }
}

Write-Host "`n" + "="*60 -ForegroundColor Cyan
Write-Host "VALIDATION RESULTS" -ForegroundColor Cyan
Write-Host "="*60 -ForegroundColor Cyan
Write-Host "Total links checked: $totalLinksChecked" -ForegroundColor White
Write-Host "Broken links found: $($brokenLinks.Count)" -ForegroundColor White

if ($brokenLinks.Count -gt 0) {
    Write-Host "`n❌ BROKEN LINKS FOUND:" -ForegroundColor Red
    $brokenLinks | Format-Table SourceFile, LinkText, TargetPage, Issue -AutoSize
    
    Write-Host "`nSuggested fixes:" -ForegroundColor Yellow
    $brokenLinks | ForEach-Object {
        $target = $_.TargetPage
        $suggestions = $availablePages | Where-Object { 
            $_ -like "*$target*" -or $target -like "*$_*" 
        }
        if ($suggestions) {
            Write-Host "  '$target' → Possible matches: $($suggestions -join ', ')" -ForegroundColor Cyan
        } else {
            Write-Host "  '$target' → No similar pages found" -ForegroundColor Magenta
        }
    }
} else {
    Write-Host "`n✅ ALL WIKI LINKS ARE VALID!" -ForegroundColor Green
    Write-Host "All $totalLinksChecked links point to existing pages." -ForegroundColor White
}

Write-Host "`nValidation complete!" -ForegroundColor Yellow
