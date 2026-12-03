[API menu](../README.md) | `cYo.Common`

# `cYo.Common.Compression`

- Types: 1 of 1 in the namespace

<a id="t-zipfilefolder"></a>
### `ZipFileFolder` - class : DisposableObject (implements IVirtualFolder)

- `public new ZipFileFolder(Stream zipStream)`
- `public new ZipFileFolder(String zipFile)`
- `public virtual Stream Create(String path)`
- `public static Dictionary<String, ZipFileFolder> CreateDictionaryFromFiles(IEnumerable<String> folders, String searchPattern, optional String trigger)`
- `public virtual Boolean CreateFolder(String path)`
- `public static ZipFileFolder CreateFromFile(String file)`
- `public static IEnumerable<ZipFileFolder> CreateFromFiles(IEnumerable<String> folders, String searchPattern)`
- `protected virtual Void Dispose(Boolean disposing)`
- `public virtual Boolean FileExists(String path)`
- `public virtual IEnumerable<String> GetFiles(String path)`
- `public virtual Stream OpenRead(String path)`

---

[Back to the menu](../README.md)
