# Generates the browsable API reference from the ComicRack CE assemblies installed on this machine.
#
# Output: a menu (docs/api/README.md) plus one markdown file per namespace, grouped in a folder per
# assembly. A namespace with more than MaxTypesPerFile types is split alphabetically into chunks,
# so no single file becomes a 12000 line wall.
#
# Scope note: PUBLIC *and* PROTECTED members are dumped. A plugin class derives from DotNetPlugin
# and the useful extension points there are protected (ComicRack, ScriptPath, OnLoad, Log); a
# public-only dump hides them and makes the base class look empty.
#
# Usage:
#   powershell -NoProfile -ExecutionPolicy Bypass -File tools\dump-api.ps1
#   powershell ... -File tools\dump-api.ps1 -Dir 'D:\Other\ComicRack' -OutDir 'docs\api'

param(
  [string]$Dir = 'C:\Program Files\ComicRack Community Edition',
  [string]$OutDir = 'docs\api',
  [int]$MaxTypesPerFile = 120,
  [string[]]$Assemblies = @('ComicRack.Engine', 'ComicRack.Engine.Display.Forms', 'ComicRack.Plugins', 'cYo.Common', 'cYo.Common.Windows')
)

$ErrorActionPreference = 'Stop'
$bt = [string][char]96   # markdown code fence character
$Assemblies = @($Assemblies -split ',' | ForEach-Object { $_.Trim() } | Where-Object { $_ })

if (-not (Test-Path -LiteralPath $Dir)) { throw ('ComicRack directory not found: ' + $Dir) }

$loaded = New-Object System.Collections.ArrayList
foreach ($name in $Assemblies) {
  $file = Join-Path $Dir ($name + '.dll')
  if (-not (Test-Path -LiteralPath $file)) {
    Write-Warning ('skipping missing assembly: ' + $file)
    continue
  }
  try { [void]$loaded.Add([Reflection.Assembly]::LoadFrom($file)) }
  catch { Write-Warning ('cannot load ' + $name + ' : ' + $_.Exception.Message) }
}
if ($loaded.Count -eq 0) { throw 'no assembly could be loaded' }

# ---------------------------------------------------------------- formatting helpers

function Format-Type([Type]$t) {
  if ($null -eq $t) { return '?' }
  # A generic parameter (the T of List<T>) is not a nested type: it has its own name.
  if ($t.IsGenericParameter) { return $t.Name }
  $name = $t.Name
  if ($t.IsGenericType) {
    $bare = ($t.Name -split [char]96)[0]
    $inner = @($t.GetGenericArguments() | ForEach-Object { Format-Type $_ }) -join ', '
    $name = $bare + '<' + $inner + '>'
  } elseif ($t.IsArray) {
    $name = (Format-Type $t.GetElementType()) + '[]'
  } elseif ($t.IsByRef) {
    $name = (Format-Type $t.GetElementType()) + '&'
  }
  if ($t.IsNested) { $name = (Format-Type $t.DeclaringType) + '.' + $name }
  # An arity name (`IMatcher`1`) would break a markdown code span.
  $name = $name.Replace([string][char]96, "'")
  return $name
}

function Format-Params($parameters) {
  $parts = @()
  foreach ($p in @($parameters)) {
    $prefix = ''
    if ($p.IsOut) { $prefix = 'out ' } elseif ($p.ParameterType.IsByRef) { $prefix = 'ref ' }
    if ($p.HasDefaultValue) { $prefix = $prefix + 'optional ' }
    $parts += ($prefix + (Format-Type $p.ParameterType) + ' ' + $p.Name)
  }
  return ($parts -join ', ')
}

# 'public', 'protected' or 'protected internal'; $null when a plugin cannot see the member.
function Access([Reflection.MethodBase]$m) {
  if ($null -eq $m) { return $null }
  if ($m.IsPublic) { return 'public' }
  if ($m.IsFamily) { return 'protected' }
  if ($m.IsFamilyOrAssembly) { return 'protected internal' }
  return $null
}

function Access-Of-Property($property) {
  $access = Access $property.GetGetMethod($true)
  if (-not $access) { $access = Access $property.GetSetMethod($true) }
  return $access
}

function Format-Accessors($property) {
  $accessors = @()
  if (Access $property.GetGetMethod($true)) { $accessors += 'get' }
  if (Access $property.GetSetMethod($true)) { $accessors += 'set' }
  return ($accessors -join '/')
}

function Code([string]$text) { return $bt + $text + $bt }

function Slug([string]$text) {
  $slug = $text -replace '[^A-Za-z0-9._-]', '-'
  return $slug.Trim('-')
}

# ---------------------------------------------------------------- type rendering

$bindings = [Reflection.BindingFlags]'Public,NonPublic,Instance,Static,DeclaredOnly'

function Render-Type($type) {
  $lines = New-Object System.Collections.ArrayList
  $typeLabel = Format-Type $type

  $kind = 'class'
  if ($type.IsInterface) { $kind = 'interface' }
  elseif ($type.IsEnum) { $kind = 'enum' }
  elseif ($type.IsValueType) { $kind = 'struct' }
  elseif ($type.IsAbstract -and $type.IsSealed) { $kind = 'static class' }
  elseif ($type.IsAbstract) { $kind = 'abstract class' }

  $header = '### ' + (Code $typeLabel) + ' - ' + $kind
  if ($type.BaseType -and $type.BaseType.FullName -ne 'System.Object' -and -not $type.IsEnum) {
    $header = $header + ' : ' + (Format-Type $type.BaseType)
  }
  $interfaces = @($type.GetInterfaces() | Where-Object { $_.Namespace -like 'cYo*' } | ForEach-Object { Format-Type $_ })
  if ($interfaces.Count -gt 0) { $header = $header + ' (implements ' + ($interfaces -join ', ') + ')' }
  [void]$lines.Add($header)
  [void]$lines.Add('')

  if ($type.IsEnum) {
    $values = @([Enum]::GetNames($type))
    [void]$lines.Add('**Values** (' + $values.Count + '):')
    [void]$lines.Add('')
    $prefix = '- '
    $line = $prefix
    $indent = ' ' * $prefix.Length
    foreach ($value in $values) {
      $piece = $value + ', '
      if (($line.Length + $piece.Length) -gt 96 -and $line.Trim().Length -gt 0) {
        [void]$lines.Add($line.TrimEnd())
        $line = $indent
      }
      $line = $line + $piece
    }
    if ($line.Trim().Length -gt 0) { [void]$lines.Add($line.TrimEnd().TrimEnd(',')) }
    [void]$lines.Add('')
    return $lines
  }

  $members = @($type.GetMembers($bindings))
  $body = New-Object System.Collections.ArrayList

  foreach ($ctor in @($members | Where-Object { $_.MemberType -eq 'Constructor' })) {
    $access = Access $ctor
    if (-not $access) { continue }
    [void]$body.Add('- ' + (Code ($access + ' new ' + $typeLabel + '(' + (Format-Params $ctor.GetParameters()) + ')')))
  }
  foreach ($property in @($members | Where-Object { $_.MemberType -eq 'Property' } | Sort-Object Name)) {
    $access = Access-Of-Property $property
    if (-not $access) { continue }
    $accessors = Format-Accessors $property
    $static = ''
    if ($property.GetGetMethod($true) -and $property.GetGetMethod($true).IsStatic) { $static = 'static ' }
    [void]$body.Add('- ' + (Code ($access + ' ' + $static + (Format-Type $property.PropertyType) + ' ' + $property.Name)) + ' (' + $accessors + ')')
  }
  foreach ($field in @($members | Where-Object { $_.MemberType -eq 'Field' -and -not $_.IsSpecialName } | Sort-Object Name)) {
    $access = $null
    if ($field.IsPublic) { $access = 'public' } elseif ($field.IsFamily) { $access = 'protected' } elseif ($field.IsFamilyOrAssembly) { $access = 'protected internal' }
    if (-not $access) { continue }
    $static = ''
    if ($field.IsStatic) { $static = 'static ' }
    $mods = ''
    if ($field.IsInitOnly) { $mods = ' readonly' }
    [void]$body.Add('- ' + (Code ($access + ' ' + $static + (Format-Type $field.FieldType) + ' ' + $field.Name)) + $mods + ' (field)')
  }
  foreach ($method in @($members | Where-Object { $_.MemberType -eq 'Method' -and -not $_.IsSpecialName } | Sort-Object Name)) {
    $access = Access $method
    if (-not $access) { continue }
    $mods = @()
    if ($method.IsStatic) { $mods += 'static' }
    if ($method.IsAbstract) { $mods += 'abstract' }
    if ($method.IsVirtual -and -not $method.IsAbstract) { $mods += 'virtual' }
    $prefix = ''
    if ($mods.Count -gt 0) { $prefix = ($mods -join ' ') + ' ' }
    [void]$body.Add('- ' + (Code ($access + ' ' + $prefix + (Format-Type $method.ReturnType) + ' ' + $method.Name + '(' + (Format-Params $method.GetParameters()) + ')')))
  }

  if ($body.Count -eq 0) { [void]$lines.Add('_No declared members._') }
  else { foreach ($item in $body) { [void]$lines.Add($item) } }
  [void]$lines.Add('')
  return $lines
}

# ---------------------------------------------------------------- collect and split

$catalog = New-Object System.Collections.ArrayList
foreach ($assembly in $loaded) {
  $asmName = $assembly.GetName().Name
  $types = @()
  try { $types = @($assembly.GetExportedTypes() | Sort-Object FullName) }
  catch [Reflection.ReflectionTypeLoadException] {
    $types = @($_.Exception.Types | Where-Object { $_ -ne $null -and $_.IsPublic } | Sort-Object FullName)
    Write-Warning ($asmName + ' : some types could not be loaded')
  }
  $byNamespace = $types | Group-Object { if ($_.Namespace) { $_.Namespace } else { '(global)' } } | Sort-Object Name
  foreach ($group in $byNamespace) {
    $chunks = New-Object System.Collections.ArrayList
    $current = New-Object System.Collections.ArrayList
    foreach ($type in $group.Group) {
      [void]$current.Add($type)
      if ($current.Count -ge $MaxTypesPerFile) { [void]$chunks.Add(@($current)); $current.Clear() }
    }
    if ($current.Count -gt 0) { [void]$chunks.Add(@($current)) }

    [void]$catalog.Add([pscustomobject]@{
      Asm      = $asmName
      AsmSlug  = Slug $asmName
      Namespace = $group.Name
      Total    = $group.Count
      Chunks   = $chunks
    })
  }
}

# ---------------------------------------------------------------- write the pages

$outRoot = [System.IO.Path]::GetFullPath($OutDir)
if (-not (Test-Path -LiteralPath $outRoot)) { [void](New-Item -ItemType Directory -Path $outRoot -Force) }
$utf8 = New-Object System.Text.UTF8Encoding $false
$writtenFiles = 0
$writtenTypes = 0
$indexEntries = New-Object System.Collections.ArrayList

foreach ($entry in $catalog) {
  $asmDir = Join-Path $outRoot $entry.AsmSlug
  if (-not (Test-Path -LiteralPath $asmDir)) { [void](New-Item -ItemType Directory -Path $asmDir -Force) }
  $baseName = Slug $entry.Namespace
  $chunkCount = $entry.Chunks.Count
  $anchorsUsed = New-Object System.Collections.Generic.HashSet[string]

  for ($c = 0; $c -lt $chunkCount; $c++) {
    $types = $entry.Chunks[$c]
    $suffix = ''
    if ($chunkCount -gt 1) { $suffix = '-' + ($c + 1).ToString('00') }
    $fileName = $baseName + $suffix + '.md'
    $filePath = Join-Path $asmDir $fileName

    $first = $types[0].Name
    $last = $types[$types.Count - 1].Name
    $rangeLabel = $entry.Namespace
    if ($chunkCount -gt 1) { $rangeLabel = $rangeLabel + ' (' + ($c + 1) + '/' + $chunkCount + ': ' + $first + ' - ' + $last + ')' }

    $sb = New-Object System.Text.StringBuilder
    [void]$sb.AppendLine('[API menu](../README.md) | ' + (Code $entry.Asm))
    [void]$sb.AppendLine('')
    [void]$sb.AppendLine('# ' + (Code $rangeLabel))
    [void]$sb.AppendLine('')
    [void]$sb.AppendLine('- Types: ' + $types.Count + ' of ' + $entry.Total + ' in the namespace')
    if ($chunkCount -gt 1) {
      if ($c -gt 0) { [void]$sb.AppendLine('- Previous: [' + (Slug $entry.Namespace) + '-' + $c.ToString('00') + '.md](' + (Slug $entry.Namespace) + '-' + $c.ToString('00') + '.md)') }
      if ($c -lt $chunkCount - 1) { [void]$sb.AppendLine('- Next: [' + (Slug $entry.Namespace) + '-' + ($c + 2).ToString('00') + '.md](' + (Slug $entry.Namespace) + '-' + ($c + 2).ToString('00') + '.md)') }
    }
    [void]$sb.AppendLine('')

    foreach ($type in $types) {
      # Stable anchor, so the alphabetical index links to the type and not only to the file.
      $anchorBase = 't-' + ($type.Name.ToLowerInvariant() -replace '[^a-z0-9]', '')
      $anchor = $anchorBase
      $dup = 2
      while ($anchorsUsed.Contains($anchor)) { $anchor = $anchorBase + '-' + $dup; $dup++ }
      [void]$anchorsUsed.Add($anchor)
      [void]$sb.AppendLine('<a id="' + $anchor + '"></a>')
      [void]$indexEntries.Add([pscustomobject]@{
          Name      = (Format-Type $type)
          Anchor    = $anchor
          File      = ($entry.AsmSlug + '/' + $fileName)
          Namespace = $entry.Namespace
        })
      foreach ($line in (Render-Type $type)) { [void]$sb.AppendLine($line) }
      $writtenTypes++
    }
    [void]$sb.AppendLine('---')
    [void]$sb.AppendLine('')
    [void]$sb.AppendLine('[Back to the menu](../README.md)')

    [System.IO.File]::WriteAllText($filePath, $sb.ToString(), $utf8)
    $entry.Chunks[$c] = [pscustomobject]@{ Types = $types; File = ($entry.AsmSlug + '/' + $fileName); Label = $rangeLabel }
    $writtenFiles++
  }
}

# ---------------------------------------------------------------- write the menu

$menu = New-Object System.Text.StringBuilder
$totalTypes = ($catalog | Measure-Object Total -Sum).Sum
[void]$menu.AppendLine('# ComicRack CE API')
[void]$menu.AppendLine('')
[void]$menu.AppendLine(($totalTypes.ToString() + ' types in ' + $catalog.Count + ' namespaces, spread over ' + $writtenFiles + ' files.'))
[void]$menu.AppendLine('')
[void]$menu.AppendLine('Generated by ' + (Code 'tools/dump-api.ps1') + ' from the installed DLLs. Do not edit by hand.')
[void]$menu.AppendLine('')
[void]$menu.AppendLine('- Scope: the **public and protected** members declared in each type, without inherited ones. Inherited members live in the base class.')
[void]$menu.AppendLine('- The protected ones matter: in ' + (Code 'DotNetPlugin') + ' the extension points (' + (Code 'ComicRack') + ', ' + (Code 'ScriptPath') + ', ' + (Code 'OnLoad') + ', ' + (Code 'Log') + ') are protected.')
[void]$menu.AppendLine('')
[void]$menu.AppendLine('## Before diving in here')
[void]$menu.AppendLine('')
[void]$menu.AppendLine('| Document | What it is for |')
[void]$menu.AppendLine('|---|---|')
[void]$menu.AppendLine('| [Plugin contracts](../plugin-contracts.md) | How a plugin hooks in: ' + (Code '.csplugin') + ', references, interfaces, lifecycle |')
[void]$menu.AppendLine('| [Recipes](../reference/recipes.md) | "I want to do X → use this" |')
[void]$menu.AppendLine('| [Type sheets](../reference/type-sheets.md) | What each member of the eight central types does |')
[void]$menu.AppendLine('| [Alphabetical index of types](index.md) | The 1305 types by name, each one linking straight to its sheet |')
[void]$menu.AppendLine('')

$byAssembly = $catalog | Group-Object Asm
foreach ($assemblyGroup in $byAssembly) {
  $asmTypes = ($assemblyGroup.Group | Measure-Object Total -Sum).Sum
  [void]$menu.AppendLine('## ' + $assemblyGroup.Name + ' (' + $asmTypes + ' types)')
  [void]$menu.AppendLine('')
  [void]$menu.AppendLine('| Namespace | Types |')
  [void]$menu.AppendLine('|---|---|')
  foreach ($entry in ($assemblyGroup.Group | Sort-Object Namespace)) {
    if ($entry.Chunks.Count -eq 1) {
      $target = $entry.Chunks[0]
      [void]$menu.AppendLine('| [' + $entry.Namespace + '](' + $target.File + ') | ' + $entry.Total + ' |')
    } else {
      $links = @()
      for ($i = 0; $i -lt $entry.Chunks.Count; $i++) {
        $target = $entry.Chunks[$i]
        $links += ('[' + ($i + 1) + '](' + $target.File + ')')
      }
      [void]$menu.AppendLine('| ' + $entry.Namespace + ' | ' + $entry.Total + ' (' + ($links -join ' ') + ') |')
    }
  }
  [void]$menu.AppendLine('')
}

$menuPath = Join-Path $outRoot 'README.md'
[System.IO.File]::WriteAllText($menuPath, $menu.ToString(), $utf8)

# ---------------------------------------------------------------- alphabetical type index

$letters = $indexEntries | Group-Object { $first = $_.Name.Substring(0, 1).ToUpperInvariant(); if ($first -match '[A-Z]') { $first } else { '#' } } | Sort-Object Name

$idx = New-Object System.Text.StringBuilder
[void]$idx.AppendLine('# Alphabetical index of types')
[void]$idx.AppendLine('')
[void]$idx.AppendLine(($indexEntries.Count.ToString() + ' types. Each entry links to the concrete type inside its file.'))
[void]$idx.AppendLine('')
[void]$idx.AppendLine('[API menu](README.md)')
[void]$idx.AppendLine('')
[void]$idx.AppendLine('Go to: ' + (($letters | ForEach-Object { '[' + $_.Name + '](#' + ($_.Name.ToLowerInvariant()) + ')' }) -join ' · '))
[void]$idx.AppendLine('')

foreach ($letter in $letters) {
  [void]$idx.AppendLine('<a id="' + $letter.Name.ToLowerInvariant() + '"></a>')
  [void]$idx.AppendLine('')
  [void]$idx.AppendLine('## ' + $letter.Name)
  [void]$idx.AppendLine('')
  $seen = New-Object System.Collections.Generic.HashSet[string]
  foreach ($entry in ($letter.Group | Sort-Object Name, Namespace)) {
    $line = '- [' + $entry.Name + '](' + $entry.File + '#' + $entry.Anchor + ') — ' + $entry.Namespace
    [void]$idx.AppendLine($line)
  }
  [void]$idx.AppendLine('')
}

$indexPath = Join-Path $outRoot 'index.md'
[System.IO.File]::WriteAllText($indexPath, $idx.ToString(), $utf8)

Write-Output ('index: ' + $indexPath)

Write-Output ('types: ' + $writtenTypes)
Write-Output ('files: ' + ($writtenFiles + 1))
Write-Output ('menu: ' + $menuPath)
