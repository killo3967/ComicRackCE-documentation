# ComicRack CE plugin contracts

Working reference for writing C# plugins (`CSharpSource`). Everything in this
document is verified in one of two ways, and the document says which:

- **[source]** read in the `maforget/ComicRackCE` repository (clone at
  `J:\ECOMICS\ComicRack documentation\ComicRackCE-source`).
- **[binary]** extracted by reflection from the installed DLLs and, when it is a
  signature, checked by compiling a probe against them.

The full signatures of each type are in [`api/README.md`](api/README.md).

---

## 1. Anatomy of a source plugin

A folder under `Scripts\<Name>\` with:

| File | Role |
|---|---|
| `<Name>.csplugin` | Marker. Its presence is what makes the folder a plugin. |
| `*.cs` | Code. **All** the `.cs` of the folder and its subfolders are compiled, except `bin\` and `obj\`. **[source]** |
| `package.ini` | Optional. Package metadata for *Preferences → Script Packages*: name, version, author, description, icon. Does not affect loading. **[source]** |
| `<Name>.png` | Optional icon, 32×32, referenced from the `Image` property. |
| `*.dll` | Local references or output of an MSBuild build. The folder is registered as a library source. **[source]** |

### `.csplugin` format

INI with a single `[Plugin]` section. **All keys are optional.** **[source]**

```ini
[Plugin]
LangVersion=latest
References=Some.dll;Other.dll
FrameworkReferences=System.Web;System.Runtime.Serialization
```

| Key | Semantics |
|---|---|
| `LangVersion` | C# version. `14.0` by default; accepts `latest`. Validated with `LanguageVersionFacts.TryParse`. |
| `FrameworkReferences` | Framework assemblies or assemblies that ComicRack installs, **without extension**, separated by `;`. They are looked up in the runtime directory, `<runtime>\WPF`, the ComicRack directory and the library paths. |
| `References` | DLLs **relative to the plugin folder**, separated by `;`. If the file does not exist, loading aborts. |

### Assemblies available without declaring anything

Default set (`defaultFrameworkReferences`): **[source]**

```
mscorlib  netstandard  Microsoft.CSharp  System  System.Core  System.Data
System.Drawing  System.Net.Http  System.Windows.Forms  System.Xml  System.Xml.Linq
```

Always added by the host (`hostReferences`): **[source]**

```
ComicRack.Plugins.dll   ComicRack.Engine.dll   cYo.Common.dll   cYo.Common.Windows.dll
```

Four consequences follow from this, which are worth keeping in mind:

- `System.Windows.Forms` and `System.Drawing` are **not** declared.
- `System.Web` **can** be used: `FrameworkReferences=System.Web`.
- `cYo.Common.dll` and its types (`StringPair`, `NamedIdComponent`,
  `ILiteComponent`) are already there. Do **not** put it in `References=`,
  because only files inside the plugin folder are looked up there.
- `ComicRack.exe` is **not** there. `cYo.Projects.ComicRack.Viewer.Program` is
  not accessible by default.

### Compilation cache

The DLL is stored in a cache folder with a name derived from a hash of: the
`.csplugin`, the sources, the content of each reference, the compiler identity
and the optimization level. Unchanged, it is reused
(`Source plugin '...' is unchanged, using '...'`); changed, it is recompiled on
startup. **[source]**

Messages that appear in the console of `ComicRack.exe -ssc`:

```
Compiling source plugin '...' to '...'
Source plugin '...' is unchanged, using '...'
Source plugin '...' does not compile and is skipped:
Failed to load source plugin '...': <causa>
Skipped source plugin '...': <causa>
```

### The script package manifest (`package.ini`)

A folder under `Scripts\` is two things at once: a **compile unit** and a
**package**. `package.ini` describes the second one. No plugin initializer reads
it, so it cannot change whether the plugin loads or compiles; it only customizes
the entry that *Preferences → Script Packages* shows. **[source]**

`PackageManager.GetPackages` builds that list from the **directories** of
`Scripts\` and of the pending `.Pending\` folder, so a folder without
`package.ini` is listed anyway, filled with the defaults of
`Package.InitValues`: **[source]**

| Key | Used for | Default when missing |
|---|---|---|
| `Name` | Package name in the list | `FileToName`: folder name without extension, digits removed, `.` replaced by a space, then `StartToUpper` and `PascalToSpaced` |
| `Version` | The `V<version>` suffix | Empty: no version is shown |
| `Author` | Author text | Empty |
| `Description` | Description text | Empty |
| `Image` | The 32×32 icon of the package row | The load throws, the empty `catch` swallows it, the default box icon is drawn |
| `HelpLink` | Help target | Empty |
| `KeepFiles` | Comma-separated names preserved on update, trimmed, empty entries removed | Empty |

`Image` is resolved **relative to the package folder** — `Path.Combine(PackagePath,
value)` — and scaled to 32×32, so the value is a bare file name such as
`translate_summary_field.png`, never an absolute path. There is **no `Logo` key**:
legacy `package.ini` files carry `Logo` next to `Image`, and nothing reads it.
**[source]**

Minimal manifest:

```ini
Name		= Translate Summary Field (C#)
Author		= Killo3967
Version		= 1.0
Description	= Translates the Summary field of the comic using Google Translate
Image		= translate_summary_field.png
Keepfiles =
Helplink    =
```

### Two independent sets of names

`package.ini` and the plugin class describe different objects, and confusing them
produces a plugin that looks right in one list and wrong in the other:

| Where it shows | What it names | Where the text and the icon come from |
|---|---|---|
| *Preferences → Script Packages* | The **package** | `package.ini`: `Name`, `Version`, `Author`, `Description`, `Image` |
| Script list and toolbar | The **command** | The plugin class: `Key`, `Name`, `Description`, `Image` |

So a C# source plugin with no `package.ini` is fully correct in the script list and
wrong in the package list: the folder name becomes the package name and the icon
is the default box. Check that before assuming the plugin failed to load.

### Traps

- **One folder, one package, one compile unit.** An IronPython script (`*.py` +
  `package.ini`) and a C# source plugin (`*.csplugin` + `*.cs`) sharing a folder
  produce a single package entry with two competing sets of metadata. Give each
  plugin its own folder. **[source]**
- **A second `.cs` anywhere under the plugin folder breaks the compile.** The
  collector uses `Directory.EnumerateFiles(folder, "*.cs",
  SearchOption.AllDirectories)`, and `bin` and `obj` are the **only** excluded
  first-level folders (`buildFolders`, tested by `IsBuildOutput` on the first path
  segment). A `.cs` under `.git\` — a git worktree or a review candidate view that
  holds a copy of the plugin source — enters the compile set and produces
  duplicate type plus duplicate `[assembly: PluginApiVersion]` errors, and the
  whole plugin is skipped with `Source plugin '...' does not compile and is
  skipped`. Keep the plugin's repository outside `Scripts\`, or keep worktrees and
  candidate views out of it. **[source]**

**[source]** read in `ComicRack.Engine/PackageManager.cs` (`Package.InitValues`,
`Package.FileToName`, `PackageManager.GetPackages`) and
`ComicRack.Plugins/CSharpSourcePluginInitializer.cs` (`buildFolders`,
`IsBuildOutput`, the `result.Errors.Count > 0` branch).

---

## 2. Plugin class

`DotNetPlugin` is abstract. Its complete **public and protected** surface is
this one: **[binary + source]**

| Member | Access | Type | get | set |
|---|---|---|---|---|
| `Key` | `public` | `string` | ✓ | ✓ |
| `Name` | `public` | `string` | ✓ | ✓ |
| `Description` | `public` | `string` | ✓ | ✓ |
| `Image` | `public` | `string` | ✓ | ✓ |
| `Enabled` | `public` | `bool` | ✓ | ✓ |
| `ComicRack` | `protected` | `IPluginEnvironment` | ✓ | ✗ |
| `ScriptPath` | `protected` | `string` | ✓ | ✗ |
| `OnLoad()` | `protected virtual` | `void` | — | — |
| `Log(message, caller)` | `protected` | `void` | — | — |

Default values already applied by the base class:

- `Name` returns `Key` if it is not assigned.
- `Enabled` is `true`.

> Important: **`DotNetPlugin` is not empty**. A dump that only asks for public
  members leaves it
> with five properties and hides the extension points. They are included here
  because they are the
> ones that are actually used.

### Lifecycle

1. ComicRack **creates one instance of each plugin class** when it scans the
   folders, even if the plugin is disabled. That instance is unique and lives
   until ComicRack closes.
2. The constructor must be cheap: assign `Key`, `Name`, `Description`, `Image`
   and nothing else. `ComicRack` and `ScriptPath` are **not available** in the
   constructor.
3. Before running any hook, the engine calls `Load(env, folder)`, which sets
   `ComicRack` and `ScriptPath` and then invokes `OnLoad()`. If `OnLoad` throws
   an exception, **no hook of the class** is registered.
4. If the class implements `IDisposable`, ComicRack calls `Dispose` on close.

```csharp
public class MiPlugin : DotNetPlugin, IBooks
{
    private string carpetaPropia;

    protected override void OnLoad()
    {
        carpetaPropia = ScriptPath;                  // already available here
        Log("cargado desde " + carpetaPropia);        // -> [MiPlugin.OnLoad] cargado desde ...
    }

    public void Execute(ComicBook[] books)
    {
        var app = ComicRack.App;                     // IApplication
        var owner = ComicRack.MainWindow;             // IWin32Window
    }
}
```

`PluginKind` distinguishes the three plugin forms: `Python`, `CSharpSource`,
`CompiledDotNet`.

The API version is marked with an assembly attribute:

```csharp
[assembly: PluginApiVersion(1)]
```

If `PluginApiCheck` rejects the version, the plugin is skipped with
`Skipped source plugin '...'`. **[source]**

---

## 3. Hook interfaces

All in `cYo.Projects.ComicRack.Plugins`. Exact signatures: **[binary]**

| Interface | Signature | When it is invoked |
|---|---|---|
| `IBooks` | `void Execute(ComicBook[] books)` | Action on the selection |
| `ILibrary` | `void Execute(ComicBook[] books)` | Action on the whole library |
| `IEditor` | `void Execute(ComicBook[] books)` | From the info dialog |
| `INewBooks` | `void Execute(ComicBook[] books)` | Newly added comics |
| `IConfig` | `void Execute()` | Settings button in Preferences |
| `IStartup` | `void Execute()` | On startup |
| `IShutdown` | `bool Execute(bool user_is_closing)` | On close; `false` cancels the close |
| `IBookOpened` | `void Execute(ComicBook book)` | When **one** comic is opened |
| `ICreateBookList` | `IEnumerable<ComicBook> Execute(ComicBook[] books, string a, string b)` + `int PCount { get; set; }` | Smart list filter |
| `IComicInfoHtml` | `string Execute(ComicBook[] books)` | HTML of the info panel |
| `IQuickOpenHtml` | `string Execute(ComicBook[] books)` | Quick Open HTML |
| `IComicInfoUI` | `UIControl Execute()` | Info panel control |
| `IQuickOpenUI` | `UIControl Execute()` | Quick Open control |
| `IParseComicPath` | `void Execute(string path, ComicNameInfo proposed)` | Values proposed from the path |
| `ISearch` | `Dictionary<string,string> Execute(string hint, string text, int limit)` | Search provider |
| `IReaderResized` | `void Execute(int width, int height)` | Reader resize |
| `IDrawThumbnailOverlay` | `void Execute(ComicBook book, Graphics graphics, Rectangle bounds, int flags)` | Overlay on the thumbnail |

Practical restrictions:

- `PCount` needs a **setter**. Declaring it with only `get` produces `CS0535`.
- A class **cannot** implement `IBooks` (`void Execute(ComicBook[])`) and
  `IComicInfoHtml` (`string Execute(ComicBook[])`) at the same time: same
  parameter list, different return. Split them into two classes of the same
  `.cs`.
- The toolbar needs `IBooks`. `ILibrary` alone is not enough.

---

## 4. Environment and automation

`IPluginEnvironment` (`cYo.Projects.ComicRack.Plugins`): **[binary]**

| Member | Type |
|---|---|
| `App` | `IApplication` |
| `MainWindow` | `IWin32Window` — use it as the owner of dialogs |
| `Browser` | `IBrowser` |
| `OpenBooks` | `IOpenBooksManager` |
| `ComicDisplay` | `IComicDisplay` |
| `Theme` | `IThemePlugin` |
| `CommandPath` | `string` |
| `Localize(resourceKey, elementKey, text)` | `string` |

It is obtained from the base class, **not** as a hook parameter: `ComicRack` is
a protected property of `DotNetPlugin` and it is `null` until `OnLoad()` runs.

`IApplication` (`...Plugins.Automation`) is the facade that in IronPython
arrives as `ComicRack.App`:

```csharp
ComicBook AddNewBook(bool showDialog);
int AskQuestion(string question, string buttonText, string optionText);
ComicBook GetBook(string file);
IEnumerable<ComicBook> GetLibraryBooks();
IEnumerable<ComicBook> ReadDatabaseBooks(string file);
Bitmap GetComicThumbnail(ComicBook cb, int page);
Bitmap GetComicPage(ComicBook cb, int page);
Bitmap GetComicFormatIcon(ComicBook cb);
Bitmap GetComicPublisherIcon(ComicBook cb);
Bitmap GetComicImprintIcon(ComicBook cb);
Bitmap GetComicAgeRatingIcon(ComicBook cb);
IDictionary<string,string> GetComicFields();
bool SetCustomBookThumbnail(ComicBook cb, Bitmap bitmap);
bool RemoveBook(ComicBook cb);
void ShowComicInfo(IEnumerable<ComicBook> books);
void ScanFolders();
void SynchronizeDevices();
void Restart();
string ReadInternet(string url);
string ProductVersion { get; }
```

`IPluginConfig` only provides `IEnumerable<string> LibraryPaths { get; }`.

> `ComicRack.App.GetLibraryBooks()` is **not needed** when porting: an
  `ILibrary` hook already receives all
> the books in the `books` parameter.

---

## 5. Model: what to touch and how it is saved

### Collection hierarchy **[source]**

```
ComicBookContainer            Add / Insert / Remove / GetBooks / Refresh / Consolidate
  ├─ ComicLibrary             + GetSeriesStats, static GetCustomFields
  │    └─ ComicDatabase       + Attach, CreateNew, LoadXml, SaveXml, Backup, RestoreBackup
  └─ (other containers)
ComicBookCollection : SmartList<ComicBook>    ← NOT a container
```

`ComicBookCollection` **does not derive from** `ComicBookContainer` and has no
`GetBooks()`. It offers `this[int]`, `Filter(...)`, `FindItemByFile`,
`FindItemByFileName`, `FindItemByFileNameSize`, `FindItemById` and
`Remove(string file)`. That is why `ComicDatabase` does not inherit those
lookups either.

`ComicBookFilterType`: `All`, `Library`, `NotInLibrary`, `IsLocal`,
`IsNotLocal`, `IsFileless`, `IsNotFileless`, `IsEditable`, `IsNotEditable`,
`CanExport`, `Selected`, `Sorted`, `AsArray`.

### Custom values **[binary]**

```csharp
string GetCustomValue(string key);
void SetCustomValue(string key, string value);
void DeleteCustomValue(string key);
IEnumerable<cYo.Common.StringPair> GetCustomValues();   // .Key and .Value
```

### Persistence **[source]**

Assigning a property marks the book as modified (`ComicBookIsDirty`). The
library saves itself: `ComicRack.Engine/DatabaseManager.cs` persists it with
`ComicDatabase.SaveXml(...)`.

Writing inside the comic file is **not** automatic:
`ComicRack.Engine/QueueManager.cs` is the one that calls
`ComicBook.WriteInfoToFile(IComicUpdateSettings, bool)`. `IComicUpdateSettings`
controls the scope with `UpdateComicFiles`, `UpdateComicBookFiles` and
`AutoUpdateComicsFiles`.

Porting rule: decide explicitly whether the change should live only in the
database or also in the file.

---

## 6. Frequent errors

| Symptom | Cause | Solution |
|---|---|---|
| `CS0246 ... 'ComicRack'` | Wrong namespace | `cYo.Projects.ComicRack.Plugins` / `.Engine` |
| `the framework reference 'X' does not exist` | Product DLL put in `FrameworkReferences` | That channel is for framework names, without extension |
| `the reference 'X' does not exist` | `References=` points to a file that is not in the folder | Copy the DLL or drop it: the host assemblies already come |
| `CS0535 ... PCount.set` | `PCount` with only `get` | `public int PCount { get; set; }` |
| Plugin does not appear in Preferences > Scripts | Silent failure on instantiation | No custom constructor and no logic in static initializers; complete interfaces |
| Plugin does not appear in toolbar or menu | Only `ILibrary` | Implement `IBooks` as well |
| Compiles locally and fails in ComicRack | The `.csproj` references more than the `.csplugin` | Match the default set + `hostReferences` + what is declared |
| The change does not reach the file | Only the property was marked | `WriteInfoToFile(settings, true)` |

---

## 7. Local compilation loop

Template in [`templates/plugin.csproj`](../templates/plugin.csproj): `net48`,
`LangVersion` 14.0, mirror references of the default set and of the host,
`Private=false` on all of them.

Paired with the `.csplugin`:

```xml
<Reference Include="System.Web" />   <!-- only if the .csplugin declares FrameworkReferences=System.Web -->
```

---

## 8. Verified API traps

Behaviors that no signature reveals and that have been read in the
implementation. The detail, with `file:line`, is in
[`reference/type-sheets.md`](reference/type-sheets.md).

| Member | Behavior |
|---|---|
| `IApplication.GetComicPage`, `GetComicThumbnail` | They can return **`null`**: the empty `catch` of `MainForm` turns any failure into `null`. And they return a **`Clone()`**, owned by the caller. |
| `IApplication.SetCustomBookThumbnail` | Returns **`false`** if `cb.IsLinked`, without warning. |
| `IApplication.AddNewBook` | Returns **`null`** if the user cancels the dialog. |
| `IApplication.RemoveBook` | `Program.Database.Remove(cb)` → `Books.Remove`: removes from the library, **does not delete the file**. |
| `ComicBook.WriteInfoToFile` | Returns **`false`** without an exception if it is not local, if the file does not exist or if it is read-only. |
| `ComicBook.SetCustomValue` | With an empty value it **deletes** the key. |
| `ComicBook.IsValidComicBook` | It does not check that the file exists: it validates that there is a reader for the extension. |
| `ComicPageInfo` | It is a **struct**: `GetPage` returns a copy and mutating it does not persist; it has to be reassigned in `Pages`. |
| `IPluginEnvironment.Localize` | Without a resource file it returns the input text: it does not fail, it simply does not translate. |
