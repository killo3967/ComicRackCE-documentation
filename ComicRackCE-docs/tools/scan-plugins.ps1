# Scans a corpus of ComicRack plugins (IronPython) and ranks which .NET API members they actually use.
#
# Purpose: the semantic sheets should document the members the ecosystem really calls, not the ones a
# handful of local scripts happen to use. The corpus is read from .crplugin packages (ZIP) and loose
# .py files; nothing outside the temp folder is written except the report.
#
# The candidate member names come from the assemblies themselves (public members declared in the
# cYo.* types), so a name only counts when it is part of the API and not just a Python string method.
#
# After generating, run tools\wrap-md.ps1 on the report: the generator writes long paragraphs.
#
# Usage:
#   powershell -NoProfile -ExecutionPolicy Bypass -File tools\scan-plugins.ps1
#   powershell ... -File tools\scan-plugins.ps1 -Corpus 'T:\...\Installable Plugins (crplugin)' -Out docs\reference\api-usage.md

param(
  [string]$Corpus = 'T:\SOFTWARE (LICENCIAS Y MANUALES)\SOFTWARE\ComicRack\Plugins\Installable Plugins (crplugin)',
  [string]$Out = 'docs\reference\api-usage.md',
  [string]$Dir = 'C:\Program Files\ComicRack Community Edition',
  [int]$Top = 60,
  [string[]]$Assemblies = @('ComicRack.Engine', 'ComicRack.Engine.Display.Forms', 'ComicRack.Plugins', 'cYo.Common', 'cYo.Common.Windows')
)

$ErrorActionPreference = 'Stop'
$Assemblies = @($Assemblies -split ',' | ForEach-Object { $_.Trim() } | Where-Object { $_ })

if (-not (Test-Path -LiteralPath $Corpus)) { throw ('corpus not found: ' + $Corpus) }

# ---------------------------------------------------------------- candidate members

$memberTypes = @{}   # member name -> first declaring type seen
foreach ($name in $Assemblies) {
  $file = Join-Path $Dir ($name + '.dll')
  if (-not (Test-Path -LiteralPath $file)) { continue }
  $assembly = [Reflection.Assembly]::LoadFrom($file)
  foreach ($type in @($assembly.GetExportedTypes())) {
    foreach ($member in @($type.GetMembers([Reflection.BindingFlags]'Public,Instance,Static,DeclaredOnly'))) {
      if ($member.MemberType -eq 'Constructor' -or $member.IsSpecialName) { continue }
      # Only the surface a plugin programs against; cYo.Common appears as parameter types, not as a target.
      if (-not $type.FullName.StartsWith("cYo.Projects.ComicRack.")) { continue }
      if (-not $memberTypes.ContainsKey($member.Name)) { $memberTypes[$member.Name] = $type.Name }
    }
  }
}

# Names that collide with Python builtins, string/list methods and common wrappers: a dot-call to them
# proves nothing about the ComicRack API.
$stopWords = @(
  'append', 'join', 'split', 'replace', 'strip', 'lower', 'upper', 'format', 'find', 'index', 'count',
  'keys', 'values', 'items', 'get', 'set', 'add', 'remove', 'pop', 'sort', 'copy', 'clear', 'update',
  'startswith', 'endswith', 'encode', 'decode', 'read', 'write', 'close', 'open', 'insert', 'extend',
  'tostring', 'equals', 'gethashcode', 'gettype', 'dispose', 'subscribe', 'readline', 'writeline',
  'basename', 'dirname', 'exists', 'create', 'delete', 'move', 'time', 'now', 'today', 'max', 'min',
  'length', 'addrange', 'tolower', 'toupper', 'trim', 'contains', 'concat', 'reverse', 'clone'
)
foreach ($stop in $stopWords) { if ($memberTypes.ContainsKey($stop)) { $memberTypes.Remove($stop) } }
foreach ($stop in $stopWords) {
  foreach ($key in @($memberTypes.Keys)) { if ($key.ToLowerInvariant() -eq $stop) { $memberTypes.Remove($key) } }
}

# A name that also exists in the .NET framework proves nothing about the ComicRack API: `.Show(`,
# `.Size`, `.Point` or `.Save(` match WinForms, Drawing or Python far more often than our own types.
$frameworkNames = New-Object System.Collections.Generic.HashSet[string]
foreach ($frameworkAssembly in @('mscorlib', 'System', 'System.Core', 'System.Windows.Forms', 'System.Drawing', 'System.Xml')) {
  try { [void][Reflection.Assembly]::LoadWithPartialName($frameworkAssembly) } catch { }
}
foreach ($frameworkAssembly in @([AppDomain]::CurrentDomain.GetAssemblies() | Where-Object { $_.GetName().Name -in @('mscorlib', 'System', 'System.Core', 'System.Windows.Forms', 'System.Drawing', 'System.Xml') })) {
  try {
    foreach ($frameworkType in @($frameworkAssembly.GetExportedTypes())) {
      foreach ($frameworkMember in @($frameworkType.GetMembers([Reflection.BindingFlags]'Public,Instance,Static,DeclaredOnly'))) {
        if (-not $frameworkMember.IsSpecialName) { [void]$frameworkNames.Add($frameworkMember.Name) }
      }
    }
  } catch { }
}
foreach ($key in @($memberTypes.Keys)) {
  if ($frameworkNames.Contains($key)) { $memberTypes.Remove($key) }
}
Write-Output ('names dropped as ambiguous with the framework: ' + $frameworkNames.Count)

# ---------------------------------------------------------------- corpus

$tempRoot = Join-Path ([System.IO.Path]::GetTempPath()) ('crscan-' + [Guid]::NewGuid().ToString('N').Substring(0, 8))
[void](New-Item -ItemType Directory -Path $tempRoot -Force)

function Get-PluginSources {
  param([string]$Root, [string]$Work)
  $plugins = @()

  foreach ($package in @(Get-ChildItem -LiteralPath $Root -Recurse -Include '*.crplugin', '*.zip' -File)) {
    $target = Join-Path $Work ([System.IO.Path]::GetFileNameWithoutExtension($package.Name))
    # Expand-Archive only accepts a .zip extension: a .crplugin is a zip with another name.
    $copy = Join-Path $Work ($package.BaseName + '.zip')
    try {
      Copy-Item -LiteralPath $package.FullName -Destination $copy -Force
      if (Test-Path -LiteralPath $target) { [void](Remove-Item -LiteralPath $target -Recurse -Force) }
      Expand-Archive -LiteralPath $copy -DestinationPath $target -Force
      [void](Remove-Item -LiteralPath $copy -Force)
    } catch {
      Write-Warning ('cannot expand ' + $package.Name + ' : ' + $_.Exception.Message)
      continue
    }
    $files = @(Get-ChildItem -LiteralPath $target -Recurse -Include '*.py' -File)
    if ($files.Count -gt 0) { $plugins += [pscustomobject]@{ Name = $package.BaseName; Files = $files; Kind = 'crplugin' } }
  }

  # Loose .py files: each script is its own plugin (one hook file per script folder).
  $looseFiles = @(Get-ChildItem -LiteralPath $Root -Recurse -Include '*.py' -File | Where-Object { $_.FullName -notlike ($Work + '*') })
  foreach ($file in $looseFiles) {
    $plugins += [pscustomobject]@{ Name = $file.BaseName; Files = @($file); Kind = 'suelto' }
  }
  return $plugins
}

$plugins = @(Get-PluginSources -Root $Corpus -Work $tempRoot)
Write-Output ('plugins found: ' + $plugins.Count + ' (packages: ' + (@($plugins | Where-Object { $_.Kind -eq 'crplugin' }).Count) + ', loose: ' + (@($plugins | Where-Object { $_.Kind -eq 'suelto' }).Count) + ')')

# member name -> @{ plugins = set of plugin names; hits = counter }
$usage = @{}
$hookUsage = @{}
$hostAccess = @{
  'ComicRack.App'    = @{ Plugins = (New-Object System.Collections.Generic.HashSet[string]); Hits = 0 }
  'ComicRack.MainForm' = @{ Plugins = (New-Object System.Collections.Generic.HashSet[string]); Hits = 0 }
  'clr.AddReference' = @{ Plugins = (New-Object System.Collections.Generic.HashSet[string]); Hits = 0 }
}

$callPattern = '\.([A-Za-z_][A-Za-z0-9_]*)\s*\('
$propPattern = '\.([A-Za-z_][A-Za-z0-9_]*)\b'

foreach ($plugin in $plugins) {
  foreach ($file in $plugin.Files) {
    $text = ''
    try { $text = [System.IO.File]::ReadAllText($file.FullName) } catch { continue }

    foreach ($m in [regex]::Matches($text, $callPattern)) {
      $name = $m.Groups[1].Value
      if (-not $memberTypes.ContainsKey($name)) { continue }
      if (-not $usage.ContainsKey($name)) {
        $usage[$name] = @{ Plugins = (New-Object System.Collections.Generic.HashSet[string]); Hits = 0 }
      }
      [void]$usage[$name].Plugins.Add($plugin.Name)
      $usage[$name].Hits++
    }

    foreach ($m in [regex]::Matches($text, '(?m)^\s*#@Hook\s+(.+)$')) {
      foreach ($hook in ($m.Groups[1].Value -split ',')) {
        $hook = $hook.Trim()
        if (-not $hook) { continue }
        if (-not $hookUsage.ContainsKey($hook)) { $hookUsage[$hook] = 0 }
        $hookUsage[$hook]++
      }
    }

    foreach ($key in @($hostAccess.Keys)) {
      $count = ([regex]::Matches($text, [regex]::Escape($key))).Count
      if ($count -gt 0) {
        $hostAccess[$key].Hits += $count
        [void]$hostAccess[$key].Plugins.Add($plugin.Name)
      }
    }
  }
}

# ---------------------------------------------------------------- report

$ranked = $usage.GetEnumerator() |
  ForEach-Object { [pscustomobject]@{ Member = $_.Key; Type = $memberTypes[$_.Key]; Plugins = $_.Value.Plugins.Count; Hits = $_.Value.Hits } } |
  Sort-Object @{ Expression = 'Plugins'; Descending = $true }, @{ Expression = 'Hits'; Descending = $true }

$sb = New-Object System.Text.StringBuilder
[void]$sb.AppendLine('# Which API members the real plugins use')
[void]$sb.AppendLine('')
[void]$sb.AppendLine('Generated by `tools/scan-plugins.ps1` over the corpus of IronPython plugins.')
[void]$sb.AppendLine('')
[void]$sb.AppendLine('- Corpus:')
[void]$sb.AppendLine('')
[void]$sb.AppendLine('```')
[void]$sb.AppendLine($Corpus)
[void]$sb.AppendLine('```')
[void]$sb.AppendLine('')
[void]$sb.AppendLine(('- Plugins analysed: ' + $plugins.Count))
[void]$sb.AppendLine(('- .py files read: ' + (($plugins | ForEach-Object { $_.Files.Count } | Measure-Object -Sum).Sum)))
[void]$sb.AppendLine(('- Date: ' + (Get-Date).ToString('yyyy-MM-dd')))
[void]$sb.AppendLine('')
[void]$sb.AppendLine('Method: the `.Name(` calls are counted when the name belongs to the public surface of the')
[void]$sb.AppendLine('ComicRack DLLs. Names that collide with Python or `string` methods are dropped. The column that')
[void]$sb.AppendLine('matters is **Plugins**: how many distinct plugins use the member. A member used by 20 plugins')
[void]$sb.AppendLine('justifies a type sheet; one used by a single plugin does not.')
[void]$sb.AppendLine('')
[void]$sb.AppendLine('## Ranking by number of plugins')
[void]$sb.AppendLine('')
[void]$sb.AppendLine('| Member | Declared in | Plugins | Calls |')
[void]$sb.AppendLine('|---|---|---:|---:|')
foreach ($row in ($ranked | Select-Object -First $Top)) {
  [void]$sb.AppendLine('| `' + $row.Member + '` | ' + $row.Type + ' | ' + $row.Plugins + ' | ' + $row.Hits + ' |')
}
[void]$sb.AppendLine('')
[void]$sb.AppendLine('## Hooks declared in the corpus')
[void]$sb.AppendLine('')
[void]$sb.AppendLine('| Hook | Declarations |')
[void]$sb.AppendLine('|---|---:|')
foreach ($hook in ($hookUsage.GetEnumerator() | Sort-Object Value -Descending)) {
  [void]$sb.AppendLine('| `' + $hook.Key + '` | ' + $hook.Value + ' |')
}
[void]$sb.AppendLine('')
[void]$sb.AppendLine('## Accesses a C# source plugin cannot replicate')
[void]$sb.AppendLine('')
[void]$sb.AppendLine('An IronPython plugin runs inside ComicRack and can touch the host directly. A C# source plugin')
[void]$sb.AppendLine('does not reference `ComicRack.exe`, so these accesses have no direct equivalent.')
[void]$sb.AppendLine('')
[void]$sb.AppendLine('| Access | Plugins | Occurrences |')
[void]$sb.AppendLine('|---|---:|---:|')
foreach ($key in @($hostAccess.Keys)) {
  $entry = $hostAccess[$key]
  [void]$sb.AppendLine('| `' + $key + '` | ' + $entry.Plugins.Count + ' | ' + $entry.Hits + ' |')
}
[void]$sb.AppendLine('')

$outPath = [System.IO.Path]::GetFullPath($Out)
$outDir = [System.IO.Path]::GetDirectoryName($outPath)
if (-not (Test-Path -LiteralPath $outDir)) { [void](New-Item -ItemType Directory -Path $outDir -Force) }
[System.IO.File]::WriteAllText($outPath, $sb.ToString(), (New-Object System.Text.UTF8Encoding $false))

try { [void](Remove-Item -LiteralPath $tempRoot -Recurse -Force) } catch { Write-Warning 'could not clean the temp folder' }

Write-Output ('distinct members detected: ' + $ranked.Count)
Write-Output ('report: ' + $outPath)
