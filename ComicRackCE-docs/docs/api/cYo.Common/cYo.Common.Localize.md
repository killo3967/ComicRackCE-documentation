[API menu](../README.md) | `cYo.Common`

# `cYo.Common.Localize`

- Types: 5 of 5 in the namespace

<a id="t-tr"></a>
### `TR` - class

- `public new TR()`
- `public new TR(String name, CultureInfo culture)`
- `public CultureInfo Culture` (get/set)
- `public String CultureName` (get/set)
- `public static TR Default` (get)
- `public static CultureInfo DefaultCulture` (get/set)
- `public String File` (get/set)
- `public String FileName` (get)
- `public static TRInfo Info` (get)
- `public Boolean IsEmpty` (get)
- `public String Item` (get)
- `public String Item` (get)
- `public static TRDictionary LanguageResources` (get)
- `public static TR Messages` (get)
- `public String Name` (get/set)
- `public static IVirtualFolder ResourceFolder` (get/set)
- `public TREntryList Texts` (get)
- `public static IEnumerable<TRInfo> GetLanguageInfos()`
- `public String[] GetStrings(String key, String array, Char sep)`
- `public static TR Load(String name)`
- `public Void Save(IVirtualFolder folder, String path)`
- `public static String Translate(Enum e)`

<a id="t-trdictionary"></a>
### `TRDictionary` - class : Dictionary<String, TR>

- `public new TRDictionary()`
- `public new TRDictionary(IVirtualFolder folder, String path)`
- `public new TRDictionary(String path)`
- `public CultureInfo DefaultCulture` (get/set)
- `public TRInfo Info` (get)
- `public IVirtualFolder ResourceFolder` (get/set)
- `public static String LanguageInfoFile` (field)
- `public Single CompletionPercent(TRDictionary newPack)`
- `public HashSet<TREntry> CreateSet()`
- `public TRInfo GetLanguageInfo(CultureInfo culture)`
- `public IEnumerable<TRInfo> GetLanguageInfos()`
- `public TR Load(String name, CultureInfo culture)`
- `public TR Load(String name)`
- `public static TR LoadFile(IVirtualFolder folder, String name, CultureInfo culture)`
- `public TR LoadFile(String name, CultureInfo culture)`
- `public Void Save(String path)`
- `public Void Save()`
- `public Void SaveAllText(String path)`
- `public Void Update(TRDictionary newPack)`

<a id="t-trentry"></a>
### `TREntry` - class

- `public new TREntry()`
- `public new TREntry(String key, String text, String comment)`
- `public String Comment` (get/set)
- `public String Key` (get/set)
- `public TR Resource` (get)
- `public String ResourceName` (get)
- `public String Text` (get/set)
- `public virtual Int32 CompareTo(TREntry other)`

<a id="t-trentrylist"></a>
### `TREntryList` - class : SmartList<TREntry> (implements IMoveable)

- `public new TREntryList(TR owner)`
- `public TREntry Item` (get)
- `public IEnumerable<String> Keys` (get)
- `public String GetText(String key, optional String value)`
- `public Void Merge(IEnumerable<TREntry> list)`
- `protected virtual Void OnInsertCompleted(Int32 index, TREntry item)`
- `protected virtual Void OnRemoveCompleted(Int32 index, TREntry item)`
- `public Void Update(TREntryList list)`

<a id="t-trinfo"></a>
### `TRInfo` - class

- `public new TRInfo()`
- `public new TRInfo(String language)`
- `public String ApplicationName` (get/set)
- `public String ApplicationVersion` (get/set)
- `public String Author` (get/set)
- `public Single CompletionPercent` (get/set)
- `public String CultureName` (get/set)
- `public String DisplayLanguage` (get)
- `public String Notes` (get/set)
- `public Boolean RightToLeft` (get/set)
- `public virtual String ToString()`

---

[Back to the menu](../README.md)
