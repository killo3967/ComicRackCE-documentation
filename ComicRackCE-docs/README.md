# ComicRack CE — development documentation

Base documentation for writing C# plugins for **ComicRack Community Edition**
and for porting the old IronPython plugins to C#.

Everything here is generated or read from two concrete sources: the installed
binary and the `maforget/ComicRackCE` repository. Detailed provenance in
[`docs/legacy-sources.md`](docs/legacy-sources.md).

---

## Contents

| Document | What it is for |
|---|---|
| [`docs/plugin-contracts.md`](docs/plugin-contracts.md) | Plugin contracts: `.csplugin`, references, `DotNetPlugin`, hook interfaces, environment, persistence, errors |
| [`docs/porting-guide.md`](docs/porting-guide.md) | IronPython → C# port: hook map, `Scripts.old` inventory, replacements, checks |
| [`docs/reference/recipes.md`](docs/reference/recipes.md) | Recipe book: "I want to do X → use this", with the trap of each API |
| [`docs/reference/type-sheets.md`](docs/reference/type-sheets.md) | Type sheets for the 8 core types, member by member, with semantics quoted from the code |
| [`docs/reference/api-usage.md`](docs/reference/api-usage.md) | Which members the ecosystem really uses: ranking measured over 75 plugins |
| [`docs/api/README.md`](docs/api/README.md) | API menu: 1305 types in 58 namespaces, one file per namespace (the large ones split up) |
| [`docs/api/index.md`](docs/api/index.md) | Alphabetical type index: look up the name and jump straight to its sheet |
| [`docs/legacy-sources.md`](docs/legacy-sources.md) | Provenance, historical ComicRack material and its limits |
| [`docs/update-docs-prompt.md`](docs/update-docs-prompt.md) | Script for automating maintenance: provenance stamp, citation checker and update protocol |
| [`templates/plugin.csproj`](templates/plugin.csproj) | MSBuild project template that mirrors the internal compiler |
| [`tools/dump-api.ps1`](tools/dump-api.ps1) | Generates `docs/api/README.md` from the installed binaries |

---

## Quick start

### Writing a plugin

1. Folder `%APPDATA%\cYo\ComicRack Community Edition\Scripts\<Nombre>\`.
2. `<Nombre>.csplugin`:

   ```ini
   [Plugin]
   LangVersion=latest
   ```

Do not declare `System.Windows.Forms` or `System.Drawing`: they come by default.
Neither `cYo.Common.dll` nor the product DLLs.

3. `<Nombre>.cs`:

   ```csharp
   using cYo.Projects.ComicRack.Engine;
   using cYo.Projects.ComicRack.Plugins;

   [assembly: PluginApiVersion(1)]

   public class MiPlugin : DotNetPlugin, IBooks
   {
       public override string Key { get; set; } = "MiPlugin";
       public override string Name { get; set; } = "Mi plugin";
       public override string Description { get; set; } = "Qué hace";
       public override string Image { get; set; } = "MiPlugin.png";

       public void Execute(ComicBook[] books)
       {
           foreach (ComicBook book in books)
               Console.WriteLine(book.FilePath);
       }
   }
   ```

4. Copy `templates/plugin.csproj` next to the `.cs`, adjust `AssemblyName` and
   build locally until it is clean. That is the fast loop; use ComicRack only to
   test at run time.
5. Restart ComicRack and check **Preferences > Scripts**. To see compilation or
   load errors: `ComicRack.exe -ssc`.

### Regenerating the API

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File tools\dump-api.ps1
```

Parameters: `-Dir` (ComicRack installation) and `-Out` (markdown destination).
The script needs no dependencies: it loads the installed DLLs by reflection and
writes the markdown.

### Checking the source citations

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File tools\check-citations.ps1
```

The documentation cites the source with the file and the symbol. The line number
appears only when the line itself is the data: a number pinned to a commit
silently goes stale as soon as the source moves. Every citation refers to commit
`2d2e03a` of `maforget/ComicRackCE`.

The checker walks the `.md` files, resolves every citation against the clone and
fails if the file does not exist or if the symbol does not appear in it. With
`-Fix` it corrects the lines that have only moved, and it never accepts an
orphan statement. It exits with code 2 if the clone is missing.

The clone is reference material, not part of this repository: 111 MB that no
generator uses. It lives in the sibling folder `ComicRackCE-source` and is
rebuilt in a few seconds:

```powershell
git clone --depth 1 https://github.com/maforget/ComicRackCE.git ..\ComicRackCE-source
```

With `--depth 1` the copy brings the remote tip, which today is exactly
`2d2e03a`. When the project moves on, going back to this commit needs the
history: clone without `--depth` and finish with
`git -C ..\ComicRackCE-source checkout 2d2e03a`.

---

## Rules that save hours

- **Reference parity.** The local `.csproj` must mirror what the internal
  compiler sees: default set + `hostReferences` + whatever the `.csplugin`
  declares. Any extra reference compiles locally and fails in ComicRack with
  `CS0103`/`CS0246`.
- **`PCount` with a setter** in `ICreateBookList`.
- **`IShutdown.Execute(bool user_is_closing)`**, not `Execute()`.
- **A single class cannot** implement both `IBooks` and `IComicInfoHtml`: same
  signature, different return type.
- **Saving is explicit**: the database persists itself; the comic file requires
  `WriteInfoToFile`.
- **`ComicRack.exe` is not referenced**: for the whole library use
  `ILibrary.Execute(books)`.

---

## Status

| Item | Status |
|---|---|
| Plugin contracts | Verified (source + binary) |
| Generated public API | 1305 types, public and protected, regenerable |
| Recipes and type sheets | First 12 recipes and 8 sheets; the remaining members keep their signature with no semantics read |
| Porting guide | Complete except for the run-time validation of each plugin |
| `Scripts.old` port | Pending: start with `Proposed Values` |

The one thing this documentation cannot close is the concrete behavior of each
plugin at run time. That is observed with `-ssc` over a real selection of
comics.
