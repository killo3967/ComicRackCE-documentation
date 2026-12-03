[API menu](../README.md) | `cYo.Common`

# `cYo.Common.Runtime`

- Types: 16 of 16 in the namespace

<a id="t-barkeventargs"></a>
### `BarkEventArgs` - class : EventArgs

- `public new BarkEventArgs(BarkType bark, Exception e)`
- `public BarkType Bark` (get/set)
- `public Exception Exception` (get/set)

<a id="t-barkeventhandler"></a>
### `BarkEventHandler` - class : MulticastDelegate

- `public new BarkEventHandler(Object object, IntPtr method)`
- `public virtual IAsyncResult BeginInvoke(Object sender, BarkEventArgs bea, AsyncCallback callback, Object object)`
- `public virtual Void EndInvoke(IAsyncResult result)`
- `public virtual Void Invoke(Object sender, BarkEventArgs bea)`

<a id="t-barktype"></a>
### `BarkType` - enum

**Values** (3):

- DomainException, ThreadException, Lock

<a id="t-commandlinefilesattribute"></a>
### `CommandLineFilesAttribute` - class : Attribute

- `public new CommandLineFilesAttribute()`

<a id="t-commandlineparser"></a>
### `CommandLineParser` - static class

- `public static T Parse(CommandLineParserOptions options)`
- `public static T Parse()`
- `public static IEnumerable<String> Parse(Object switches)`
- `public static IEnumerable<String> Parse(Object switches, IEnumerable<String> args, optional CommandLineParserOptions options)`
- `public static IEnumerable<String> Parse(Object switches, CommandLineParserOptions options)`

<a id="t-commandlineparseroptions"></a>
### `CommandLineParserOptions` - enum

**Values** (4):

- None, UseIni, Default, FailOnError

<a id="t-commandlineswitchattribute"></a>
### `CommandLineSwitchAttribute` - class : Attribute

- `public new CommandLineSwitchAttribute(String name, String shortName)`
- `public new CommandLineSwitchAttribute(String name)`
- `public new CommandLineSwitchAttribute()`
- `public String Name` (get/set)
- `public String ShortName` (get/set)

<a id="t-crashwatchdog"></a>
### `CrashWatchDog` - class : DisposableObject

- `public new CrashWatchDog()`
- `public DateTime LastTimeRunning` (get/set)
- `public TimeSpan LockTestTime` (get/set)
- `protected virtual Void Dispose(Boolean disposing)`
- `protected virtual Void OnBark(BarkType bark, Exception e)`
- `protected virtual Void OnDomainException(Exception e)`
- `protected virtual Void OnLockDetected()`
- `protected virtual Void OnThreadException(Exception e)`
- `public Void Register()`

<a id="t-diagnostic"></a>
### `Diagnostic` - static class

- `public static Void StartWatchDog(BarkEventHandler bark, optional Int32 lockTestTimeSeconds)`
- `public static Void WaitAndConsume(Int32 ms)`
- `public static Void WriteProgramInfo(TextWriter sw)`

<a id="t-gitversion"></a>
### `GitVersion` - static class

- `public static String CurrentCommit` (get)
- `public static Boolean IsDirty` (get)
- `public static String GetCurrentVersionInfo()`
- `public static Stream GetStream(String resourceName, Assembly assembly)`
- `public static String GetString(String resourceName, Assembly containingAssembly)`

<a id="t-inifile"></a>
### `IniFile` - class : DisposableObject

- `public new IniFile(optional String file, optional String section, optional Object data)`
- `public static String ApplicationDataFolder` (get)
- `public static String CommonApplicationDataFolder` (get)
- `public static IniFile Default` (get)
- `public static String DefaultIniFile` (get)
- `public static String StartupFolder` (get)
- `public Dictionary<String, String> Values` (get)
- `public static String MultiInitFileSeparator` (field)
- `public static Void AddDefaultLocation(String path)`
- `protected virtual Void Dispose(Boolean disposing)`
- `public static IEnumerable<String> GetDefaultLocations(String file)`
- `public static IEnumerable<String> GetUserLocations(String file)`
- `public static Object GetValue(Dictionary<String, String> values, String name, TypeConverter converter, Object def)`
- `public static T GetValue(String file, String name, T defaultValue, optional String section)`
- `public static T GetValue(Dictionary<String, String> values, String name, T def)`
- `public T GetValue(String name, optional T def)`
- `public static Object GetValue(Dictionary<String, String> values, String name, Type type, Object def)`
- `public static Dictionary<String, String> GetValues(TextReader tr, optional String section)`
- `public Void InitializeFile(String file, optional String section)`
- `protected virtual Void OnValuesChanged()`
- `public static Dictionary<String, String> ReadCommandLine()`
- `public static Dictionary<String, String> ReadFile(String file, optional String section)`
- `public static IEnumerable<String> ReadSections(TextReader tr)`
- `public static IEnumerable<String> ReadSections(String file)`
- `public T Register()`
- `public Void Register(Object data, optional IniFileRegisterOptions options)`
- `public T Register(IniFileRegisterOptions options)`
- `public static Void UpdateProperties(Object data, Dictionary<String, String> values, optional Boolean throwException)`
- `public static Void UpdateProperties(Object data, String file)`
- `public static Void UpdateProperties(Object data, Boolean withCommandLine)`

<a id="t-inifileattribute"></a>
### `IniFileAttribute` - class : Attribute

- `public new IniFileAttribute(Boolean enabled)`
- `public Boolean Enabled` (get/set)
- `public String Name` (get/set)

<a id="t-inifileregisteroptions"></a>
### `IniFileRegisterOptions` - enum

**Values** (4):

- None, WatchIniFile, ReadCommandLine, Default

<a id="t-machine"></a>
### `Machine` - static class

- `public static Boolean Is64Bit` (get)
- `public static Int64 Ticks` (get)
- `public static Void Sleep(Int32 ms)`

<a id="t-singleinstance"></a>
### `SingleInstance` - class (implements ISingleInstance)

- `public new SingleInstance(String name, Action<String[]> startNew, Action<String[]> startLast)`
- `public virtual Void InvokeLast(String[] args)`
- `public Void InvokeNew(String[] args)`
- `public Void Run(String[] args)`

<a id="t-versionneutralbinder"></a>
### `VersionNeutralBinder` - class : SerializationBinder

- `public new VersionNeutralBinder()`
- `public virtual Type BindToType(String assemblyName, String typeName)`

---

[Back to the menu](../README.md)
