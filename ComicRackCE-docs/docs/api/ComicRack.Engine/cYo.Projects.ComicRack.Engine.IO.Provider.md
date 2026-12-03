[API menu](../README.md) | `ComicRack.Engine`

# `cYo.Projects.ComicRack.Engine.IO.Provider`

- Types: 47 of 47 in the namespace

<a id="t-cbtcomicprovider"></a>
### `CbtComicProvider` - class : ArchiveComicProvider (implements IImageProvider, IInfoStorage)

- `public new CbtComicProvider()`

<a id="t-djvuimage"></a>
### `DjVuImage` - static class

- `public static Byte[] ConvertToDjVu(Bitmap bmp)`
- `public static Byte[] ConvertToJpeg(Byte[] data)`
- `public static Bitmap GetBitmap(String source, optional Int32 index)`
- `public static Boolean IsDjvu(String uri)`
- `public static Boolean IsDjvu(Byte[] sig)`
- `public static Void SaveDjVu(Bitmap bmp, String encodedFile)`

<a id="t-erroreventargs"></a>
### `ErrorEventArgs` - class : EventArgs

- `public new ErrorEventArgs(String errorMessage)`
- `public String Message` (get)

<a id="t-exportimagecontainer"></a>
### `ExportImageContainer` - class

- `public new ExportImageContainer()`
- `public Bitmap Bitmap` (get)
- `public Byte[] Data` (get/set)
- `public Boolean NeedsToConvert` (get/set)

<a id="t-fileformat"></a>
### `FileFormat` - class

- `public new FileFormat(String name, Int32 id, String extensions)`
- `public static Boolean CanRegisterShell` (get)
- `public Boolean Dynamic` (get/set)
- `public String ExtensionFilter` (get)
- `public String ExtensionList` (get)
- `public IEnumerable<String> Extensions` (get)
- `public Int32 IconId` (get/set)
- `public Int32 Id` (get/set)
- `public String MainExtension` (get)
- `public String Name` (get/set)
- `public Boolean SupportsUpdate` (get/set)
- `public virtual Int32 CompareTo(FileFormat other)`
- `public Boolean HasExtension(String extension)`
- `public Boolean IsShellRegistered(String typeId)`
- `public Void RegisterShell(String typeId, String docName, Boolean overwrite)`
- `public Boolean Supports(String source)`
- `public virtual String ToString()`
- `public Void UnregisterShell(String typeId)`

<a id="t-fileformatattribute"></a>
### `FileFormatAttribute` - class : Attribute

- `public new FileFormatAttribute(FileFormat format)`
- `public new FileFormatAttribute(String name, Int32 id, String extensions)`
- `public Boolean Dynamic` (get/set)
- `public Boolean EnableUpdate` (get/set)
- `public FileFormat Format` (get/set)

<a id="t-fileformatextensions"></a>
### `FileFormatExtensions` - static class

- `public static String GetDialogFilter(IEnumerable<FileFormat> formats, Boolean withAllFilter)`
- `public static IEnumerable<String> GetExtensions(IEnumerable<FileFormat> formats)`

<a id="t-fileproviderbase"></a>
### `FileProviderBase` - abstract class : DisposableObject

- `protected new FileProviderBase()`
- `public FileFormat DefaultFileFormat` (get)
- `public Int32 FormatId` (get)

<a id="t-heifavifimage"></a>
### `HeifAvifImage` - static class

- `public static Byte[] ConvertToHeif(Bitmap bmp, optional Int32 quality, optional Boolean avif)`
- `public static Byte[] ConvertToJpeg(Byte[] data)`
- `public static Bitmap DecodeFromBytes(Byte[] data)`
- `public static Void Encode(Bitmap bmp, MemoryStream stream, Int32 quality, optional Boolean avif)`

<a id="t-nativemethods"></a>
### `HeifAvifImage.NativeMethods` - static class

- `public static HeifAvifImage.NativeMethods.heif_filetype_result heif_check_filetype(IntPtr data, Int32 len)`

<a id="t-heiffiletyperesult"></a>
### `HeifAvifImage.NativeMethods.heif_filetype_result` - enum

**Values** (4):

- heif_filetype_no, heif_filetype_yes_supported, heif_filetype_yes_unsupported,
  heif_filetype_maybe

<a id="t-idynamicimages"></a>
### `IDynamicImages` - interface

- `public Boolean RefreshMode` (get/set)

<a id="t-iimageprovider"></a>
### `IImageProvider` - interface

- `public Int32 Count` (get)
- `public Boolean IsSlow` (get)
- `public String Source` (get)
- `public abstract Byte[] GetByteImage(Int32 index)`
- `public abstract ExportImageContainer GetByteImageForExport(Int32 index)`
- `public abstract Bitmap GetImage(Int32 index)`
- `public abstract ProviderImageInfo GetImageInfo(Int32 index)`
- `public abstract ThumbnailImage GetThumbnail(Int32 index)`

<a id="t-iinfostorage"></a>
### `IInfoStorage` - interface

- `public abstract ComicBook LoadBook(InfoLoadingMethod method)`
- `public abstract ComicInfo LoadInfo(InfoLoadingMethod method)`
- `public abstract Boolean StoreInfo(ComicInfo comicInfo)`

<a id="t-imageindexreadyeventargs"></a>
### `ImageIndexReadyEventArgs` - class : CancelEventArgs

- `public new ImageIndexReadyEventArgs(Int32 imageNumber, ProviderImageInfo ii)`
- `public ProviderImageInfo ImageInfo` (get)
- `public Int32 ImageNumber` (get)

<a id="t-imageprovider"></a>
### `ImageProvider` - abstract class : FileProviderBase (implements IImageProvider)

- `protected new ImageProvider()`
- `public ImageProviderCapabilities Capabilities` (get)
- `public Int32 Count` (get)
- `public Boolean IsIndexRetrievalCompleted` (get)
- `public Boolean IsRetrievingIndex` (get)
- `public Boolean IsSlow` (get)
- `public String Source` (get/set)
- `public ImageProviderStatus Status` (get)
- `public Void ChangeSourceLocation(String newSourceLocation)`
- `public abstract String CreateHash()`
- `protected static String CreateHashFromImageList(IEnumerable<ProviderImageInfo> images)`
- `protected virtual Void Dispose(Boolean disposing)`
- `public Boolean FastFormatCheck(String source)`
- `protected Boolean FireIndexReady(ProviderImageInfo ii)`
- `public virtual Byte[] GetByteImage(Int32 index)`
- `public virtual ExportImageContainer GetByteImageForExport(Int32 index)`
- `public virtual Bitmap GetImage(Int32 index)`
- `public virtual ProviderImageInfo GetImageInfo(Int32 index)`
- `public virtual ThumbnailImage GetThumbnail(Int32 index)`
- `protected IDisposable LockSource(Boolean readOnly)`
- `protected virtual Void OnCheckSource()`
- `protected virtual Boolean OnFastFormatCheck(String source)`
- `protected virtual Void OnIndexReady(ImageIndexReadyEventArgs e)`
- `protected virtual Void OnIndexRetrievalCompleted(IndexRetrievalCompletedEventArgs e)`
- `protected virtual Void OnOpen()`
- `protected abstract Void OnParse()`
- `protected abstract Byte[] OnRetrieveSourceByteImage(Int32 index)`
- `protected virtual ThumbnailImage OnRetrieveThumbnailImage(Int32 index)`
- `public Void Open(String source, Boolean async)`
- `public Void Open(Boolean async)`

<a id="t-imageprovidercapabilities"></a>
### `ImageProviderCapabilities` - enum

**Values** (3):

- Nothing, FastPageInfo, FastFormatCheck

<a id="t-imageproviderfactory"></a>
### `ImageProviderFactory` - class : ProviderFactory<ImageProvider>

- `public new ImageProviderFactory()`
- `public virtual ImageProvider CreateSourceProvider(String source)`
- `protected virtual FileFormat GetActualSourceFormat(String source)`

<a id="t-imageproviderstatus"></a>
### `ImageProviderStatus` - enum

**Values** (5):

- NotStarted, Running, Completed, Aborted, Error

<a id="t-imageretrievedeventargs"></a>
### `ImageRetrievedEventArgs` - class : EventArgs

- `public new ImageRetrievedEventArgs(Int32 index, Image image)`
- `public Image Image` (get)
- `public Int32 Index` (get)

<a id="t-indexretrievalcompletedeventargs"></a>
### `IndexRetrievalCompletedEventArgs` - class : EventArgs

- `public new IndexRetrievalCompletedEventArgs(ImageProviderStatus status, Int32 imageCount)`
- `public Int32 ImageCount` (get)
- `public ImageProviderStatus Status` (get)

<a id="t-infoloadingmethod"></a>
### `InfoLoadingMethod` - enum

**Values** (2):

- Fast, Complete

<a id="t-iproviderinfo"></a>
### `IProviderInfo` - interface

- `public Type ProviderType` (get)

<a id="t-istorageprovider"></a>
### `IStorageProvider` - interface

- `public String DefaultExtension` (get)
- `public FileFormat DefaultFileFormat` (get)
- `public Int32 FormatId` (get)
- `public abstract ComicInfo Store(IImageProvider provider, ComicInfo info, String target, StorageSetting setting)`

<a id="t-ivalidateprovider"></a>
### `IValidateProvider` - interface

- `public Boolean IsValid` (get)

<a id="t-jpeg2000image"></a>
### `Jpeg2000Image` - static class

- `public static Byte[] ConvertToJpeg(Byte[] data)`
- `public static Byte[] ConvertToJpeg2000(Bitmap bmp, optional Int32 quality, optional Boolean isJp2)`

<a id="t-jpegxlimage"></a>
### `JpegXLImage` - static class

- `public static Byte[] ConvertJpegToJpegXL(Byte[] jpegData, optional Int32 effort)`
- `public static Byte[] ConvertToJpeg(Byte[] data)`
- `public static Byte[] ConvertToJpegXL(Bitmap bitmap, optional Int32 quality, optional Boolean lossless, optional Int32 effort, optional Boolean forceJpeg)`
- `public static Boolean IsSupported(Byte[] data)`

<a id="t-nativemethods-2"></a>
### `JpegXLImage.NativeMethods` - static class

- `public static Void JxlColorEncodingSetToSRGB(ref JpegXLImage.NativeMethods.JxlColorEncoding& colorEncoding, Int32 isGray)`
- `public static IntPtr JxlDecoderCreate(IntPtr memoryManager)`
- `public static Void JxlDecoderDestroy(IntPtr decoder)`
- `public static JpegXLImage.NativeMethods.JxlDecoderStatus JxlDecoderGetBasicInfo(IntPtr decoder, out JpegXLImage.NativeMethods.JxlBasicInfo& info)`
- `public static JpegXLImage.NativeMethods.JxlDecoderStatus JxlDecoderImageOutBufferSize(IntPtr decoder, ref JpegXLImage.NativeMethods.JxlPixelFormat& format, out UIntPtr& size)`
- `public static JpegXLImage.NativeMethods.JxlDecoderStatus JxlDecoderProcessInput(IntPtr decoder)`
- `public static JpegXLImage.NativeMethods.JxlDecoderStatus JxlDecoderSetImageOutBuffer(IntPtr decoder, ref JpegXLImage.NativeMethods.JxlPixelFormat& format, IntPtr buffer, UIntPtr size)`
- `public static JpegXLImage.NativeMethods.JxlDecoderStatus JxlDecoderSetInput(IntPtr decoder, Byte[] data, UIntPtr size)`
- `public static JpegXLImage.NativeMethods.JxlDecoderStatus JxlDecoderSubscribeEvents(IntPtr decoder, Int32 eventsWanted)`
- `public static JpegXLImage.NativeMethods.JxlEncoderStatus JxlEncoderAddImageFrame(IntPtr frameSettings, ref JpegXLImage.NativeMethods.JxlPixelFormat& format, IntPtr buffer, UIntPtr size)`
- `public static JpegXLImage.NativeMethods.JxlEncoderStatus JxlEncoderAddJPEGFrame(IntPtr frameSettings, Byte[] buffer, UIntPtr size)`
- `public static Void JxlEncoderCloseFrames(IntPtr encoder)`
- `public static Void JxlEncoderCloseInput(IntPtr encoder)`
- `public static IntPtr JxlEncoderCreate(IntPtr memoryManager)`
- `public static Void JxlEncoderDestroy(IntPtr encoder)`
- `public static IntPtr JxlEncoderFrameSettingsCreate(IntPtr encoder, IntPtr frameSettingsSource)`
- `public static JpegXLImage.NativeMethods.JxlEncoderStatus JxlEncoderFrameSettingsSetOption(IntPtr frameSettings, JpegXLImage.NativeMethods.JxlEncoderFrameSettingId option, Int64 value)`
- `public static JpegXLImage.NativeMethods.JxlEncoderStatus JxlEncoderProcessOutput(IntPtr encoder, Byte** nextOut, UIntPtr* availOut)`
- `public static JpegXLImage.NativeMethods.JxlEncoderStatus JxlEncoderSetBasicInfo(IntPtr encoder, ref JpegXLImage.NativeMethods.JxlBasicInfo& info)`
- `public static JpegXLImage.NativeMethods.JxlEncoderStatus JxlEncoderSetColorEncoding(IntPtr encoder, ref JpegXLImage.NativeMethods.JxlColorEncoding& colorEncoding)`
- `public static JpegXLImage.NativeMethods.JxlEncoderStatus JxlEncoderSetFrameDistance(IntPtr frameSettings, Single distance)`
- `public static JpegXLImage.NativeMethods.JxlEncoderStatus JxlEncoderSetFrameLossless(IntPtr frameSettings, Int32 lossless)`
- `public static JpegXLImage.NativeMethods.JxlEncoderStatus JxlEncoderStoreJPEGMetadata(IntPtr encoder, Int32 storeJpegMetadata)`

<a id="t-jxlbasicinfo"></a>
### `JpegXLImage.NativeMethods.JxlBasicInfo` - struct : ValueType

- `public UInt32 alpha_bits` (field)
- `public UInt32 alpha_exponent_bits` (field)
- `public UInt32 alpha_premultiplied` (field)
- `public UInt32 animation_have_timecodes` (field)
- `public UInt32 animation_num_loops` (field)
- `public UInt64 animation_tps_denominator` (field)
- `public UInt64 animation_tps_numerator` (field)
- `public UInt32 bits_per_sample` (field)
- `public UInt32 exponent_bits_per_sample` (field)
- `public UInt32 have_animation` (field)
- `public UInt32 have_container` (field)
- `public UInt32 have_preview` (field)
- `public Single intensity_target` (field)
- `public UInt32 intrinsic_xsize` (field)
- `public UInt32 intrinsic_ysize` (field)
- `public Single linear_below` (field)
- `public Single min_nits` (field)
- `public UInt32 num_color_channels` (field)
- `public UInt32 num_extra_channels` (field)
- `public UInt32 orientation` (field)
- `public Byte[] padding` (field)
- `public UInt32 preview_xsize` (field)
- `public UInt32 preview_ysize` (field)
- `public UInt32 relative_to_max_display` (field)
- `public UInt32 uses_original_profile` (field)
- `public UInt32 xsize` (field)
- `public UInt32 ysize` (field)

<a id="t-jxlcolorencoding"></a>
### `JpegXLImage.NativeMethods.JxlColorEncoding` - struct : ValueType

- `public UInt32 color_space` (field)
- `public UInt32 primaries` (field)
- `public UInt32 rendering_intent` (field)
- `public UInt32 transfer_function` (field)
- `public UInt32 white_point` (field)

<a id="t-jxldatatype"></a>
### `JpegXLImage.NativeMethods.JxlDataType` - enum

**Values** (1):

- Uint8

<a id="t-jxldecoderstatus"></a>
### `JpegXLImage.NativeMethods.JxlDecoderStatus` - enum

**Values** (6):

- Success, Error, NeedMoreInput, NeedImageOutBuffer, BasicInfo, FullImage

<a id="t-jxlencoderframesettingid"></a>
### `JpegXLImage.NativeMethods.JxlEncoderFrameSettingId` - enum

**Values** (2):

- Effort, DecodingSpeed

<a id="t-jxlencoderstatus"></a>
### `JpegXLImage.NativeMethods.JxlEncoderStatus` - enum

**Values** (3):

- Success, Error, NeedMoreOutput

<a id="t-jxlpixelformat"></a>
### `JpegXLImage.NativeMethods.JxlPixelFormat` - struct : ValueType

- `public UIntPtr align` (field)
- `public JpegXLImage.NativeMethods.JxlDataType data_type` (field)
- `public UInt32 endianness` (field)
- `public UInt32 num_channels` (field)

<a id="t-knownfileformats"></a>
### `KnownFileFormats` - static class

- `public static Int32 CB7` (field)
- `public static Int32 CBR` (field)
- `public static Int32 CBT` (field)
- `public static Int32 CBW` (field)
- `public static Int32 CBZ` (field)
- `public static Int32 DJVU` (field)
- `public static Int32 FOLDER` (field)
- `public static Int32 PDF` (field)
- `public static Int32 RAR5` (field)
- `public static Int32 XML` (field)
- `public static IEnumerable<Byte> GetSignature(Int32 format)`

<a id="t-ntfsinfostorage"></a>
### `NtfsInfoStorage` - static class

- `public static String ComicBookInfoStream` (field)
- `public static String ComicBookStream` (field)
- `public static Void Clear(String file, String stream)`
- `public static Void ClearBook(String file)`
- `public static Void ClearInfo(String file)`
- `public static T Load(String file, String stream, Func<Stream, T> deserializationDelegate)`
- `public static T LoadInfo(String file)`
- `public static Boolean StoreInfo(String file, ComicInfo comicInfo)`

<a id="t-pdfium"></a>
### `Pdfium` - static class

- `public static PDFiumBitmap FromBitmap(Bitmap image)`
- `public static PDFiumBitmap FromFile(String path)`
- `public static Void Render(PdfPage page, Bitmap renderTarget, ValueTuple<Int32, Int32, Int32, Int32> rectDest, optional PageOrientations orientation, optional RenderingFlags flags)`
- `public static Void Render(PdfPage page, Bitmap bitmap, optional PageOrientations orientation, optional RenderingFlags flags)`

<a id="t-providerfactory1"></a>
### `ProviderFactory<T>` - class : ProviderFactoryBase<T>

- `public new ProviderFactory<T>()`
- `public T CreateFormatProvider(String formatName)`
- `public T CreateFormatProvider(Int32 formatId)`
- `public IEnumerable<T> CreateProviders()`
- `public virtual T CreateSourceProvider(String source)`
- `protected virtual FileFormat GetActualSourceFormat(String source)`
- `public String GetDialogFilter(Boolean withAllFilter, Boolean sort)`
- `public IEnumerable<String> GetFileExtensions()`
- `public Type GetFormatProviderType(Int32 formatId)`
- `public Type GetFormatProviderType(String formatName)`
- `public IEnumerable<ProviderInfo> GetProviderInfos()`
- `public FileFormat GetSourceFormat(String source, optional Boolean actualFormat)`
- `public String GetSourceFormatName(String source, optional Boolean actualFormat)`
- `public IEnumerable<FileFormat> GetSourceFormats()`
- `public IEnumerable<FileFormat> GetSourceFormats(String source)`
- `public ProviderInfo GetSourceProviderInfo(String source)`
- `public IEnumerable<ProviderInfo> GetSourceProviderInfos(String source)`
- `public Type GetSourceProviderType(String source)`
- `public IEnumerable<Type> GetSourceProviderTypes(String source)`
- `public Void RegisterProvider(Type pt, IEnumerable<FileFormat> formats, optional Boolean withLocking)`
- `public virtual Void RegisterProvider(Type pt, optional Boolean withLocking)`

<a id="t-providerfactorybase1"></a>
### `ProviderFactoryBase<T>` - abstract class

- `protected new ProviderFactoryBase<T>()`
- `protected List<IProviderInfo> providerDict` readonly (field)
- `protected ReaderWriterLockSlim rwLock` readonly (field)
- `public IEnumerable<T> CreateProviders()`
- `protected IEnumerable<TInfo> GetProviderInfos()`
- `protected IEnumerable<Type> GetProviderTypes()`
- `public abstract Void RegisterProvider(Type t, Boolean withLocking)`
- `public Void RegisterProviders(Assembly assembly, Type baseType)`
- `public Void RegisterProviders()`
- `public Void RegisterProviders(Assembly assembly)`

<a id="t-providerimageinfo"></a>
### `ProviderImageInfo` - class

- `public new ProviderImageInfo()`
- `public new ProviderImageInfo(Int32 index)`
- `public new ProviderImageInfo(Int32 index, String name, Int64 size)`
- `public Int32 Index` (get/set)
- `public String Name` (get/set)
- `public Int64 Size` (get/set)
- `public virtual Int32 CompareTo(ProviderImageInfo other)`

<a id="t-providerinfo"></a>
### `ProviderInfo` - class (implements IProviderInfo)

- `public new ProviderInfo(Type providerType, IEnumerable<FileFormat> formats)`
- `public IEnumerable<FileFormat> Formats` (get)
- `public Type ProviderType` (get)

<a id="t-providers"></a>
### `Providers` - static class

- `public static ImageProviderFactory Readers` (get)
- `public static ProviderFactory<StorageProvider> Writers` (get)

<a id="t-storageprogresseventargs"></a>
### `StorageProgressEventArgs` - class : CancelEventArgs

- `public new StorageProgressEventArgs(Int32 percentDone)`
- `public Int32 PercentDone` (get)

<a id="t-storageprovider"></a>
### `StorageProvider` - abstract class : FileProviderBase (implements IStorageProvider)

- `protected new StorageProvider()`
- `public String DefaultExtension` (get)
- `protected Boolean FireProgressEvent(Int32 percent)`
- `public static StorageProvider.PageResult[] GetImages(IImageProvider provider, ComicPageInfo cpi, String ext, StorageSetting setting, Boolean reverseSplit, Boolean createThumbnail, optional Boolean forExport)`
- `protected abstract ComicInfo OnStore(IImageProvider provider, ComicInfo info, String target, StorageSetting setting)`
- `public virtual ComicInfo Store(IImageProvider provider, ComicInfo info, String target, StorageSetting setting)`

<a id="t-pageresult"></a>
### `StorageProvider.PageResult` - class

- `public new StorageProvider.PageResult(Byte[] data, Byte[] thumbnailData, ComicPageInfo info, String extension)`
- `public Byte[] Data` (get)
- `public String Extension` (get)
- `public ComicPageInfo Info` (get)
- `public Byte[] ThumbnailData` (get)
- `public Void Clear()`
- `public static Byte[] CreateThumbnail(Bitmap bmp, StorageSetting setting)`
- `public Bitmap GetImage()`
- `public Byte[] GetThumbnailData(StorageSetting setting)`
- `public Void Restore()`
- `public Void Store()`

<a id="t-webpimage"></a>
### `WebpImage` - static class

- `public static Byte[] ConvertoToWebp(Bitmap bmp, optional Int32 quality)`
- `public static Byte[] ConvertToJpeg(Byte[] data)`
- `public static Bitmap DecodeFromBytes(Byte[] data, Int64 length)`
- `public static Boolean IsWebp(Byte[] data)`

---

[Back to the menu](../README.md)
