[API menu](../README.md) | `ComicRack.Engine`

# `cYo.Projects.ComicRack.Engine.IO.Provider.Readers.Archive`

- Types: 7 of 7 in the namespace

<a id="t-archivecomicprovider"></a>
### `ArchiveComicProvider` - abstract class : ComicProvider (implements IImageProvider, IInfoStorage)

- `protected new ArchiveComicProvider()`
- `public ImageProviderCapabilities Capabilities` (get)
- `public virtual String CreateHash()`
- `public ProviderImageInfo GetFile(Int32 index)`
- `protected IEnumerable<ProviderImageInfo> GetFileList()`
- `protected virtual Boolean OnFastFormatCheck(String source)`
- `protected virtual T OnLoadInfo()`
- `protected virtual Void OnParse()`
- `protected virtual Byte[] OnRetrieveSourceByteImage(Int32 index)`
- `protected virtual Boolean OnStoreInfo(ComicInfo comicInfo)`
- `protected Void SetArchive(IComicAccessor imageArchive)`

<a id="t-filebasedaccessor"></a>
### `FileBasedAccessor` - abstract class (implements IComicAccessor)

- `public new FileBasedAccessor(Int32 format)`
- `public Int32 Format` (get)
- `protected Boolean HasSignature` (get)
- `public abstract IEnumerable<ProviderImageInfo> GetEntryList(String source)`
- `public virtual Boolean IsFormat(String source)`
- `public abstract Byte[] ReadByteImage(String source, ProviderImageInfo info)`
- `public abstract T ReadInfo(String source)`
- `public virtual Boolean WriteInfo(String source, ComicInfo info)`

<a id="t-sevenzipengine"></a>
### `SevenZipEngine` - class : FileBasedAccessor (implements IComicAccessor)

- `public new SevenZipEngine(Int32 format, Boolean libraryMode)`
- `public static String ConsoleExe32` readonly (field)
- `public static String ConsoleExe64` readonly (field)
- `public static String PackDll32` readonly (field)
- `public static String PackDll64` readonly (field)
- `public static String PackExe` readonly (field)
- `public virtual IEnumerable<ProviderImageInfo> GetEntryList(String source)`
- `public virtual Boolean IsFormat(String source)`
- `public virtual Byte[] ReadByteImage(String source, ProviderImageInfo info)`
- `public virtual T ReadInfo(String source)`
- `public static Boolean UpdateComicInfo(String file, Int32 format, ComicInfo comicInfo)`
- `public static Boolean UpdateComicInfos(String file, Int32 format, ComicInfo comicInfo)`
- `public virtual Boolean WriteInfo(String source, ComicInfo comicInfo)`

<a id="t-sharpcompressengine"></a>
### `SharpCompressEngine` - class : FileBasedAccessor (implements IComicAccessor)

- `public new SharpCompressEngine(Int32 format)`
- `public virtual IEnumerable<ProviderImageInfo> GetEntryList(String source)`
- `public virtual Boolean IsFormat(String source)`
- `public virtual Byte[] ReadByteImage(String source, ProviderImageInfo info)`
- `public virtual T ReadInfo(String source)`

<a id="t-tarsharpzipengine"></a>
### `TarSharpZipEngine` - class : FileBasedAccessor (implements IComicAccessor)

- `public new TarSharpZipEngine()`
- `public virtual IEnumerable<ProviderImageInfo> GetEntryList(String source)`
- `public virtual Boolean IsFormat(String source)`
- `public virtual Byte[] ReadByteImage(String source, ProviderImageInfo info)`
- `public virtual T ReadInfo(String source)`

<a id="t-writeerrorexception"></a>
### `WriteErrorException` - class : Exception

- `public new WriteErrorException()`
- `public new WriteErrorException(String message)`
- `public new WriteErrorException(String message, Exception innerException)`

<a id="t-zipsharpzipengine"></a>
### `ZipSharpZipEngine` - class : FileBasedAccessor (implements IComicAccessor)

- `public new ZipSharpZipEngine()`
- `public static Int32 BufferSize` (field)
- `public virtual IEnumerable<ProviderImageInfo> GetEntryList(String source)`
- `public virtual Byte[] ReadByteImage(String source, ProviderImageInfo info)`
- `public virtual T ReadInfo(String source)`

---

[Back to the menu](../README.md)
