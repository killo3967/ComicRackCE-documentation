# Hard-wraps the prose of a markdown file at a fixed column, so the text reads the same in any
# viewer instead of depending on its soft-wrap width.
#
# Untouched: fenced code blocks, table rows, headings, blank lines and list markers.
# Paragraphs are reflowed as a whole (consecutive source lines are joined first), so repeated runs
# are stable and the previous hard breaks do not show up as ragged short lines.
#
# Inline spans (`code`, **bold**, [link](url)) must not be split by the middle or the rendering
# breaks. They are protected by replacing their inner spaces with a non-breaking space, which
# keeps the measured width exact and keeps the span as a single word; the spaces are restored
# afterwards.
#
# Usage:
#   powershell -NoProfile -ExecutionPolicy Bypass -File tools\wrap-md.ps1 -Path README.md -DryRun
#   powershell ... -File tools\wrap-md.ps1 -Path docs\plugin-contracts.md,docs\reference\recipes.md

param(
  [Parameter(Mandatory = $true)][string[]]$Path,
  [int]$Width = 80,
  [switch]$DryRun
)

$ErrorActionPreference = 'Stop'

# -File passes an array argument as one comma separated string.
$Path = @($Path -split ',' | ForEach-Object { $_.Trim() } | Where-Object { $_ })

$spanPattern = '(`[^`]+`|\*\*[^*]+\*\*|\[[^\]]+\]\([^)]+\))'
$nbsp = [char]0x00A0

function Protect-Spans([string]$text) {
  return [regex]::Replace($text, $spanPattern, { param($m) $m.Value.Replace(' ', $nbsp) })
}

function Restore-Spans([string]$text) {
  return $text.Replace($nbsp, ' ')
}

function Wrap-Words([string]$text, [int]$firstWidth, [int]$restWidth) {
  $words = @($text -split ' ' | Where-Object { $_ -ne '' })
  if ($words.Count -eq 0) { return @() }
  $lines = @()
  $current = ''
  $limit = $firstWidth
  foreach ($word in $words) {
    if ($current -eq '') { $current = $word; continue }
    if (($current.Length + 1 + $word.Length) -le $limit) {
      $current = $current + ' ' + $word
    } else {
      $lines += $current
      $current = $word
      $limit = $restWidth
    }
  }
  if ($current -ne '') { $lines += $current }
  return $lines
}

# Emits a paragraph (already joined) wrapped to the width, honouring a list marker if present.
function Add-Paragraph($output, [string]$paragraph, [int]$width) {
  $marker = [regex]::Match($paragraph, '^(\s*)([-*+]\s+|\d+\.\s+|>\s+)')
  $indent = ''
  $body = $paragraph
  if ($marker.Success) {
    $indent = $marker.Groups[1].Value + (' ' * $marker.Groups[2].Value.Length)
    $body = $paragraph.Substring($marker.Length)
  }
  $protectedText = Protect-Spans $body
  $proseWidth = [Math]::Max(20, $width - $indent.Length)
  $parts = @(Wrap-Words $protectedText $proseWidth $proseWidth)
  for ($i = 0; $i -lt $parts.Count; $i++) {
    $text = Restore-Spans $parts[$i]
    if ($i -eq 0) {
      # The list marker is part of the first line and has to be returned as it is.
      if ($marker.Success) { [void]$output.Add($marker.Value + $text) }
      else { [void]$output.Add($text) }
    } else {
      [void]$output.Add($indent + $text)
    }
  }
}

$totalParagraphs = 0
foreach ($file in $Path) {
  foreach ($item in @(Resolve-Path -Path $file)) {
    $full = $item.Path
    $lines = [System.IO.File]::ReadAllLines($full)
    $output = New-Object System.Collections.ArrayList
    $inFence = $false
    $buffer = New-Object System.Collections.ArrayList
    $rewritten = 0

    $flush = {
      if ($buffer.Count -eq 0) { return }
      $joined = ($buffer -join ' ').TrimEnd()
      $before = $buffer.Count
      Add-Paragraph $output $joined $Width
      if ($output.Count -ne $after) { }
      $script:totalParagraphs++
      $buffer.Clear()
    }

    foreach ($line in $lines) {
      $trimmed = $line.Trim()

      if ($trimmed.StartsWith('```')) {
        if ($buffer.Count -gt 0) { & $flush }
        $inFence = -not $inFence
        [void]$output.Add($line)
        continue
      }
      if ($inFence) { [void]$output.Add($line); continue }
      # Horizontal rules and indented code blocks are not prose: they are emitted without reflow.
      if ($trimmed -match '^(-{3,}|\*{3,}|_{3,})$') {
        if ($buffer.Count -gt 0) { & $flush }
        [void]$output.Add($line)
        continue
      }
      if ($trimmed -eq '' -or $trimmed.StartsWith('|') -or $trimmed.StartsWith('#')) {
        if ($buffer.Count -gt 0) { & $flush }
        [void]$output.Add($line)
        continue
      }
      # A new list item starts a new block; an indented line continues the current one.
      if ([regex]::IsMatch($line, '^\s*([-*+]\s+|\d+\.\s+|>\s+)') -and $buffer.Count -gt 0) {
        & $flush
      }
      if ($buffer.Count -eq 0) { $rewritten++ }
      [void]$buffer.Add($trimmed)
    }
    if ($buffer.Count -gt 0) { & $flush }

    if ($DryRun) {
      Write-Output ('dry run: ' + [System.IO.Path]::GetFileName($full) + ' -> ' + $output.Count + ' lines')
    } else {
      [System.IO.File]::WriteAllLines($full, $output, (New-Object System.Text.UTF8Encoding $false))
      Write-Output ([System.IO.Path]::GetFileName($full) + ': ' + $rewritten + ' blocks, ' + $output.Count + ' lines')
    }
  }
}
Write-Output ('total blocks: ' + $totalParagraphs)
