# Type sheets

The central types, member by member. Convention for each entry:

- **What it does**: behaviour read in the code, with the file and the symbol
  that proves it. The line number appears only when the line is the datum: a
  number pinned to one commit expires silently as soon as the source moves.
- **When**: the real use case.
- **Trap**: what the signature does not tell.
- If a member appears **without semantics**, its body has not been read: the
  signature is in [`../api/README.md`](../api/README.md) and it is not invented.

All citations refer to commit `2d2e03a` of `maforget/ComicRackCE`. To check that
they still hold:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File tools\check-citations.ps1
```

---

## 1. `DotNetPlugin`

`cYo.Projects.ComicRack.Plugins`. Base of every C# plugin. Full sheet in
[`../plugin-contracts.md`](../plugin-contracts.md#2-plugin-class).

| Member                         | What it does |
| ------------------------------ |:----------------------------------------------------------------------------------------------------------------------------------------- |
| `Key`                          | Unique identifier. If it is empty, the class is skipped with `Skipped .NET plugin class ...: the Key is empty` (`DotNetPluginLoader.cs`). |
| `Name`                         | Visible name. It returns `Key` by default. |
| `Enabled`                      | `true` by default. |
| `ComicRack` (protected)        | `IPluginEnvironment`. `null` until `OnLoad`. |
| `ScriptPath` (protected)       | Folder of the `.csplugin` (or of the DLL). `null` until `OnLoad`. |
| `OnLoad()` (protected)         | The real initialization. If it throws, **no** hook of the class is registered (`DotNetPlugin.cs`). |
| `Log(msg, caller)` (protected) | Writes `[Key.Método] msg` to the `Command.LogDefault` channel (`DotNetPlugin.cs`). |

**Trap**: **one instance per class** is created while the folders are scanned,
even if the plugin is disabled, and it lives until ComicRack closes
(`DotNetPlugin.cs:17-22`). The constructor must be cheap and cannot use
`ComicRack` or `ScriptPath`.

---

## 2. Hook interfaces

Exact signatures and the complete table in
[`../plugin-contracts.md`](../plugin-contracts.md#3-hook-interfaces).

What the signatures do not tell:

- The engine matches them by **interface name**, not by attribute: declaring
  them is enough.
- Several share a signature (`IBooks`, `ILibrary`, `IEditor`, `INewBooks` →
  `void Execute(ComicBook[])`), so a single implementation serves them all.
- `IComicInfoHtml` and `IQuickOpenHtml` return `string` with the same
  parameters: they **cannot** live together with `IBooks` in the same class.
- `ICreateBookList.PCount` needs a setter: the engine assigns it.

---

## 3. `ComicBook`

`cYo.Projects.ComicRack.Engine`. The model: a comic and its metadata.

| Member                                                | What it does |
| ------------------------------------------------------ |:------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `IsValidComicBook`                                     | `true` if `FilePath` is not empty **and** a *reader* is registered for its extension (`ComicBook.cs`). It does not check that the file exists. |
| `FileIsMissing`                                        | Missing-file flag. It is the correct existence indicator, not `IsValidComicBook`. |
| `WriteInfoToFile(settings, withRefreshFileProperties)` | Writes the metadata **inside the file**. It returns `false` with no exception if the comic is not local, the file does not exist or it is read-only (`ComicBook.cs`). |
| `WriteProposedValues(overwriteAll)`                    | Copies the proposed values into the real fields: `ProposedSeries`→`Series`, and so on. It only overwrites the empty ones unless `overwriteAll: true` (`ComicBook.cs`). |
| `SetCustomValue(key, value)`                           | Adds or replaces a pair in `CustomValuesStore`. With an empty `value` it **erases** the key (`ComicBook.cs`). |
| `GetCustomValue(key)`                                  | Reads from the serialized store (`ComicBook.cs`). |
| `GetCustomValues()`                                    | `IEnumerable<cYo.Common.StringPair>` with `.Key` and `.Value`. |
| `Clone()`, `CopyFrom`, `CopyTo`, `CopyDataFrom`        | Data copy between books; `CopyDataFrom` is limited to the given property list. |

**Trap**: assigning a property only marks `ComicBookIsDirty`. The database
persists itself; the comic file does not.

The metadata fields (more than 170 properties) are in
[`../api/README.md`](../api/README.md). Their product semantics (`Series`,
`Number`, `ScanInformation`, ranges) are not in the code: they come from
`ComicInfo.xsd` in the historical material.

---

## 4. `ComicBookContainer`

Base container: `Add`, `Insert`, `Remove(ComicBook)`, `GetBooks()`, `Refresh()`,
`Consolidate()`.

The semantics of each method are not verified in the code; the signatures are in
[`../api/README.md`](../api/README.md).

**What is worth knowing**: it is the base of `ComicLibrary` and `ComicDatabase`,
not of `ComicBookCollection`.

---

## 5. `ComicBookCollection`

`SmartList<ComicBook>` (namespace `Engine`). An ordered list with lookups.

| Member                                                                          | What it does |
| -------------------------------------------------------------------------------- |:--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `Filter(type, books)`                                                            | Applies the engine filters. The `ComicBookFilterType` values are **combinable flags**: the body uses `HasFlag` and chains `Where` (`ComicBookCollection.cs`). `Library` ≈ `IsInContainer`; `NotInLibrary` ≈ `!IsInContainer`; `IsLocal` ≈ `EditMode.IsLocalComic()`. |
| `FindItemByFile`, `FindItemByFileName`, `FindItemByFileNameSize`, `FindItemById` | Direct lookups. They exist only here: `ComicDatabase` does **not** inherit them. |
| `Remove(string file)`                                                            | Removes by path. |

---

## 6. `ComicLibrary` and `ComicDatabase`

`ComicLibrary : ComicBookContainer` (+ `GetSeriesStats`, `GetCustomFields`).
`ComicDatabase : ComicLibrary` (+ `Attach`, `CreateNew`, `LoadXml`, `SaveXml`,
`Backup`, `RestoreBackup`).

| Member                                               | What it does |
| ----------------------------------------------------- |:--------------------------------------------------------------------------------------------------------------------------------------------------- |
| `static ComicLibrary.GetCustomFields(books, showAll)` | Union of every custom-value key present in the books, as a `HashSet` without duplicates (`ComicLibrary.cs`). `showAll` is passed to `AddCustomValues`, which decides whether the hidden keys are included. |
| `ComicDatabase.SaveXml(file, commitCache)`            | Serializes the whole library with `XmlUtility.Store(..., compressed: false)` and, if `commitCache`, consolidates the list caches (`ComicDatabase.cs`). |
| `ComicDatabase.Attach(copy, withBooks)`               | Creates a new instance attached to the data of another one (`ComicDatabase.cs`). |

**Who calls them**: `ComicRack.Engine/DatabaseManager.cs` saves the library with
`SaveXml`. A plugin does **not** need to call it: property changes persist by
themselves.

---

## 7. `IApplication`

`cYo.Projects.ComicRack.Plugins.Automation`. It is implemented by
`ComicRack/MainForm.cs:51`, that is, the main window: the semantics of each
method are those of the whole application. It is reached through the protected
`ComicRack` property of `DotNetPlugin`, **not** as a hook parameter.

The "Plugins" column is the number of real plugins that call the method,
measured over a corpus of 75 packages with `tools/scan-plugins.ps1`. See
[`api-usage.md`](api-usage.md).

| Member                   | What it does | Plugins |
| ------------------------ |:---------------------------------------------------------------------------------------------------------------------------------------------------- | -------:|
| `GetLibraryBooks`        | `Program.Database.Books.ToArray()`: an **instant copy** of the library (`MainForm.cs`). | 11      |
| `GetComicPage`           | Page from the image cache; it **can return `null`** and it returns a `Clone()` (`MainForm.cs`). | 11      |
| `SetCustomBookThumbnail` | Assigns `CustomThumbnailKey`; it **returns `false` if `cb.IsLinked`** (`MainForm.cs`). | 10      |
| `GetComicThumbnail`      | Same as `GetComicPage`, from the thumbnail cache (`MainForm.cs`). | 9       |
| `AddNewBook`             | Creates the book with `AddedTime = Now` and adds it to the database; it **returns `null` if the dialog is cancelled** (`MainForm.cs`). | 5       |
| `RemoveBook`             | `Program.Database.Remove(cb)` → `Books.Remove`: it takes the book out of the library, it **does not delete the file** (`MainForm.cs`, `ComicBookContainer.cs`). | 2       |
| `AskQuestion`            | Returns **0, 1 or 2**: `1` OK button, `2` option, `0` anything else (`MainForm.cs`). | 2       |
| `GetComicFields`         | Semantics not read. | 1       |

### The two image traps

```csharp
var app = ComicRack.App;
Bitmap pagina = app.GetComicPage(book, 3);
if (pagina == null) return;            // the cache can fail: the catch turns it null
try { /* use pagina */ } finally { pagina.Dispose(); }   // it is a copy: it is yours
```

The image methods (`GetComicThumbnail`, `GetComicPage`, the icon ones) share the
same shape: they read from `Program.ImagePool` and return a `Clone()` or a
`CreateCopy()`. In a loop over 200 comics, forgetting the `Dispose` leaves 200
bitmaps retained.

### A shortcut that saves one call

`GetLibraryBooks` returns the whole library, but an `ILibrary` hook already
receives the books in the `books` parameter. The call only makes sense from
another hook (`IBooks`, `IConfig`, `IStartup`).

---

## 8. `EngineConfiguration`

`cYo.Projects.ComicRack.Engine.EngineConfiguration`.

| Member           | What it does |
| ---------------- |:------------------------------------------------------------------------- |
| `static Default` | Singleton loaded from `IniFile.Default` (`EngineConfiguration.cs`). |

**Trap**: this is the **engine** configuration, shared with the application. Do
not store plugin-specific keys there: you would be writing into the ComicRack
INI. For your own data, an INI next to the `.csplugin` or custom values per
comic.

The rest of its dozens of properties (`ListCoverSize`, `ThumbnailQuality`,
`ComicCaptionFormat`…) are listed in [`../api/README.md`](../api/README.md) with
no semantics read.

---

## 9. `ComicsEditModes` / `EditMode`

Extension `ComicsEditModeExtension.cs`. A **flags** enum:

| Value            | Meaning |
| ---------------- |:------------------------------------------------------------------------------- |
| `Local`          | The comic is local; `WriteInfoToFile` requires it (`ComicsEditModeExtension.cs`). |
| `EditProperties` | Properties can be edited. |
| `EditPages`      | Pages can be edited. |

Query it through the extension methods `IsLocalComic()`, `CanEditProperties()`,
`CanEditPages()`, not by comparing the enum directly.

---

## 10. `ComicInfo`: pages

`ComicPageInfo` is a **struct** (verified in the dump: `struct : ValueType`), so
what `GetPage` returns is a **copy**. Changing its fields does not change the
comic until the page is assigned back into `Pages`.

| Member                       | What it does |
| ----------------------------- |:-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `GetPage(page, add)`          | `page < 0` → `ComicPageInfo.Empty`. In range → `Pages[page]`, copied. Out of range with `add:false` → `new ComicPageInfo(page)`, which is **not** in the collection. With `add:true` it **creates** the missing pages (`ComicInfo.cs`). It locks with `ItemMonitor.Lock(Pages)`. |
| `UpdatePageType(page, value)` | The correct way: it gets the page with `add:true`, changes the type, **assigns** `Pages[page]` back and fires `FirePageChanged` (`ComicInfo.cs`). |
| `UpdatePageType(cpi, value)`  | It looks the page up with `IndexOf(cpi)`: being a struct it compares by value, so a `ComicPageInfo` built by hand may find nothing (`ComicInfo.cs`). |
| `MovePages(position, pages)`  | Semantics not read. |

```csharp
ComicPageInfo p = book.GetPage(3);      // a copy: mutating it is useless
p.PageType = ComicPageType.FrontCover;
book.Pages[3] = p;                      // only this persists
book.UpdatePageType(3, ComicPageType.FrontCover);   // or this, which already does it
```

---

## 11. `IPluginEnvironment` and `Localize`

`Localize(resourceKey, nameKey, text)` — `PluginEnvironment.cs:82`:

- An empty `resourceKey` → it returns `text` unchanged.
- Otherwise it looks the key up in a `TRDictionary` whose `ResourceFolder` is
  the plugin folder (`CommandPath`). If there is no entry, it falls back to
  `TR.Load("Script." + resourceKey)` and then to `TR.Load(resourceKey)`: the
  global ComicRack resources.
- If it does not find the key, it returns `text`.
  **It never throws and never returns `null`.**

9 plugins of the corpus use it, more than `GetComicThumbnail`. Translating a
plugin needs a resource file in its folder; without it, `Localize` is a
`return text` in disguise, and the plugin looks translated without being so.

The remaining members (`App`, `MainWindow`, `CommandPath`, `Browser`,
`OpenBooks`, `ComicDisplay`, `Theme`) are in `api/README.md`, with no semantics
read.
