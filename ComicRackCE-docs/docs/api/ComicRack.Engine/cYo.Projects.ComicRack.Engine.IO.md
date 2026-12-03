[API menu](../README.md) | `ComicRack.Engine`

# `cYo.Projects.ComicRack.Engine.IO`

- Types: 29 of 29 in the namespace

<a id="t-comicbookimageprovider"></a>
### `ComicBookImageProvider` - class : DisposableObject (implements IImageProvider)

- `public new ComicBookImageProvider(ComicBook comic, IImageProvider provider, Int32 lastPageIndex)`
- `public Int32 Count` (get)
- `public Boolean IsSlow` (get)
- `public String Source` (get)
- `protected virtual Void Dispose(Boolean disposing)`
- `public virtual Byte[] GetByteImage(Int32 index)`
- `public virtual ExportImageContainer GetByteImageForExport(Int32 index)`
- `public virtual Bitmap GetImage(Int32 index)`
- `public virtual ProviderImageInfo GetImageInfo(Int32 index)`
- `public virtual ThumbnailImage GetThumbnail(Int32 index)`

<a id="t-comicexporter"></a>
### `ComicExporter` - class

- `public new ComicExporter(IEnumerable<ComicBook> books, ExportSetting setting, Int32 sequence)`
- `public ComicBook ComicBook` (get)
- `public List<ComicBook> ComicBooks` (get)
- `public ComicInfo ComicInfo` (get)
- `public ComicExporter.FileIsInDatabaseChecker FileIsInDatabase` (get/set)
- `public String LastError` (get)
- `public Int32 Sequence` (get)
- `public ExportSetting Setting` (get)
- `public String Export(IPagePool pagePool)`
- `protected virtual Void OnProgress(StorageProgressEventArgs e)`

<a id="t-fileisindatabasechecker"></a>
### `ComicExporter.FileIsInDatabaseChecker` - class : MulticastDelegate

- `public new ComicExporter.FileIsInDatabaseChecker(Object object, IntPtr method)`
- `public virtual IAsyncResult BeginInvoke(String targetPath, String sourcePath, AsyncCallback callback, Object object)`
- `public virtual Boolean EndInvoke(IAsyncResult result)`
- `public virtual Boolean Invoke(String targetPath, String sourcePath)`

<a id="t-doublepagehandling"></a>
### `DoublePageHandling` - enum

**Values** (4):

- Keep, Split, Rotate, AdaptWidth

<a id="t-exportcompression"></a>
### `ExportCompression` - enum

**Values** (3):

- None, Medium, Strong

<a id="t-exportimageprocessingsource"></a>
### `ExportImageProcessingSource` - enum

**Values** (2):

- Custom, FromComic

<a id="t-exportnaming"></a>
### `ExportNaming` - enum

**Values** (3):

- Filename, Caption, Custom

<a id="t-exportsetting"></a>
### `ExportSetting` - class : StorageSetting

- `public new ExportSetting()`
- `public Boolean AddToLibrary` (get/set)
- `public Boolean Combine` (get/set)
- `public static ExportSetting ConvertToCB7` (get)
- `public static ExportSetting ConvertToCBZ` (get)
- `public String CustomName` (get/set)
- `public Int32 CustomNamingStart` (get/set)
- `public static String DefaultName` (get)
- `public Boolean DeleteOriginal` (get/set)
- `public String ForcedName` (get/set)
- `public ExportImageProcessingSource ImageProcessingSource` (get/set)
- `public String Name` (get/set)
- `public ExportNaming Naming` (get/set)
- `public Boolean Overwrite` (get/set)
- `public String TagsToAppend` (get/set)
- `public ExportTarget Target` (get/set)
- `public String TargetFolder` (get/set)
- `public FileFormat GetFileFormat(ComicBook cb)`
- `public String GetTargetFileName(ComicBook cb, Int32 index)`
- `public String GetTargetFilePath(ComicBook cb)`
- `public String GetTargetPath(ComicBook cb, Int32 index)`

<a id="t-exportsettingcollection"></a>
### `ExportSettingCollection` - class : List<ExportSetting>

- `public new ExportSettingCollection()`

<a id="t-exporttarget"></a>
### `ExportTarget` - enum

**Values** (4):

- NewFolder, SameAsSource, ReplaceSource, Ask

<a id="t-iimagekeyprovider"></a>
### `IImageKeyProvider` - interface

- `public abstract ImageKey GetImageKey(Int32 page)`

<a id="t-imagekey"></a>
### `ImageKey` - abstract class

- `protected new ImageKey(Object source, String location, Int64 size, DateTime modified, Int32 index, ImageRotation rotation)`
- `protected new ImageKey(ImageKey key)`
- `protected new ImageKey()`
- `public Int32 Index` (get/set)
- `public String Location` (get/set)
- `public DateTime Modified` (get/set)
- `public ImageRotation Rotation` (get/set)
- `public Int64 Size` (get/set)
- `public Object Source` (get/set)
- `protected virtual Int32 CreateHashCode()`
- `public virtual Boolean Equals(Object obj)`
- `public virtual Int32 GetHashCode()`
- `public static DateTime GetSafeModifiedTime(String file)`
- `public static Int64 GetSafeSize(String file)`
- `public Boolean IsSameFile(String location, Int64 size, DateTime modified)`
- `public virtual String ToString()`
- `public Void UpdateFileInfo()`

<a id="t-memoryoptimizedimage"></a>
### `MemoryOptimizedImage` - abstract class : DisposableObject

- `protected new MemoryOptimizedImage(Byte[] data, Size size)`
- `protected new MemoryOptimizedImage(Byte[] data)`
- `protected new MemoryOptimizedImage(Bitmap bitmap)`
- `public Bitmap Bitmap` (get/set)
- `public Byte[] Data` (get)
- `public Int32 Height` (get)
- `public Boolean IsImage` (get)
- `public Boolean IsValid` (get)
- `public Boolean Optimized` (get/set)
- `public Size Size` (get)
- `public Int32 TimeToStay` (get/set)
- `public Int32 Width` (get)
- `public Bitmap Detach()`
- `protected virtual Void Dispose(Boolean disposing)`
- `protected virtual Bitmap OnCreateImage(Byte[] data)`
- `protected virtual Void OnReleaseImage()`
- `public Void Save(String file)`
- `public virtual Void Save(Stream s)`
- `public virtual Byte[] ToBytes()`
- `protected Void UpdateDataFromImage()`
- `protected Bitmap UpdateImageFromData(Byte[] imageData)`

<a id="t-pageimage"></a>
### `PageImage` - class : MemoryOptimizedImage (implements IDataSize)

- `public Color BackgrounColor` (get/set)
- `public Int32 DataSize` (get)
- `public Boolean Merged` (get/set)
- `public static Boolean MemoryOptimized` (field)
- `public static Int32 SecondsToKeepDecodedImage` (field)
- `public static PageImage CreateFrom(Bitmap bmp)`
- `public static PageImage CreateFrom(Byte[] data)`
- `public static PageImage CreateFrom(String file)`
- `public static PageImage CreateFrom(Stream s)`
- `public static PageImage CreateFromMerged(Bitmap bmp)`
- `public static PageImage Wrap(Bitmap newImage)`

<a id="t-pagekey"></a>
### `PageKey` - class : ImageKey

- `public new PageKey(Object source, String location, Int64 size, DateTime modified, Int32 index, ImageRotation rotation, BitmapAdjustment adjustment)`
- `public new PageKey(ImageKey key)`
- `public new PageKey()`
- `public BitmapAdjustment Adjustment` (get/set)
- `protected virtual Int32 CreateHashCode()`
- `public virtual Boolean Equals(Object obj)`

<a id="t-storagepageresize"></a>
### `StoragePageResize` - enum

**Values** (4):

- Original, WidthHeight, Width, Height

<a id="t-storagepagetype"></a>
### `StoragePageType` - enum

**Values** (11):

- Original, Jpeg, Png, Gif, Tiff, Bmp, Djvu, Webp, Heif, Avif, JpegXL

<a id="t-storagesetting"></a>
### `StorageSetting` - class

- `public new StorageSetting()`
- `public Boolean AddKeyToPageInfo` (get/set)
- `public ExportCompression ComicCompression` (get/set)
- `public Boolean CreateThumbnails` (get/set)
- `public Boolean DontEnlarge` (get/set)
- `public DoublePageHandling DoublePages` (get/set)
- `public Boolean EmbedComicBook` (get/set)
- `public Boolean EmbedComicInfo` (get/set)
- `public Int32 FormatId` (get/set)
- `public Boolean IgnoreErrorPages` (get/set)
- `public BitmapAdjustment ImageProcessing` (get/set)
- `public String IncludePages` (get/set)
- `public Boolean KeepOriginalImageNames` (get/set)
- `public Boolean Lossless` (get/set)
- `public Int32 PageCompression` (get/set)
- `public Int32 PageHeight` (get/set)
- `public StoragePageResize PageResize` (get/set)
- `public StoragePageType PageType` (get/set)
- `public Int32 PageWidth` (get/set)
- `public ComicPageType RemovePageFilter` (get/set)
- `public Boolean RemovePages` (get/set)
- `public BitmapResampling Resampling` (get/set)
- `public Size ThumbnailSize` (get/set)
- `public Boolean IsValidPage(Int32 page)`

<a id="t-thumbnailimage"></a>
### `ThumbnailImage` - class : MemoryOptimizedImage (implements IDataSize)

- `public new ThumbnailImage(Byte[] data, Size size, Size originalSize)`
- `public Bitmap Bitmap` (get/set)
- `public Int32 DataSize` (get)
- `public Size OriginalSize` (get/set)
- `public static Int32 MaxHeight` (field)
- `public static Boolean MemoryOptimized` (field)
- `public static BitmapResampling Resampling` (field)
- `public static Int32 SecondsToKeepDecodedImage` (field)
- `public static Int32 ThumbnailQuality` (field)
- `public static ThumbnailImage CreateFrom(String file)`
- `public static ThumbnailImage CreateFrom(Bitmap image, Size originalSize, optional Boolean supportTransparent)`
- `public static ThumbnailImage CreateFrom(Stream stream)`
- `public static ThumbnailImage CreateFrom(Byte[] data)`
- `public Bitmap GetThumbnail(Int32 height)`
- `public Size GetThumbnailSize(Int32 height)`
- `protected virtual Bitmap OnCreateImage(Byte[] data)`
- `public virtual Void Save(Stream s)`
- `public virtual Byte[] ToBytes()`

<a id="t-thumbnailkey"></a>
### `ThumbnailKey` - class : ImageKey

- `public new ThumbnailKey(Object source, String location, Int64 size, DateTime modified, Int32 index, ImageRotation rotation)`
- `public new ThumbnailKey(Object source, String file, Int32 index, ImageRotation rotation)`
- `public new ThumbnailKey(ImageKey key)`
- `public new ThumbnailKey()`
- `public String ResourceLocation` (get)
- `public String ResourceType` (get)
- `public static String CustomKey` (field)
- `public static String FileKey` (field)
- `public static String ResourceKey` (field)
- `public static String GetResource(String key, String resource)`

<a id="t-webcomic"></a>
### `WebComic` - class

- `public new WebComic()`
- `public WebComic.PageCompositing Compositing` (get/set)
- `public WebComic.PageLinkCollection Images` (get)
- `public Boolean ImagesSpecified` (get)
- `public ComicInfo Info` (get/set)
- `public WebComic.ValuePairCollection Variables` (get)
- `public Boolean VariablesSpecified` (get)
- `public static IEnumerable<WebComic.PageLink> GetBrowseScraperPages(Boolean refresh, WebComic.PagePart[] patterns)`
- `public static IEnumerable<WebComic.PageLink> GetBrowseScraperPages(Boolean refresh, String startPage, WebComic.PagePart nextLink, IEnumerable<WebComic.PagePart> imageLinks, HashSet<String> trackback)`
- `protected IEnumerable<WebComic.PageLink> GetImages(WebComic.PageLink p, Boolean refresh)`
- `public static IEnumerable<WebComic.PageLink> GetIndexScraperPages(Boolean refresh, String url, String pageText, IEnumerable<WebComic.PagePart> parts, HashSet<String> trackback)`
- `public static IEnumerable<WebComic.PageLink> GetIndexScraperPages(Boolean refresh, WebComic.PagePart[] patterns)`
- `public IEnumerable<WebComic.WebComicImage> GetParsedImages(Boolean refresh)`
- `protected static Void Log(Action<TextWriter> writeAction)`
- `protected static Void Log(String s)`
- `protected static Void Log(String s, Object[] data)`
- `protected static Void LogSeparator(optional Char c, optional Int32 width)`
- `public static Void SetLogOutput(Stream ts)`

<a id="t-pagecompositing"></a>
### `WebComic.PageCompositing` - class

- `public new WebComic.PageCompositing()`
- `public new WebComic.PageCompositing(WebComic.PageCompositing pc)`
- `public Color BackColor` (get)
- `public String BackgroundColor` (get/set)
- `public Int32 BorderWidth` (get/set)
- `public Int32 Columns` (get/set)
- `public Boolean IsEmpty` (get)
- `public Int32 PageHeight` (get/set)
- `public Size PageSize` (get)
- `public Int32 PageWidth` (get/set)
- `public Boolean RightToLeft` (get/set)
- `public Int32 Rows` (get/set)

<a id="t-pagelink"></a>
### `WebComic.PageLink` - class

- `public new WebComic.PageLink()`
- `public WebComic.PageCompositing Compositing` (get/set)
- `public Int32 Left` (get/set)
- `public WebComic.PagePartCollection Parts` (get)
- `public Boolean PartSpecified` (get)
- `public Int32 Top` (get/set)
- `public WebComic.PageLinkType Type` (get/set)
- `public String Url` (get/set)

<a id="t-pagelinkcollection"></a>
### `WebComic.PageLinkCollection` - class : List<WebComic.PageLink>

- `public new WebComic.PageLinkCollection()`

<a id="t-pagelinktype"></a>
### `WebComic.PageLinkType` - enum

**Values** (3):

- Url, BrowseScraper, IndexScraper

<a id="t-pagepart"></a>
### `WebComic.PagePart` - class

- `public new WebComic.PagePart()`
- `public Boolean AddOwn` (get/set)
- `public String Cut` (get/set)
- `public Int32 MaximumMatches` (get/set)
- `public String Pattern` (get/set)
- `public Boolean Reverse` (get/set)
- `public Boolean Sort` (get/set)

<a id="t-pagepartcollection"></a>
### `WebComic.PagePartCollection` - class : List<WebComic.PagePart>

- `public new WebComic.PagePartCollection()`

<a id="t-valuepaircollection"></a>
### `WebComic.ValuePairCollection` - class : List<ValuePair<String, String>>

- `public new WebComic.ValuePairCollection()`

<a id="t-webcomicimage"></a>
### `WebComic.WebComicImage` - class

- `public new WebComic.WebComicImage()`
- `public Int32 Columns` (get/set)
- `public WebComic.PageCompositing Compositing` (get/set)
- `public String Name` (get)
- `public Size PageSize` (get/set)
- `public Int32 Rows` (get/set)
- `public List<WebComic.PageLink> Urls` (get)

---

[Back to the menu](../README.md)
