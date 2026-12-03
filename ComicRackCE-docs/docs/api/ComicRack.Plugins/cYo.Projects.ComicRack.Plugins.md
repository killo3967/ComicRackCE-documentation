[API menu](../README.md) | `ComicRack.Plugins`

# `cYo.Projects.ComicRack.Plugins`

- Types: 35 of 35 in the namespace

<a id="t-comicbookexpressionmatcher"></a>
### `ComicBookExpressionMatcher` - class : ComicBookValueMatcher<Boolean> (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookExpressionMatcher()`
- `public Int32 ArgumentCount` (get)
- `public Boolean IsOptimizedCacheUpdateDisabled` (get)
- `public String[] OperatorsList` (get)
- `public String[] OperatorsListNeutral` (get)
- `public virtual IEnumerable<String> GetDependentProperties()`
- `protected virtual Boolean GetValue(ComicBook comicBook)`
- `protected virtual Boolean MatchBook(ComicBook book, Boolean value)`
- `protected virtual Void OnInitializeMatch()`
- `protected virtual Void OnMatchValueChanged()`
- `public virtual Boolean UsesProperty(String propertyHint)`

<a id="t-comicbookpluginmatcher"></a>
### `ComicBookPluginMatcher` - class : ComicBookValueMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookPluginMatcher()`
- `public Int32 ArgumentCount` (get)
- `public static IEnumerable<Command> Commands` (get)
- `public Int32 MatchOperator` (get/set)
- `public String[] OperatorsList` (get)
- `public String[] OperatorsListNeutral` (get)
- `public static PluginEngine PluginEngine` (get/set)
- `public String PluginKey` (get/set)
- `public virtual Object Clone()`
- `protected virtual Boolean IsCompatibleWith(ComicBookValueMatcher matcher)`
- `public virtual IEnumerable<ComicBook> Match(IEnumerable<ComicBook> items)`
- `protected virtual Void OnMatchOperatorChanged()`
- `public virtual Boolean Set(ComicBookValueMatcher matcher)`

<a id="t-command"></a>
### `Command` - abstract class

- `protected new Command()`
- `public Image CommandImage` (get/set)
- `public Command Configure` (get/set)
- `public String Description` (get/set)
- `public Boolean Enabled` (get/set)
- `public static Boolean EnableLog` (get/set)
- `public IPluginEnvironment Environment` (get/set)
- `public String Hook` (get/set)
- `public String Image` (get/set)
- `protected Boolean IsValid` (get)
- `public String Key` (get/set)
- `public PluginKind Kind` (get)
- `public String Name` (get/set)
- `protected static Stream Output` (get)
- `public Int32 PCount` (get/set)
- `public Keys ShortCutKeys` (get/set)
- `protected static String GetFile(String basePath, String file)`
- `public String GetLocalizedDescription()`
- `public String GetLocalizedName()`
- `public Boolean Initialize(IPluginEnvironment env, String path)`
- `public Object Invoke(Object[] data, optional Boolean catchErrors)`
- `public Boolean IsHook(String[] hooks)`
- `public virtual String LoadConfig()`
- `protected virtual Void Log(String text, Object[] o)`
- `public static Void LogDefault(String text, Object[] o)`
- `protected virtual Void MakeDefaults()`
- `protected virtual Void OnInitialize(IPluginEnvironment env, String path)`
- `protected abstract Object OnInvoke(Object[] data)`
- `public virtual Void OnPreCompile(Boolean handleException)`
- `public Void PreCompile(optional Boolean handleException)`
- `public virtual Boolean SaveConfig(String config)`
- `public static Void SetLogOutput(Stream ts)`

<a id="t-commandcollection"></a>
### `CommandCollection` - class : SmartList<Command> (implements IMoveable)

- `public new CommandCollection()`
- `public Command Item` (get)

<a id="t-dotnetplugin"></a>
### `DotNetPlugin` - abstract class

- `protected new DotNetPlugin()`
- `protected IPluginEnvironment ComicRack` (get)
- `public String Description` (get/set)
- `public Boolean Enabled` (get/set)
- `public String Image` (get/set)
- `public String Key` (get/set)
- `public String Name` (get/set)
- `protected String ScriptPath` (get)
- `protected Void Log(String message, optional String caller)`
- `protected virtual Void OnLoad()`

<a id="t-ibookopened"></a>
### `IBookOpened` - interface (implements IDotNetCommand)

- `public abstract Void Execute(ComicBook book)`

<a id="t-ibooks"></a>
### `IBooks` - interface (implements IDotNetCommand)

- `public abstract Void Execute(ComicBook[] books)`

<a id="t-icomicinfohtml"></a>
### `IComicInfoHtml` - interface (implements IDotNetCommand)

- `public abstract String Execute(ComicBook[] books)`

<a id="t-icomicinfoui"></a>
### `IComicInfoUI` - interface (implements IDotNetCommand)

- `public abstract UIControl Execute()`

<a id="t-iconfig"></a>
### `IConfig` - interface (implements IDotNetCommand)

- `public abstract Void Execute()`

<a id="t-icreatebooklist"></a>
### `ICreateBookList` - interface (implements IDotNetCommand)

- `public Int32 PCount` (get/set)
- `public abstract IEnumerable<ComicBook> Execute(ComicBook[] books, String a, String b)`

<a id="t-idotnetcommand"></a>
### `IDotNetCommand` - interface

_No declared members._

<a id="t-idrawthumbnailoverlay"></a>
### `IDrawThumbnailOverlay` - interface (implements IDotNetCommand)

- `public abstract Void Execute(ComicBook book, Graphics graphics, Rectangle bounds, Int32 flags)`

<a id="t-ieditor"></a>
### `IEditor` - interface (implements IDotNetCommand)

- `public abstract Void Execute(ComicBook[] books)`

<a id="t-ilibrary"></a>
### `ILibrary` - interface (implements IDotNetCommand)

- `public abstract Void Execute(ComicBook[] books)`

<a id="t-inewbooks"></a>
### `INewBooks` - interface (implements IDotNetCommand)

- `public abstract Void Execute(ComicBook[] books)`

<a id="t-iparsecomicpath"></a>
### `IParseComicPath` - interface (implements IDotNetCommand)

- `public abstract Void Execute(String path, ComicNameInfo proposed)`

<a id="t-ipluginconfig"></a>
### `IPluginConfig` - interface

- `public IEnumerable<String> LibraryPaths` (get)

<a id="t-ipluginenvironment"></a>
### `IPluginEnvironment` - interface (implements IPluginConfig)

- `public IApplication App` (get)
- `public IBrowser Browser` (get)
- `public IComicDisplay ComicDisplay` (get)
- `public String CommandPath` (get/set)
- `public IWin32Window MainWindow` (get)
- `public IOpenBooksManager OpenBooks` (get)
- `public IThemePlugin Theme` (get/set)
- `public abstract String Localize(String resourceKey, String elementKey, String text)`

<a id="t-iquickopenhtml"></a>
### `IQuickOpenHtml` - interface (implements IDotNetCommand)

- `public abstract String Execute(ComicBook[] books)`

<a id="t-iquickopenui"></a>
### `IQuickOpenUI` - interface (implements IDotNetCommand)

- `public abstract UIControl Execute()`

<a id="t-ireaderresized"></a>
### `IReaderResized` - interface (implements IDotNetCommand)

- `public abstract Void Execute(Int32 width, Int32 height)`

<a id="t-isearch"></a>
### `ISearch` - interface (implements IDotNetCommand)

- `public abstract Dictionary<String, String> Execute(String hint, String text, Int32 limit)`

<a id="t-ishutdown"></a>
### `IShutdown` - interface (implements IDotNetCommand)

- `public abstract Boolean Execute(Boolean user_is_closing)`

<a id="t-istartup"></a>
### `IStartup` - interface (implements IDotNetCommand)

- `public abstract Void Execute()`

<a id="t-pluginapi"></a>
### `PluginApi` - static class

- `public static Int32 MinimumVersion` (field)
- `public static Int32 Version` (field)

<a id="t-pluginapiversionattribute"></a>
### `PluginApiVersionAttribute` - class : Attribute

- `public new PluginApiVersionAttribute(Int32 version)`
- `public Int32 Version` (get)

<a id="t-pluginengine"></a>
### `PluginEngine` - class : DisposableObject

- `public new PluginEngine(optional String sourcePluginCachePath, optional Boolean optimized)`
- `public String CommandStates` (get/set)
- `public static String ScriptDescBookOpened` (field)
- `public static String ScriptDescEditBooks` (field)
- `public static String ScriptDescInfo` (field)
- `public static String ScriptDescNewBooks` (field)
- `public static String ScriptDescParsePath` (field)
- `public static String ScriptDescQuickOpen` (field)
- `public static String ScriptDescReaderResized` (field)
- `public static String ScriptDescSearch` (field)
- `public static String ScriptDescShutdown` (field)
- `public static String ScriptDescStartup` (field)
- `public static String ScriptDescThumbOverlay` (field)
- `public static String ScriptTypeBookOpened` (field)
- `public static String ScriptTypeBooks` (field)
- `public static String ScriptTypeComicInfoHtml` (field)
- `public static String ScriptTypeComicInfoUI` (field)
- `public static String ScriptTypeConfig` (field)
- `public static String ScriptTypeCreateBookList` (field)
- `public static String ScriptTypeDrawThumbnailOverlay` (field)
- `public static String ScriptTypeEditor` (field)
- `public static String ScriptTypeLibrary` (field)
- `public static String ScriptTypeNewBooks` (field)
- `public static String ScriptTypeParseComicPath` (field)
- `public static String ScriptTypeQuickOpenHtml` (field)
- `public static String ScriptTypeQuickOpenUI` (field)
- `public static String ScriptTypeReaderResized` (field)
- `public static String ScriptTypeSearch` (field)
- `public static String ScriptTypeShutdown` (field)
- `public static String ScriptTypeStartup` (field)
- `public static Dictionary<String, String> ValidHooks` readonly (field)
- `public Void CompleteInitialization()`
- `protected virtual Void Dispose(Boolean disposing)`
- `public IEnumerable<Command> GetAllCommands()`
- `public IEnumerable<Command> GetCommands(String hook)`
- `public static String GetHookDescription(String hook)`
- `public Void Initialize(IPluginEnvironment env, String path)`
- `public Void Invoke(String hook, Object[] data)`
- `public Void SetEnabled(String key, Boolean enabled)`

<a id="t-pluginenvironment"></a>
### `PluginEnvironment` - class (implements IPluginEnvironment, IPluginConfig)

- `public new PluginEnvironment(IWin32Window mainWindow, IApplication app, IBrowser browser, IComicDisplay comicDisplay, IPluginConfig config, IOpenBooksManager openBooksManager, optional IThemePlugin themePlugin)`
- `public IApplication App` (get)
- `public IBrowser Browser` (get)
- `public IComicDisplay ComicDisplay` (get)
- `public String CommandPath` (get/set)
- `public IEnumerable<String> LibraryPaths` (get)
- `public IWin32Window MainWindow` (get)
- `public IOpenBooksManager OpenBooks` (get/set)
- `public IThemePlugin Theme` (get/set)
- `public virtual Object Clone()`
- `public virtual String Localize(String resourceKey, String nameKey, String text)`
- `public IEnumerable<ComicBook> ReadDatabaseBooks(String file)`

<a id="t-plugininitializer"></a>
### `PluginInitializer` - abstract class

- `protected new PluginInitializer()`
- `public virtual IEnumerable<Command> GetCommands(String file, IPluginEnvironment env)`
- `public abstract IEnumerable<Command> GetCommands(String file)`

<a id="t-pluginkind"></a>
### `PluginKind` - enum

**Values** (3):

- Python, CSharpSource, CompiledDotNet

<a id="t-pythoncommand"></a>
### `PythonCommand` - class : Command

- `public new PythonCommand()`
- `protected Boolean IsValid` (get)
- `public PluginKind Kind` (get)
- `public String LibPath` (get)
- `public String Method` (get/set)
- `public static Boolean Optimized` (get/set)
- `public String ScriptFile` (get/set)
- `public static T CompileExpression(String source, String[] parameters)`
- `public virtual String LoadConfig()`
- `protected virtual Void Log(String text, Object[] o)`
- `protected virtual Void MakeDefaults()`
- `protected virtual Void OnInitialize(IPluginEnvironment env, String path)`
- `protected virtual Object OnInvoke(Object[] data)`
- `public virtual Void OnPreCompile(Boolean handleException)`
- `public virtual Boolean SaveConfig(String config)`

<a id="t-pythonplugininitializer"></a>
### `PythonPluginInitializer` - class : PluginInitializer

- `public new PythonPluginInitializer()`
- `public virtual IEnumerable<Command> GetCommands(String file)`

<a id="t-uicontrol"></a>
### `UIControl` - abstract class : Control

- `protected new UIControl()`
- `public abstract Void ShowInfo(ComicBook[] books)`

<a id="t-xmlplugininitializer"></a>
### `XmlPluginInitializer` - class : PluginInitializer

- `public new XmlPluginInitializer()`
- `public virtual IEnumerable<Command> GetCommands(String file)`

---

[Back to the menu](../README.md)
