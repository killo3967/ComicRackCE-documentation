# Documentation provenance

This project separates what is **verified** from what is **inherited**. Every
statement must be traceable to one of these sources.

---

## 1. Live source: the repository

`J:\ECOMICS\ComicRack documentation\ComicRackCE-source` — shallow clone of
`https://github.com/maforget/ComicRackCE`, commit `2d2e03a` (2026-11-25).

Files that support the contracts:

| File | What it contributes |
|---|---|
| `ComicRack.Plugins/CSharpSourcePluginInitializer.cs` | Reading of the `.csplugin`, default reference set, `hostReferences`, compilation cache, diagnostic messages |
| `ComicRack.Plugins/Compiler/RoslynSourcePluginCompiler.cs` | Default `LangVersion` (`14.0`), PolySharp, emission with embedded PDB |
| `ComicRack.Plugins/DotNetPluginInitializer.cs` | Loading of compiled DLLs, API check, blocking by Mark of the Web |
| `ComicRack.Engine/DatabaseManager.cs` | Library persistence (`SaveXml`) |
| `ComicRack.Engine/QueueManager.cs` | Who calls `WriteInfoToFile` to write into the file |

---

## 2. Installed binary: the truth of what runs

`C:\Program Files\ComicRack Community Edition\`

`tools/dump-api.ps1` reads `ComicRack.Engine.dll`,
`ComicRack.Engine.Display.Forms.dll`, `ComicRack.Plugins.dll`, `cYo.Common.dll`
and `cYo.Common.Windows.dll` by reflection, and writes
[`api/README.md`](api/README.md): 1305 public types.

Why the binary and not only the source:

- ComicRack CE is a decompiled derivative of the original ComicRack; drift
  between source and binary is expected.
- The installed binary is the one that will compile and load the plugin.

Fidelity check done in the current generation: `ICreateBookList.PCount` comes
out with `(get/set)`, `IShutdown.Execute(Boolean user_is_closing)`, `ISearch`
with three parameters, `ComicBookCollection` with `Filter`, `FindItemByFile`,
`FindItemByFileName`, `FindItemByFileNameSize`, `FindItemById` and
`Remove(String)`.

---

## 3. Inherited material (historical, not normative)

`T:\SOFTWARE (LICENCIAS Y MANUALES)\SOFTWARE\ComicRack\` — 1.1 GB of material
from the original ComicRack. What is relevant for documentation:

| Path | Content | Value |
|---|---|---|
| `Nueva documentacion\ComicRack_Public_Classes.md` | Dump of 168 classes, space-padded table (804 KB) | Historical |
| `Nueva documentacion\..._Clean.md`, `..._Grouped.md` | The same 168, readable | Historical |
| `Nueva documentacion\ComicRack_Classes_Methods_and_Properties_GITHUB_FINAL.md` | 100 classes with typed signatures | **The best inherited artifact** |
| `Nueva documentacion\comicrack_plugin_best_practices.md` | IronPython good practices | Valid for the `.py` files |
| `Nueva documentacion\Relacion_Hooks_ComicRack_App.md` | Hooks ↔ `ComicRack.App` | Conceptually valid |
| `Nueva documentacion\ComicRack_Plugin_Environment_EN.md` | Environment: says .NET 4.7 and IronPython 2.7.4 | **Outdated** |
| `Nueva documentacion\*.odt` | Plugin development guide; methods and properties | Historical |
| `get_comicrack_info_C\` | Original generator (IronPython): `gcri.py`, `gcri_v1.0.py`, `get_crce_info.py`, `carga_dll.py` + CSV/TXT outputs | Reference for the method |

### Known limits of that material

1. **It does not cover the plugin API.** Zero occurrences of `DotNetPlugin`,
   `IBooks`, `ILibrary`, `IEditor`, `IConfig`, `IStartup`, `IShutdown`,
   `ISearch`, `ICreateBookList`, `IPluginEnvironment`, `IApplication`,
   `IComicInfoHtml` and `PluginApiVersion` in the 15 files. Every documented
   namespace is `cYo.Projects.ComicRack.Engine.*`.
2. **It is incomplete where it does reach.** `ComicBookCollection` appears with
   a single method (`Remove(string file)`); the real class has five more.
3. **Naming from before CE.** It talks about `ComicRackEngine.dll`.
4. **Obsolete requirements.** It ignores the C# plugin path with Roslyn, which
   is the one documented here.

A copy of the repository from **March 2025** also exists in
`C:\Users\tomas\OneDrive\Escritorio\COMICRACK DOCUMENTATION\ComicRackCE-master`,
older than the .NET plugin feature: it contains neither `DotNetPlugin.cs` nor
`ComicRack.Plugins/Compiler/`. It does not work as a source.

---

## 4. Coexistence rule

- What `api/README.md` and `plugin-contracts.md` say wins: it is generated or
  read from the current binary and source.
- Inherited material is used to understand historical intent and for names that
  no longer exist, never as a contract.
- If a discrepancy appears, the dump is regenerated and the source is checked
  before touching the documentation.
