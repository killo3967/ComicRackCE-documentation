# Recipes: I want to do X → use this

Full signatures are in [`../api/README.md`](../api/README.md); the plugin
contracts, in [`../plugin-contracts.md`](../plugin-contracts.md). This file only
holds tasks, each with its trap.

The snippets are C# that compiles inside `Execute`, unless stated otherwise.

---

## 1. Walk the library or the selection

```csharp
public class MiPlugin : DotNetPlugin, IBooks, ILibrary
{
    public override string Key { get; set; } = "MiPlugin";
    public override string Name { get; set; } = "Mi plugin";

    public void Execute(ComicBook[] books)      // IBooks and ILibrary share a signature
    {
        foreach (ComicBook book in books) { /* ... */ }
    }
}
```

**The trap:** do not call `IApplication.GetLibraryBooks()` for this. A hook of
type `Library` already receives **all** books in the parameter. And note:
`IBooks` and `ILibrary` have the same signature, so a single implementation
serves both hooks.

---

## 2. Read and write metadata

```csharp
string resumen = book.Summary;
book.Summary = "texto nuevo";
book.Rating = 4.5f;
book.Tags = string.Join(", ", new[] { "clasico", "releido" });
```

| Effect | When |
|---|---|
| `ComicBookIsDirty` is set | On assigning any writable property |
| Saved to the database | Only when the library is persisted (`DatabaseManager` → `ComicDatabase.SaveXml`) |
| Written inside the file | **Never** on its own: you must call `WriteInfoToFile` |

See recipe 5.

---

## 3. Know whether a comic is usable before touching it

```csharp
if (!book.IsValidComicBook) continue;      // is there a reader for its extension?
if (book.FileIsMissing) continue;          // is the file missing?
```

**The trap:** `IsValidComicBook` (`ComicBook.cs`) does **not** check that the
file exists. It only verifies that `FilePath` is not empty and that a *reader*
is registered for that extension. For existence, use `FileIsMissing` or
`File.Exists(book.FilePath)`.

---

## 4. Custom values (a field of your own per comic)

```csharp
string previo = book.GetCustomValue("mi_plugin_idioma");
book.SetCustomValue("mi_plugin_idioma", "es");
foreach (cYo.Common.StringPair par in book.GetCustomValues())
    Console.WriteLine(par.Key + " = " + par.Value);

book.SetCustomValue("mi_plugin_idioma", "");   // this DELETES the key
```

**Two traps** (`ComicBook.cs:1792` and `1805`):

- `SetCustomValue(key, "")` **removes** the key: it does not leave it empty.
- It is not a property: it rewrites the whole serialised `CustomValuesStore`
  string on every call. If you are going to write ten keys of the same book, do
  it in a single block, not in a scattered loop.

---

## 5. Save: database or inside the file

```csharp
// Database only: do nothing else, the library persists the change.
book.Summary = "texto";

// Also inside the comic:
var ajustes = new AjustesDeActualizacion
{
    UpdateComicFiles = true,
    UpdateComicBookFiles = true,
    AutoUpdateComicsFiles = false
};
if (!book.WriteInfoToFile(ajustes, withRefreshFileProperties: true))
    Console.WriteLine("no se pudo escribir en " + book.FilePath);
```

`AjustesDeActualizacion` is your own class that implements
`IComicUpdateSettings`.

**The trap** (`ComicBook.cs`): `WriteInfoToFile` returns `false`
**without throwing an exception** if the comic is not local, if the file does
not exist, or if it is read-only. Ignoring the return value means losing the
changes silently. Always check the `bool`.

---

## 6. Filter a collection with the engine filters

```csharp
using cYo.Projects.ComicRack.Engine;

var soloLocales = ComicBookCollection.Filter(
    ComicBookFilterType.Library | ComicBookFilterType.IsLocal, books);
```

**The trap** (`ComicBookCollection.cs`): `ComicBookFilterType` values are
**combinable flags**, not mutually exclusive values. The method applies
`HasFlag` and chains `Where`, so they combine with `|`. Verified meanings:
`Library` ≈ `IsInContainer`, `NotInLibrary` ≈ `!IsInContainer`, `IsLocal` ≈
`EditMode.IsLocalComic()`.

---

## 7. Smart list (`ICreateBookList`)

```csharp
public class MiFiltro : DotNetPlugin, ICreateBookList
{
    public override string Key { get; set; } = "MiFiltro";
    public override string Name { get; set; } = "Mi filtro";

    public int PCount { get; set; } = 1;    // with setter: get alone gives CS0535

    public IEnumerable<ComicBook> Execute(ComicBook[] books, string a, string b)
    {
        return books.Where(x => (x.Summary ?? "").Length > 100);
    }
}
```

**The trap:** `PCount` declares how many arguments the filter uses. If you
declare two and `b` arrives empty, your comparison may filter nothing; validate
the argument before using it.

---

## 8. Thumbnails and pages

```csharp
var app = ComicRack.App;                    // protected property, after OnLoad
Bitmap portada = app.GetComicThumbnail(book, 0);
Bitmap pagina = app.GetComicPage(book, 3);
if (pagina == null) return;                 // the cache may fail
try { /* use it */ } finally { pagina.Dispose(); }   // it is a copy: it is yours
```

Both read from `Program.ImagePool` (`MainForm.cs:4243` and `4262`):
`GetComicPage` uses the page cache and `GetComicThumbnail` the thumbnail cache.
**Neither renders on demand**: if the image is not in the cache, they return
`null`.

Both hand back a `Clone()` that belongs to the caller. In a loop over 200 comics
without `Dispose` that is 200 retained bitmaps. See recipe 15.

---

## 9. Get the environment (owner window, App, localization)

The hook interfaces do **not** receive `IPluginEnvironment`. You reach it
through the protected `ComicRack` property of `DotNetPlugin`, which is filled
right before `OnLoad`:

```csharp
public class MiPlugin : DotNetPlugin, IBooks
{
    private IApplication app;
    private IWin32Window owner;

    protected override void OnLoad()
    {
        app = ComicRack.App;
        owner = ComicRack.MainWindow;
        Log("cargado desde " + ScriptPath);
    }

    public void Execute(ComicBook[] books)
    {
        using (var dlg = new Form { Text = "Mi diálogo" })
            dlg.ShowDialog(owner);
    }
}
```

**The trap:** in the constructor, `ComicRack` and `ScriptPath` are `null`. Any
initialization that uses them goes in `OnLoad()`. And if `OnLoad` throws,
**all** hooks of the class stop being registered.

---

## 10. Long operation without freezing the interface

```csharp
using (var progreso = new Form { Text = "Procesando", Width = 400, Height = 120 })
{
    var barra = new ProgressBar { Maximum = books.Length, Dock = DockStyle.Fill };
    progreso.Controls.Add(barra);
    progreso.Shown += (s, e) =>
    {
        for (int i = 0; i < books.Length; i++)
        {
            // work per comic
            barra.Value = i + 1;
            Application.DoEvents();
            if (progreso.IsDisposed) break;
        }
        progreso.Close();
    };
    progreso.ShowDialog(owner);
}
```

Exceptions inside `Execute` show the user nothing: wrap the body in `try/catch`
and report through `MessageBox` or through the `-ssc` console.

---

## 11. Persistent settings

```csharp
EngineConfiguration.Default.MiAjuste = 42;   // singleton loaded from IniFile.Default
```

**The trap:** `EngineConfiguration.Default` (`EngineConfiguration.cs`) is the
engine settings, shared with ComicRack:
**do not put plugin keys of your own in there**, because you are writing to the
application INI. For your own data, keep an INI next to the `.cs` or a string in
`SetCustomValue` / `Properties.Settings`.

---

## 12. Debug

```csharp
Log("algo pasó");   // -> [MiPlugin.Execute] algo pasó   (Command.LogDefault)
```

`Log` is a protected method of `DotNetPlugin`; it fills in the name of the class
and of the calling method thanks to `[CallerMemberName]`. It writes to the same
channel as the script console.

```
ComicRack.exe -ssc
```

Messages you will see and what they mean:

| Message | Meaning |
|---|---|
| `Compiling source plugin '...'` | Recompiling: the `.cs`, the `.csplugin` or a reference changed |
| `Source plugin '...' is unchanged, using '...'` | Valid cache, it does not recompile |
| `... does not compile and is skipped:` | The lines with the Roslyn errors follow |
| `Failed to load source plugin '...': ...` | Load failure: missing reference, locked DLL, etc. |
| `Skipped source plugin '...': ...` | `PluginApiCheck` rejected the API version |

---

## 13. Remove a comic from the library

```csharp
bool quitado = ComicRack.App.RemoveBook(book);
```

**What it does** (`MainForm.cs:4318`): `Program.Database.Remove(cb)`, which ends
up in `Books.Remove` (`ComicBookContainer.cs`). It takes the comic out of the
**collection**; it does not touch the file on disk or its `ComicInfo.xml`.

Only 2 plugins in the corpus use it, but the nuance matters: whoever expects a
physical deletion gets a silent surprise.

---

## 14. Add a new comic

```csharp
ComicBook nuevo = ComicRack.App.AddNewBook(showDialog: false);
if (nuevo == null) return;      // the dialog was cancelled
nuevo.Series = "Mi serie";
```

**What it does** (`MainForm.cs:1881`): it creates the `ComicBook` with
`AddedTime = Now` and adds it to the database, but **returns `null`** if
`showDialog` is `true` and the user cancels. Always check the result before
using it.

---

## 15. Methods that fail by returning `null` or `false`

None of them throws an exception. All of them warn through the return value, and
almost all the ports ignore that value.

| Method | Fails like this | Why |
|---|---|---|
| `GetComicThumbnail`, `GetComicPage` | `null` | The empty `catch` in `MainForm` turns any failure into `null` |
| `SetCustomBookThumbnail` | `false` | `cb.IsLinked` (comic linked to a device) |
| `AddNewBook` | `null` | Dialog cancelled by the user |
| `WriteInfoToFile` | `false` | It is not local, the file does not exist, or it is read-only |
| `RemoveBook` | `false` | The comic was not in the collection |

And two that also hand over memory: `GetComicThumbnail` and `GetComicPage`
return a `Clone()` owned by the caller. In a loop over 200 comics without
`Dispose` that is 200 retained bitmaps.
