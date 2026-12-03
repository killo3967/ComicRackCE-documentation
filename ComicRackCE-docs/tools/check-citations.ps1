# Verifies that the source citations written in the documentation still point at the code they name.
#
# A citation is a `File.cs` reference, optionally followed by `:NNN` or `:NNN-MMM`. Two forms count:
#   - `ComicBook.cs:952`  the line matters, so it is checked against a window around that line.
#   - `ComicBook.cs`      the line is not the datum; only the file and the named symbol are checked.
# A citation without a line is preferred when the surrounding row already names the member, because a
# line number is pinned to one commit and breaks silently when the source moves.
#
# The symbols are the spans in backticks written before the citation on the same line, in order, so a
# table row such as `| IsValidComicBook | ... (ComicBook.cs:952) |` is verified against
# `IsValidComicBook`. The first symbol that verifies wins, which keeps a row that cites two files
# honest: each citation is matched against the members the row actually mentions. When no span looks
# like a symbol, the citation is reported as "no symbol" and it never fails: prose that merely names a
# file makes no claim about a symbol.
#
# Exit code: 0 when every citation verifies, 1 when at least one fails, 2 when the source clone is
# missing.
#
# Usage:
#   powershell -NoProfile -ExecutionPolicy Bypass -File tools\check-citations.ps1
#   powershell ... -File tools\check-citations.ps1 -Fix
#   powershell ... -File tools\check-citations.ps1 -SourceRepo 'D:\other\ComicRackCE-source'

param(
  [string]$SourceRepo,
  [string]$DocsDir,
  [string]$RootReadme,
  [int]$Context = 20,
  [switch]$Fix,
  [string[]]$Ignore = @('Archivo.cs', 'Source.cs')
)

$ErrorActionPreference = 'Stop'

# -File passes an array argument as one comma separated string.
$Ignore = @($Ignore -split ',' | ForEach-Object { $_.Trim() } | Where-Object { $_ })

$root = Split-Path -Parent $PSScriptRoot
if (-not $SourceRepo) { $SourceRepo = Join-Path (Split-Path -Parent $root) 'ComicRackCE-source' }
if (-not $DocsDir) { $DocsDir = Join-Path $root 'docs' }
if (-not $RootReadme) { $RootReadme = Join-Path $root 'README.md' }
$SourceRepo = [System.IO.Path]::GetFullPath($SourceRepo)

if (-not (Test-Path -LiteralPath $SourceRepo)) {
  Write-Host ('source clone not found: ' + $SourceRepo) -ForegroundColor Red
  Write-Host 'git clone --depth 1 https://github.com/maforget/ComicRackCE.git'
  exit 2
}

# One index of the clone by file name, so a citation costs a lookup instead of a directory walk.
$sourceByName = @{}
foreach ($file in Get-ChildItem -LiteralPath $SourceRepo -Recurse -Filter '*.cs' -File) {
  if (-not $sourceByName.ContainsKey($file.Name)) {
    $sourceByName[$file.Name] = New-Object System.Collections.Generic.List[string]
  }
  $sourceByName[$file.Name].Add($file.FullName)
}

$citationPattern = '(?<![A-Za-z0-9_.])(?<name>[A-Za-z0-9_]+\.cs)(?![A-Za-z0-9_])(?::(?<start>[0-9]+)(?:-(?<end>[0-9]+))?)?'
$spanPattern = '`([^`]+)`'

function Get-CleanSymbols([string]$before) {
  # Spans before the citation that look like an identifier rather than a message, a path or a citation.
  $found = New-Object System.Collections.Generic.List[string]
  foreach ($m in [regex]::Matches($before, $spanPattern)) {
    $text = $m.Groups[1].Value
    if ($text -match '\.\.\.' -or $text -match '[\\/]' -or $text -match '\.cs\b') { continue }
    # Drop the argument list first: `Log(msg, caller)` names Log even though it holds a space.
    $cut = $text.IndexOf('(')
    if ($cut -ge 0) { $text = $text.Substring(0, $cut) }
    if ($text -match '\s') { continue }
    $text = $text -replace '^static\s+', ''
    $text = $text -replace '<[^>]*>', ''
    $dot = $text.LastIndexOf('.')
    if ($dot -ge 0) { $text = $text.Substring($dot + 1) }
    if ($text -match '^[A-Za-z_][A-Za-z0-9_]*$' -and -not $found.Contains($text)) { $found.Add($text) }
  }
  return $found
}

function Find-SymbolLine([string[]]$lines, [string]$symbol) {
  $hits = New-Object System.Collections.Generic.List[int]
  for ($i = 0; $i -lt $lines.Count; $i++) {
    if ($lines[$i] -match ('(?<![A-Za-z0-9_])' + [regex]::Escape($symbol) + '(?![A-Za-z0-9_])')) {
      $hits.Add($i + 1)
    }
  }
  return $hits
}

$files = New-Object System.Collections.Generic.List[string]
foreach ($md in Get-ChildItem -LiteralPath $DocsDir -Recurse -Filter '*.md' -File) { $files.Add($md.FullName) }
if (Test-Path -LiteralPath $RootReadme) { $files.Add([System.IO.Path]::GetFullPath($RootReadme)) }

$rootLength = [System.IO.Path]::GetFullPath($root).Length
$rows = New-Object System.Collections.Generic.List[object]
$failed = 0
$skipped = 0
$fixed = 0
$cache = @{}

foreach ($path in $files) {
  $text = [System.IO.File]::ReadAllText($path, [System.Text.Encoding]::UTF8)
  $lines = $text -split "`r?`n"
  $changed = $false

  for ($i = 0; $i -lt $lines.Count; $i++) {
    $line = $lines[$i]
    foreach ($m in [regex]::Matches($line, $citationPattern)) {
      $name = $m.Groups['name'].Value
      if ($Ignore -contains $name) { continue }

      $relative = $path.Substring($rootLength).TrimStart('\', '/')
      $where = $relative + ':' + ($i + 1)
      $citation = $m.Value

      if (-not $sourceByName.ContainsKey($name)) {
        $failed++
        $rows.Add([pscustomobject]@{ Where = $where; Citation = $citation; Symbol = ''; Status = 'FAIL: .cs not found' })
        continue
      }
      if ($sourceByName[$name].Count -gt 1) {
        $skipped++
        $rows.Add([pscustomobject]@{ Where = $where; Citation = $citation; Symbol = ''; Status = ('AMBIGUOUS: ' + $sourceByName[$name].Count + ' files') })
        continue
      }

      $sourcePath = $sourceByName[$name][0]
      if (-not $cache.ContainsKey($sourcePath)) {
        $cache[$sourcePath] = [System.IO.File]::ReadAllText($sourcePath, [System.Text.Encoding]::UTF8) -split "`r?`n"
      }
      $sourceLines = $cache[$sourcePath]

      $candidates = Get-CleanSymbols ($line.Substring(0, $m.Index))
      if ($candidates.Count -eq 0) {
        # A row may name the member after the citation: "**The trap** (`ComicBook.cs`): WriteInfoToFile".
        $candidates = Get-CleanSymbols ($line.Substring($m.Index + $m.Length))
      }
      if ($candidates.Count -eq 0) {
        $skipped++
        $rows.Add([pscustomobject]@{ Where = $where; Citation = $citation; Symbol = '--'; Status = 'no symbol' })
        continue
      }

      $hasLine = $m.Groups['start'].Success
      $start = 0; $end = 0
      if ($hasLine) {
        $start = [int]$m.Groups['start'].Value
        $end = if ($m.Groups['end'].Success) { [int]$m.Groups['end'].Value } else { $start }
      }

      $symbol = $null
      $hits = $null
      foreach ($candidate in $candidates) {
        $candidateHits = Find-SymbolLine $sourceLines $candidate
        if ($candidateHits.Count -eq 0) { continue }
        if (-not $hasLine) {
          $symbol = $candidate; $hits = $candidateHits; break
        }
        $near = @($candidateHits | Where-Object { $_ -ge ($start - $Context) -and $_ -le ($end + $Context) })
        if ($near.Count -gt 0) {
          $symbol = $candidate; $hits = $near; break
        }
      }

      if (-not $symbol) {
        # Report whether the symbols exist elsewhere, which is the difference between a stale line and
        # an orphan claim: a symbol present far away is a moved line, a missing one is a broken row.
        $elsewhere = @($candidates | ForEach-Object { $h = Find-SymbolLine $sourceLines $_; if ($h.Count -gt 0) { $_ + '@' + ($h[0]) } })
        $failed++
        $detail = if ($elsewhere.Count -gt 0) { 'FAIL: stale line, symbol at ' + ($elsewhere -join ', ') } else { 'FAIL: symbol not in file' }
        $rows.Add([pscustomobject]@{ Where = $where; Citation = $citation; Symbol = ($candidates -join ','); Status = $detail })
        continue
      }

      if (-not $hasLine) {
        $rows.Add([pscustomobject]@{ Where = $where; Citation = $citation; Symbol = $symbol; Status = ('OK (' + $hits[0] + ')') })
        continue
      }

      $allHits = Find-SymbolLine $sourceLines $symbol
      $moved = $allHits.Count -eq 1 -and $allHits[0] -ne $start
      if ($Fix -and $moved) {
        $replacement = if ($m.Groups['end'].Success) { $name + ':' + $allHits[0] + '-' + ($allHits[0] + ($end - $start)) } else { $name + ':' + $allHits[0] }
        $lines[$i] = $line.Substring(0, $m.Index) + $replacement + $line.Substring($m.Index + $m.Length)
        $line = $lines[$i]
        $changed = $true
        $fixed++
        $rows.Add([pscustomobject]@{ Where = $where; Citation = $replacement; Symbol = $symbol; Status = ('FIXED -> ' + $allHits[0]) })
        continue
      }

      $rows.Add([pscustomobject]@{ Where = $where; Citation = $citation; Symbol = $symbol; Status = 'OK' })
    }
  }

  if ($changed) {
    [System.IO.File]::WriteAllText($path, ($lines -join "`r`n"), (New-Object System.Text.UTF8Encoding($true)))
  }
}

$rows | Format-Table -AutoSize -Wrap -Property Where, Citation, Symbol, Status

$ok = @($rows | Where-Object { $_.Status -like 'OK*' }).Count
$summary = 'citations: ' + $rows.Count + ' | ok: ' + $ok + ' | failed: ' + $failed + ' | no symbol or ambiguous: ' + $skipped
if ($Fix) { $summary = $summary + ' | fixed: ' + $fixed }

Write-Host ''
if ($failed -gt 0) {
  Write-Host $summary -ForegroundColor Red
  exit 1
}
Write-Host $summary -ForegroundColor Green
exit 0
