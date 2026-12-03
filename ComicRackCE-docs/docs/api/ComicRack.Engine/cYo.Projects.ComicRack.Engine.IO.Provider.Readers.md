[API menu](../README.md) | `ComicRack.Engine`

# `cYo.Projects.ComicRack.Engine.IO.Provider.Readers`

- Types: 10 of 10 in the namespace

<a id="t-cb7comicprovider"></a>
### `Cb7ComicProvider` - class : ArchiveComicProvider (implements IImageProvider, IInfoStorage)

- `public new Cb7ComicProvider()`

<a id="t-cbrcomicprovider"></a>
### `CbrComicProvider` - class : ArchiveComicProvider (implements IImageProvider, IInfoStorage)

- `public new CbrComicProvider()`

<a id="t-cbzcomicprovider"></a>
### `CbzComicProvider` - class : ArchiveComicProvider (implements IImageProvider, IInfoStorage)

- `public new CbzComicProvider()`

<a id="t-combinedcomics"></a>
### `CombinedComics` - static class

- `public static ComicInfo GetComicInfo(IEnumerable<ComicBook> books)`
- `public static IImageProvider OpenProvider(IEnumerable<ComicBook> books, IPagePool pool)`

<a id="t-comicprovider"></a>
### `ComicProvider` - abstract class : ImageProvider (implements IImageProvider, IInfoStorage)

- `protected new ComicProvider()`
- `protected Boolean DisableNtfs` (get/set)
- `protected Boolean DisableSidecar` (get/set)
- `public Boolean UpdateEnabled` (get)
- `protected virtual Boolean IsSupportedImage(ProviderImageInfo file)`
- `public T Load(InfoLoadingMethod method, Func<Stream, T> deserializeDelegate)`
- `public virtual ComicBook LoadBook(InfoLoadingMethod method)`
- `public virtual ComicInfo LoadInfo(InfoLoadingMethod method)`
- `public virtual Void OnError(String errorMessage)`
- `protected virtual T OnLoadInfo()`
- `protected virtual Boolean OnStoreInfo(ComicInfo comicInfo)`
- `public virtual Boolean StoreInfo(ComicInfo comicInfo)`

<a id="t-djvucomicprovider"></a>
### `DjvuComicProvider` - class : ComicProvider (implements IImageProvider, IInfoStorage, IValidateProvider)

- `public new DjvuComicProvider()`
- `public ImageProviderCapabilities Capabilities` (get)
- `public Boolean IsValid` (get)
- `public virtual String CreateHash()`
- `protected virtual Boolean OnFastFormatCheck(String source)`
- `protected virtual Void OnParse()`
- `protected virtual Byte[] OnRetrieveSourceByteImage(Int32 index)`

<a id="t-icomicaccessor"></a>
### `IComicAccessor` - interface

- `public abstract IEnumerable<ProviderImageInfo> GetEntryList(String source)`
- `public abstract Boolean IsFormat(String source)`
- `public abstract Byte[] ReadByteImage(String source, ProviderImageInfo info)`
- `public abstract T ReadInfo(String source)`
- `public abstract Boolean WriteInfo(String source, ComicInfo info)`

<a id="t-pdfcomicprovider"></a>
### `PdfComicProvider` - class : ComicProvider (implements IImageProvider, IInfoStorage)

- `public new PdfComicProvider()`
- `public ImageProviderCapabilities Capabilities` (get)
- `public virtual String CreateHash()`
- `protected virtual Boolean OnFastFormatCheck(String source)`
- `protected virtual Void OnParse()`
- `protected virtual Byte[] OnRetrieveSourceByteImage(Int32 index)`

<a id="t-rar5comicprovider"></a>
### `Rar5ComicProvider` - class : ArchiveComicProvider (implements IImageProvider, IInfoStorage)

- `public new Rar5ComicProvider()`

<a id="t-webcomicprovider"></a>
### `WebComicProvider` - class : ComicProvider (implements IImageProvider, IInfoStorage, IDynamicImages)

- `public new WebComicProvider()`
- `public ImageProviderCapabilities Capabilities` (get)
- `public Boolean IsSlow` (get)
- `public Boolean RefreshMode` (get/set)
- `public static Bitmap BitmapFromBytes(String url, Boolean refresh)`
- `public virtual String CreateHash()`
- `protected virtual Boolean IsSupportedImage(ProviderImageInfo file)`
- `protected virtual Boolean OnFastFormatCheck(String source)`
- `protected virtual T OnLoadInfo()`
- `protected virtual Void OnParse()`
- `protected virtual Byte[] OnRetrieveSourceByteImage(Int32 index)`
- `protected virtual Boolean OnStoreInfo(ComicInfo comicInfo)`
- `public static Byte[] RetrieveSourceByteImage(String uri, Boolean refreshMode)`

---

[Back to the menu](../README.md)
