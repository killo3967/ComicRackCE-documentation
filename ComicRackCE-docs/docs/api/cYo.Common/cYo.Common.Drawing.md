[API menu](../README.md) | `cYo.Common`

# `cYo.Common.Drawing`

- Types: 38 of 38 in the namespace

<a id="t-bitmapadjustment"></a>
### `BitmapAdjustment` - struct : ValueType

- `public new BitmapAdjustment(Single saturation, Single brightness, Single contrast, Single gamma, Color whitePoint, optional BitmapAdjustmentOptions options, optional Int32 sharpen)`
- `public new BitmapAdjustment(Single saturation, Single brightness, Single contrast, Single gamma, BitmapAdjustmentOptions options, Int32 sharpen)`
- `public new BitmapAdjustment(Color whitePoint)`
- `public new BitmapAdjustment(Single saturation, optional Single brightness, optional Single contrast, optional Single gamma)`
- `public Single Brightness` (get/set)
- `public Single Contrast` (get/set)
- `public Single Gamma` (get/set)
- `public Boolean HasAutoContrast` (get)
- `public Boolean HasColorTransformations` (get)
- `public Boolean HasGamma` (get)
- `public Boolean HasSharpening` (get)
- `public Boolean IsEmpty` (get)
- `public BitmapAdjustmentOptions Options` (get/set)
- `public Single Saturation` (get/set)
- `public Int32 Sharpen` (get/set)
- `public Int32 WhitePointArgb` (get/set)
- `public Color WhitePointColor` (get/set)
- `public static BitmapAdjustment Empty` readonly (field)
- `public static BitmapAdjustment Add(BitmapAdjustment c1, BitmapAdjustment c2)`
- `public BitmapAdjustment ChangeBrightness(Single brightness)`
- `public BitmapAdjustment ChangeContrast(Single contrast)`
- `public BitmapAdjustment ChangeGamma(Single gamma)`
- `public BitmapAdjustment ChangeOption(BitmapAdjustmentOptions options)`
- `public BitmapAdjustment ChangeSaturation(Single saturation)`
- `public BitmapAdjustment ChangeSharpness(Int32 sharpness)`
- `public BitmapAdjustment ChangeWhitepoint(Color whitePoint)`
- `public virtual Boolean Equals(Object compare)`
- `public virtual Int32 GetHashCode()`
- `public static BitmapAdjustment Parse(String text)`
- `public virtual String ToString()`

<a id="t-bitmapadjustmentconverter"></a>
### `BitmapAdjustmentConverter` - class : TypeConverter

- `public new BitmapAdjustmentConverter()`
- `public virtual Boolean CanConvertFrom(ITypeDescriptorContext context, Type sourceType)`
- `public virtual Boolean CanConvertTo(ITypeDescriptorContext context, Type destinationType)`
- `public virtual Object ConvertFrom(ITypeDescriptorContext context, CultureInfo culture, Object value)`
- `public virtual Object ConvertTo(ITypeDescriptorContext context, CultureInfo culture, Object value, Type destinationType)`

<a id="t-bitmapadjustmentoptions"></a>
### `BitmapAdjustmentOptions` - enum

**Values** (2):

- None, AutoContrast

<a id="t-bitmapextensions"></a>
### `BitmapExtensions` - static class

- `public static Bitmap BitmapFromBytes(Byte[] data, PixelFormat pixelFormat)`
- `public static Bitmap BitmapFromBytes(Byte[] data)`
- `public static Bitmap BitmapFromFile(String file, optional Boolean alwaysCreateCopy)`
- `public static Bitmap BitmapFromStream(Stream stream, PixelFormat pixelFormat, Boolean alwaysCreateCopy)`
- `public static Bitmap BitmapFromStream(Stream stream, optional Boolean alwaysCreateCopy)`
- `public static Icon BitmapToIcon(Bitmap bitmap)`
- `public static Bitmap Clone(Bitmap bmp, PixelFormat format, optional Boolean alwaysClone)`
- `public static Bitmap CreateCopy(Image image, Rectangle clip, optional Boolean alwaysTrueCopy)`
- `public static Bitmap CreateCopy(Image image, Rectangle clip, PixelFormat format, optional Boolean alwaysTrueCopy)`
- `public static Bitmap CreateCopy(Image image, optional Boolean alwaysTrueCopy)`
- `public static Bitmap CreateCopy(Image image, PixelFormat pixelFormat, optional Boolean alwaysTrueCopy)`
- `public static Bitmap CreateMosaicImage(IEnumerable<Bitmap> images, Int32 imagesInEachRow, Size size, Color backColor)`
- `public static Bitmap Crop(Image image, Rectangle clip, optional Boolean alwaysTrueCopy)`
- `public static Bitmap Distort(Bitmap baseBitmap, Point topleft, Point topright, Point bottomleft, Point bottomright)`
- `public static Color GetAverageColor(Bitmap bitmap, Point location, Size size)`
- `public static Color GetAverageColor(Bitmap bitmap, Rectangle rectangle)`
- `public static Color GetAverageColor(Bitmap bitmap, Int32 x, Int32 y, Int32 size)`
- `public static Byte[] ImageToBytes(Image image, ImageFormat imageFormat, optional Int32 colorDepth, optional Int32 quality)`
- `public static Byte[] ImageToJpegBytes(Image image, optional Int32 quality)`
- `public static Bitmap LoadIcon(String file, Color backColor)`
- `public static Bitmap LoadIcon(Stream stream, Color backColor)`
- `public static Bitmap Merge(Bitmap firstImage, Bitmap secondImage)`
- `public static Bitmap Resize(Bitmap bmp, Size size, optional BitmapResampling resampling, optional PixelFormat format)`
- `public static Bitmap Resize(Bitmap bmp, Int32 width, Int32 height)`
- `public static Bitmap Rotate(Bitmap image, ImageRotation rotation)`
- `public static Void SaveImage(Image image, String file, ImageFormat imageFormat, optional Int32 colorDepth, optional Int32 quality)`
- `public static Void SaveImage(Image image, Stream ms, ImageFormat imageFormat, optional Int32 colorDepth, optional Int32 quality)`
- `public static Void SaveJpeg(Image image, Stream s, optional Int32 quality)`
- `public static Void SaveJpeg(Image image, String file, optional Int32 quality)`
- `public static Bitmap Scale(Bitmap bmp, Size size, optional BitmapResampling resampling, optional PixelFormat format)`
- `public static Bitmap Scale(Bitmap bmp, Int32 width, Int32 height)`
- `public static Bitmap Scale(Bitmap bmp, Single factor)`
- `public static Bitmap ToOptimized(Bitmap bmp, optional Boolean disposeOriginal)`

<a id="t-bitmapresampling"></a>
### `BitmapResampling` - enum

**Values** (8):

- FastAndUgly, FastBilinear, FastBicubic, BilinearHQ, Default, GdiPlus, GdiPlusHQ, BestQuality

<a id="t-blurshadowparts"></a>
### `BlurShadowParts` - enum

**Values** (16):

- TopLeft, TopCenter, TopRight, Top, CenterRight, BottomRight, Right, BottomCenter, BottomLeft,
  Bottom, Default, CenterLeft, Left, Edges, Center, All

<a id="t-blurshadowtype"></a>
### `BlurShadowType` - enum

**Values** (2):

- Inside, Outside

<a id="t-colorextensions"></a>
### `ColorExtensions` - static class

- `public static Color Brightness(Color color, Single f)`
- `public static Color GetAverage(IEnumerable<Color> colors)`
- `public static Boolean IsBlackOrWhite(Color color)`
- `public static String IsNamedColor(String color)`
- `public static Int32 ToRgb(Color color)`
- `public static Color Transparent(Color color, Int32 alpha)`

<a id="t-colorf"></a>
### `ColorF` - struct : ValueType

- `public new ColorF(Single a, Single r, Single g, Single b)`
- `public new ColorF(Single g)`
- `public new ColorF(Color color)`
- `public Single A` (field)
- `public Single B` (field)
- `public Single G` (field)
- `public Single R` (field)
- `public static ColorF Add(ColorF a, ColorF b)`
- `public Void Clamp()`
- `public static Single ClampOne(Single f)`
- `public static ColorF Multiply(ColorF a, Single b)`
- `public static ColorF Multiply(ColorF a, ColorF b)`
- `public Color ToColor()`

<a id="t-colorschema"></a>
### `ColorSchema` - class

- `public new ColorSchema(String name)`
- `public new ColorSchema()`
- `public Color Item` (get/set)
- `public String Name` (get/set)
- `public virtual XmlSchema GetSchema()`
- `public virtual Void ReadXml(XmlReader reader)`
- `public virtual Void WriteXml(XmlWriter writer)`

<a id="t-colorschemacollection"></a>
### `ColorSchemaCollection` - class : List<ColorSchema>

- `public new ColorSchemaCollection()`
- `public ColorSchema Item` (get)
- `public static ColorSchemaCollection Load(String file)`
- `public Boolean Save(String file)`

<a id="t-convolutionmatrix"></a>
### `ConvolutionMatrix` - struct : ValueType

- `public new ConvolutionMatrix(Int32 setToAll)`
- `public Int32 BottomLeft` (get/set)
- `public Int32 BottomMid` (get/set)
- `public Int32 BottomRight` (get/set)
- `public Int32 Divisor` (get/set)
- `public Int32 MidLeft` (get/set)
- `public Int32 MidRight` (get/set)
- `public Int32 Offset` (get/set)
- `public Int32 Pixel` (get/set)
- `public Int32 TopLeft` (get/set)
- `public Int32 TopMid` (get/set)
- `public Int32 TopRight` (get/set)
- `public virtual Boolean Equals(Object obj)`
- `public virtual Int32 GetHashCode()`
- `public Void SetAll(Int32 value)`

<a id="t-enumextensions"></a>
### `EnumExtensions` - static class

- `public static ImageRotation Add(ImageRotation rotate, Int32 degrees)`
- `public static ContentAlignment FromAlignments(StringAlignment alignment, StringAlignment lineAlignment)`
- `public static ImageRotation RotateLeft(ImageRotation rotate)`
- `public static ImageRotation RotateRight(ImageRotation rotate)`
- `public static StringAlignment ToAlignment(ContentAlignment ca)`
- `public static Int32 ToDegrees(ImageRotation rotation)`
- `public static StringAlignment ToLineAlignment(ContentAlignment ca)`

<a id="t-fastbitmap"></a>
### `FastBitmap` - class : DisposableObject

- `public new FastBitmap(Bitmap inputBitmap, optional Boolean lockBitmap)`
- `public Bitmap Bitmap` (get)
- `protected virtual Void Dispose(Boolean disposing)`
- `public Color GetPixel(Int32 x, Int32 y)`
- `public Color GetPixelNext()`
- `public Void LockImage()`
- `public Void SetPixel(Int32 x, Int32 y, Color color)`
- `public Void UnlockImage()`

<a id="t-fastbitmaplock"></a>
### `FastBitmapLock` - class : DisposableObject

- `public new FastBitmapLock(Bitmap bmp, Rectangle rc)`
- `public new FastBitmapLock(Bitmap bmp, Rectangle rc, Boolean allowWrite)`
- `public IntPtr Data` (get)
- `public Int32 Height` (get)
- `public Int32 Size` (get)
- `public Int32 Width` (get)
- `protected virtual Void Dispose(Boolean disposing)`

<a id="t-fc"></a>
### `FC` - static class

- `public static Boolean SystemFallBack` (field)
- `public static Font Get(Font font, FontStyle fontStyle)`
- `public static Font Get(Font font, Single fontSize)`
- `public static Font Get(Font font, Single fontSize, FontStyle fontStyle)`
- `public static Font Get(String fontFamily, Single fontSize, FontStyle fontStyle)`
- `public static Font Get(String fontFamily, Single fontSize)`
- `public static Font GetRelative(Font font, Single fontSize)`
- `public static Font GetRelative(Font font, Single fontSize, FontStyle fontStyle)`

<a id="t-graphicsextensions"></a>
### `GraphicsExtensions` - static class

- `public static IDisposable AntiAlias(Graphics graphics, optional SmoothingMode mode)`
- `public static Bitmap CreateShadowBitmap(BlurShadowType bst, Color shadowColor, Int32 depth, Single maxOpacity)`
- `public static Void DrawImage(Graphics gr, Bitmap bitmap, Rectangle destination, Int32 x, Int32 y, Int32 width, Int32 height, BitmapAdjustment adjustment, Single opacity)`
- `public static Void DrawImage(Graphics graphics, Image image, Int32 x, Int32 y, optional Single opacity)`
- `public static Void DrawImage(Graphics graphics, Image image, Rectangle bounds, optional Single opacity)`
- `public static Void DrawImage(Graphics gr, Bitmap bitmap, Rectangle destination, BitmapAdjustment adjustment)`
- `public static Void DrawImage(Graphics gr, Bitmap bitmap, Rectangle destination, BitmapAdjustment it, Single opacity)`
- `public static Void DrawImage(Graphics gr, Bitmap bitmap, Rectangle destination, Int32 x, Int32 y, Int32 width, Int32 height, BitmapAdjustment adjustment)`
- `public static Void DrawImage(Graphics graphics, Image image, Rectangle bounds, optional Rectangle src, optional Single opacity)`
- `public static Void DrawShadow(Graphics graphics, Rectangle rectangle, Int32 depth, Color color, Single opacity, BlurShadowType bst, BlurShadowParts parts)`
- `public static Void DrawShadow(Graphics graphics, Rectangle rectangle, Int32 depth, Color color, Single opacity)`
- `public static IDisposable Fast(Graphics graphics, optional Boolean ultraFast)`
- `public static IDisposable HighQuality(Graphics graphics, Boolean enabled, optional Single scale, optional Boolean forceHQ)`
- `public static IDisposable HighQuality(Graphics graphics, Boolean enabled, SizeF dest, SizeF src, optional Boolean forceHQ)`
- `public static IDisposable SaveState(Graphics graphics)`
- `public static IDisposable TextRendering(Graphics graphics, TextRenderingHint hint)`
- `public static Point TransformPoint(Graphics graphics, CoordinateSpace destSpace, CoordinateSpace srcSpace, Point pt)`
- `public static RectangleF TransformRectangle(Graphics graphics, CoordinateSpace destSpace, CoordinateSpace srcSpace, RectangleF rect)`

<a id="t-histogram"></a>
### `Histogram` - class

- `public new Histogram(Int32[] reds, Int32[] greens, Int32[] blues, Int32[] grays, Int32 pixelCount)`
- `public Int32[] Blues` (get)
- `public Single[] BluesNormalized` (get)
- `public static Histogram Empty` (get)
- `public Int32[] Grays` (get)
- `public Single[] GraysNormalized` (get)
- `public Int32[] Greens` (get)
- `public Single[] GreensNormalized` (get)
- `public Int32[] Reds` (get)
- `public Single[] RedsNormalized` (get)
- `public Int32 Size` (get)
- `public Color White` (get)
- `public Single GetBlackPointNormalized(optional Single threshold)`
- `public Single GetWhitePointNormalized(optional Single threshold)`

<a id="t-iimagepackage"></a>
### `IImagePackage` - interface

- `public abstract Image GetImage(String key)`
- `public abstract Boolean ImageExists(String key)`
- `public abstract Boolean ImageLoaded(String key)`

<a id="t-imageaction"></a>
### `ImageAction` - class : MulticastDelegate

- `public new ImageAction(Object object, IntPtr method)`
- `public virtual IAsyncResult BeginInvoke(Bitmap image, AsyncCallback callback, Object object)`
- `public virtual Void EndInvoke(IAsyncResult result)`
- `public virtual Void Invoke(Bitmap image)`

<a id="t-imagepackage"></a>
### `ImagePackage` - class : DisposableObject (implements IImagePackage)

- `public new ImagePackage(optional IVirtualFolder package, optional Boolean caseSensitive)`
- `public Boolean EnableHeightCropping` (get/set)
- `public Boolean EnableWidthCropping` (get/set)
- `public IEnumerable<String> Keys` (get)
- `public Void Add(IVirtualFolder package, optional Func<String, IEnumerable<String>> mapKeys)`
- `public Void AddRange(IEnumerable<IVirtualFolder> packages, optional Func<String, IEnumerable<String>> mapKeys)`
- `protected virtual Void Dispose(Boolean disposing)`
- `public virtual Image GetImage(String key)`
- `public virtual Boolean ImageExists(String key)`
- `public virtual Boolean ImageLoaded(String key)`

<a id="t-imageprocessing"></a>
### `ImageProcessing` - static class

- `public static Void ApplyAdjustment(Bitmap bitmap, Rectangle clipRectangle, BitmapAdjustment adjustment)`
- `public static Void ApplyAdjustment(Bitmap bitmap, BitmapAdjustment adjustment)`
- `public static Void ApplyColorMatrix(Bitmap bitmap, ColorMatrix matrix)`
- `public static Void ApplyColorMatrix(Bitmap bitmap, Rectangle clipRectangle, ColorMatrix matrix)`
- `public static Void ChangeAlpha(Bitmap bitmap, Byte alpha)`
- `public static Void ChangeAlpha(Bitmap bitmap, Single alpha)`
- `public static Void ChangeAlpha(Bitmap bitmap, Single alphaStart, Single alphaEnd)`
- `public static Void ChangeAlpha(Bitmap bitmap, Rectangle clipRectangle, Single alphaStart, Single alphaEnd)`
- `public static Void ChangeBrightness(Bitmap bitmap, Int32 brightness)`
- `public static Void ChangeBrightness(Bitmap bitmap, Rectangle clipRectangle, Int32 brightness)`
- `public static Void ChangeContrast(Bitmap bitmap, Int32 contrast)`
- `public static Void ChangeContrast(Bitmap bitmap, Rectangle clipRectangle, Int32 contrast)`
- `public static Void ChangeGamma(Bitmap bitmap, Rectangle clipRectangle, Double red, Double green, Double blue)`
- `public static Void ChangeGamma(Bitmap bitmap, Single grayGamma)`
- `public static Void ChangeGamma(Bitmap bitmap, Double red, Double green, Double blue)`
- `public static Void Colorize(Bitmap bitmap, Rectangle clipRectangle, Int32 red, Int32 green, Int32 blue, optional PixelOperation operation)`
- `public static Void Colorize(Bitmap bitmap, Color color)`
- `public static Void Colorize(Bitmap bitmap, Int32 red, Int32 green, Int32 blue)`
- `public static Void Convolute(Bitmap bitmap, Rectangle clipRectangle, ConvolutionMatrix m)`
- `public static Void Convolute(Bitmap bitmap, ConvolutionMatrix m)`
- `public static Bitmap Copy(Bitmap source, Rectangle clip, PixelFormat format)`
- `public static Bitmap Copy(Bitmap source, PixelFormat format)`
- `public static Bitmap Copy(Bitmap source)`
- `public static Bitmap CreateAdjustedBitmap(Bitmap bitmap, BitmapAdjustment adjustment, Boolean alwaysClone)`
- `public static Bitmap CreateAdjustedBitmap(Bitmap bitmap, BitmapAdjustment adjustment, PixelFormat pixelFormat, Boolean alwaysClone)`
- `public static ColorMatrix CreateColorMatrix(Single blackLevel, Single whiteLevel, Single contrast, Single brightness, Single saturation, Color whitePointColor)`
- `public static Matrix CreateColorSaturationMatrix(Single sat)`
- `public static Matrix CreateColorScaleMatrix(Single scale, Single offset)`
- `public static Matrix CreateColorWhitePointMatrix(Color whitePoint)`
- `public static Bitmap CropTransparent(Bitmap bitmap, optional Boolean width, optional Boolean height, optional Byte alpha)`
- `public static Void EdgeDetectQuick(Bitmap bitmap, Rectangle clipRectangle)`
- `public static Void EdgeDetectQuick(Bitmap bitmap)`
- `public static Void EmbossLaplacian(Bitmap b, Rectangle clipRectangle)`
- `public static Void EmbossLaplacian(Bitmap b)`
- `public static Void GaussianBlur(Bitmap bitmap, Int32 weight)`
- `public static Void GaussianBlur(Bitmap bitmap)`
- `public static Void GaussianBlur(Bitmap bitmap, Rectangle clipRectangle)`
- `public static Void GaussianBlur(Bitmap bitmap, Rectangle clipRectangle, Int32 weight)`
- `public static Void GetBlackWhitePoint(Bitmap bitmap, out Single& bp, out Single& wp)`
- `public static Histogram GetHistogram(Bitmap bitmap)`
- `public static Histogram GetHistogram(Bitmap bitmap, Rectangle clipRectangle)`
- `public static Rectangle GetTransparentBounds(Bitmap bitmap, optional Byte alpha)`
- `public static Void Invert(Bitmap bitmap, Rectangle clipRectangle)`
- `public static Void Invert(Bitmap bitmap)`
- `public static Void MeanRemoval(Bitmap bitmap, Rectangle clipRectangle)`
- `public static Void MeanRemoval(Bitmap bitmap, Rectangle clipRectangle, Int32 weight)`
- `public static Void MeanRemoval(Bitmap bitmap)`
- `public static Void MeanRemoval(Bitmap bitmap, Int32 weight)`
- `public static Void Process(Bitmap bitmap, IEnumerable<ImageAction> processingStack)`
- `public static Bitmap ResizeBiliniearHQ(Bitmap srcImg, Int32 targetWidth, Int32 targetHeight, PixelFormat targetFormat)`
- `public static Bitmap ResizeFast(Bitmap source, Int32 newWidth, Int32 newHeight, PixelFormat format, ResizeFastInterpolation method)`
- `public static Bitmap ResizeGdi(Bitmap bitmap, Int32 width, Int32 height, PixelFormat pixelFormat, optional Boolean highQuality)`
- `public static Void Sharpen(Bitmap bitmap, Int32 a, Int32 b)`
- `public static Void Sharpen(Bitmap bitmap, Rectangle clipRectangle)`
- `public static Void Sharpen(Bitmap bitmap)`
- `public static Void Sharpen(Bitmap bitmap, Rectangle clipRectangle, Int32 a, Int32 b)`
- `public static Void Smooth(Bitmap bitmap)`
- `public static Void Smooth(Bitmap bitmap, Rectangle clipRectangle)`
- `public static Void Smooth(Bitmap bitmap, Rectangle clipRectangle, Int32 weight)`
- `public static Void Smooth(Bitmap bitmap, Int32 weight)`
- `public static Void ToGrayScale(Bitmap bitmap)`
- `public static Void ToGrayScale(Bitmap bitmap, Rectangle clipRectangle)`

<a id="t-imagepropertyidtags"></a>
### `ImagePropertyIDTags` - enum

**Values** (218):

- GpsVer, GpsLatitudeRef, GpsLatitude, GpsLongitudeRef, GpsLongitude, GpsAltitudeRef,
  GpsAltitude, GpsGpsTime, GpsGpsSatellites, GpsGpsStatus, GpsGpsMeasureMode, GpsGpsDop,
  GpsSpeedRef, GpsSpeed, GpsTrackRef, GpsTrack, GpsImgDirRef, GpsImgDir, GpsMapDatum,
  GpsDestLatRef, GpsDestLat, GpsDestLongRef, GpsDestLong, GpsDestBearRef, GpsDestBear,
  GpsDestDistRef, GpsDestDist, NewSubfileType, SubfileType, ImageWidth, ImageHeight,
  BitsPerSample, Compression, PhotometricInterp, ThreshHolding, CellWidth, CellHeight,
  FillOrder, DocumentName, ImageDescription, EquipMake, EquipModel, StripOffsets, Orientation,
  SamplesPerPixel, RowsPerStrip, StripBytesCount, MinSampleValue, MaxSampleValue, XResolution,
  YResolution, PlanarConfig, PageName, XPosition, YPosition, FreeOffset, FreeByteCounts,
  GrayResponseUnit, GrayResponseCurve, T4Option, T6Option, ResolutionUnit, PageNumber,
  TransferFuncition, SoftwareUsed, DateTime, Artist, HostComputer, Predictor, WhitePoint,
  PrimaryChromaticities, ColorMap, HalftoneHints, TileWidth, TileLength, TileOffset,
  TileByteCounts, InkSet, InkNames, NumberOfInks, DotRange, TargetPrinter, ExtraSamples,
  SampleFormat, SMinSampleValue, SMaxSampleValue, TransferRange, JPEGProc, JPEGInterFormat,
  JPEGInterLength, JPEGRestartInterval, JPEGLosslessPredictors, JPEGPointTransforms,
  JPEGQTables, JPEGDCTables, JPEGACTables, YCbCrCoefficients, YCbCrSubsampling,
  YCbCrPositioning, REFBlackWhite, Gamma, ICCProfileDescriptor, SRGBRenderingIntent,
  ImageTitle, ResolutionXUnit, ResolutionYUnit, ResolutionXLengthUnit, ResolutionYLengthUnit,
  PrintFlags, PrintFlagsVersion, PrintFlagsCrop, PrintFlagsBleedWidth,
  PrintFlagsBleedWidthScale, HalftoneLPI, HalftoneLPIUnit, HalftoneDegree, HalftoneShape,
  HalftoneMisc, HalftoneScreen, JPEGQuality, GridSize, ThumbnailFormat, ThumbnailWidth,
  ThumbnailHeight, ThumbnailColorDepth, ThumbnailPlanes, ThumbnailRawBytes, ThumbnailSize,
  ThumbnailCompressedSize, ColorTransferFunction, ThumbnailData, ThumbnailImageWidth,
  ThumbnailImageHeight, ThumbnailBitsPerSample, ThumbnailCompression,
  ThumbnailPhotometricInterp, ThumbnailImageDescription, ThumbnailEquipMake,
  ThumbnailEquipModel, ThumbnailStripOffsets, ThumbnailOrientation, ThumbnailSamplesPerPixel,
  ThumbnailRowsPerStrip, ThumbnailStripBytesCount, ThumbnailResolutionX, ThumbnailResolutionY,
  ThumbnailPlanarConfig, ThumbnailResolutionUnit, ThumbnailTransferFunction,
  ThumbnailSoftwareUsed, ThumbnailDateTime, ThumbnailArtist, ThumbnailWhitePoint,
  ThumbnailPrimaryChromaticities, ThumbnailYCbCrCoefficients, ThumbnailYCbCrSubsampling,
  ThumbnailYCbCrPositioning, ThumbnailRefBlackWhite, ThumbnailCopyRight, LuminanceTable,
  ChrominanceTable, FrameDelay, LoopCount, PixelUnit, PixelPerUnitX, PixelPerUnitY,
  PaletteHistogram, Copyright, ExifExposureTime, ExifFNumber, ExifIFD, ICCProfile,
  ExifExposureProg, ExifSpectralSense, GpsIFD, ExifISOSpeed, ExifOECF, ExifVer, ExifDTOrig,
  ExifDTDigitized, ExifCompConfig, ExifCompBPP, ExifShutterSpeed, ExifAperture, ExifBrightness,
  ExifExposureBias, ExifMaxAperture, ExifSubjectDist, ExifMeteringMode, ExifLightSource,
  ExifFlash, ExifFocalLength, ExifMakerNote, ExifUserComment, ExifDTSubsec, ExifDTOrigSS,
  ExifDTDigSS, FileExplorerTitle, FileExplorerComments, FileExplorerKeywords,
  FileExplorerSubject, ExifFPXVer, ExifColorSpace, ExifPixXDim, ExifPixYDim, ExifRelatedWav,
  ExifInterop, ExifFlashEnergy, ExifSpatialFR, ExifFocalXRes, ExifFocalYRes, ExifFocalResUnit,
  ExifSubjectLoc, ExifExposureIndex, ExifSensingMethod, ExifFileSource, ExifSceneType,
  ExifCfaPattern

<a id="t-imagepropertytypes"></a>
### `ImagePropertyTypes` - enum

**Values** (8):

- PropertyTagTypeByte, PropertyTagTypeASCII, PropertyTagTypeShort, PropertyTagTypeLong,
  PropertyTagTypeRational, PropertyTagTypeUndefined, PropertyTagTypeSLONG,
  PropertyTagTypeSRational

<a id="t-imagerotation"></a>
### `ImageRotation` - enum

**Values** (4):

- None, Rotate90, Rotate180, Rotate270

<a id="t-jpegfile"></a>
### `JpegFile` - class

- `public new JpegFile(Stream s)`
- `public new JpegFile(Byte[] data)`
- `public Int32 Height` (get)
- `public Boolean IsValid` (get)
- `public Size Size` (get)
- `public Int32 Width` (get)
- `public static Boolean GetImageSize(Stream s, out Size& size)`
- `public static Boolean RemoveExif(Stream inStream, Stream outStream)`

<a id="t-matrixutility"></a>
### `MatrixUtility` - static class

- `public static Matrix GetRotationMatrix(Size page, Int32 pageRotation)`
- `public static Matrix GetRotationMatrix(Point anchor, Int32 pageRotation)`

<a id="t-pathutility"></a>
### `PathUtility` - static class

- `public static GraphicsPath ConvertToPath(Rectangle bounds, Int32 roundedWidth, Int32 roundedHeight)`
- `public static GraphicsPath ConvertToPath(Rectangle bounds, Int32 roundedWidthTopLeft, Int32 roundedHeightTopLeft, Int32 roundedWidthTopRight, Int32 roundedHeightTopRight, Int32 roundedWidthBottomRight, Int32 roundedHeightBottomRight, Int32 roundedWidthBottomLeft, Int32 roundedHeightBottomLeft)`
- `public static GraphicsPath CreatePath(Int32 left, Int32 top, Int32 width, Int32 height, Int32 roundedWidthTopLeft, Int32 roundedHeightTopLeft, Int32 roundedWidthTopRight, Int32 roundedHeightTopRight, Int32 roundedWidthBottomRight, Int32 roundedHeightBottomRight, Int32 roundedWidthBottomLeft, Int32 roundedHeightBottomLeft)`
- `public static GraphicsPath GetArrowPath(Rectangle bounds, Boolean up)`

<a id="t-pdfimages"></a>
### `PdfImages` - class

- `public new PdfImages()`
- `public new PdfImages(String pdfFile, String tempPath)`
- `public new PdfImages(String pdfFile)`
- `public static String GhostscriptPath` (get/set)
- `public static Boolean IsGhostscriptAvailable` (get)
- `public Int32 PageCount` (get/set)
- `public String PdfFile` (get)
- `public String TempPath` (get/set)
- `public Void Close()`
- `public Bitmap GetPage(Int32 page, Int32 dpi)`
- `public Byte[] GetPageData(Int32 page, Int32 dpi)`
- `public Void Open(String pdfFile)`

<a id="t-pixeloperation"></a>
### `PixelOperation` - enum

**Values** (3):

- Add, Multiply, Replace

<a id="t-pointextensions"></a>
### `PointExtensions` - static class

- `public static Point Add(Point a, Int32 x, Int32 y)`
- `public static Point Add(Point a, Point b)`
- `public static PointF Add(PointF a, PointF b)`
- `public static Point Clip(Point pt, Rectangle clip)`
- `public static Int32 Distance(Point a, Point b)`
- `public static Single Distance(PointF a, PointF b)`
- `public static Rectangle GetBounds(IEnumerable<Point> points)`
- `public static Point Multiply(Point point, Int32 mx, Int32 my)`
- `public static PointF Multiply(PointF point, Single mx, Single my)`
- `public static Point Subtract(Point a, Point b)`
- `public static PointF Subtract(PointF a, PointF b)`

<a id="t-rectangleextensions"></a>
### `RectangleExtensions` - static class

- `public static Rectangle Add(Rectangle r, Int32 x, Int32 y)`
- `public static RectangleF Add(RectangleF r, Single x, Single y)`
- `public static RectangleF Align(RectangleF rectangle, RectangleF bounds, ContentAlignment alignment)`
- `public static Rectangle Align(Rectangle rectangle, Rectangle bounds, ContentAlignment alignment)`
- `public static RectangleF AlignHorizontal(RectangleF rectangle, Single offset, StringAlignment alignment)`
- `public static Rectangle AlignHorizontal(Rectangle rectangle, Int32 offset, StringAlignment alignment)`
- `public static Point BottomLeft(Rectangle rect)`
- `public static PointF BottomLeft(RectangleF rect)`
- `public static PointF BottomRight(RectangleF rect)`
- `public static Point BottomRight(Rectangle rect)`
- `public static RectangleF Center(RectangleF rectangle, RectangleF bounds)`
- `public static Rectangle Center(Rectangle rectangle, Rectangle bounds)`
- `public static RectangleF Create(PointF firstCorner, PointF secondCorner)`
- `public static Rectangle Create(Point center, Int32 radiusX, Int32 radiusY)`
- `public static Rectangle Create(Point firstCorner, Point secondCorner)`
- `public static Rectangle Fit(Rectangle rect, Rectangle fit, optional ScaleMode scaleMode)`
- `public static RectangleF Fit(RectangleF rect, RectangleF fit, optional ScaleMode scaleMode)`
- `public static IEnumerable<RectangleF> GetBorderRectangles(RectangleF rd, RectangleF rs, Rectangle ir)`
- `public static Point GetCenter(Rectangle rc)`
- `public static PointF GetCenter(RectangleF rc)`
- `public static Padding GetPadding(Rectangle inner, Size outerSize)`
- `public static Padding GetPadding(Rectangle inner, Rectangle outer)`
- `public static IEnumerable<RectangleF> GetSubRectangles(RectangleF rect, RectangleF sub, Boolean clip)`
- `public static RectangleF Grow(RectangleF rect, Single width, Single height)`
- `public static RectangleF Grow(RectangleF rect, Single n)`
- `public static Int32 IndexOfBestFit(IEnumerable<Rectangle> rectangles, Rectangle test)`
- `public static Boolean IsEmpty(Rectangle rc)`
- `public static Rectangle Pad(Rectangle rc, Padding margin)`
- `public static Rectangle Pad(Rectangle rc, Int32 left, Int32 top, optional Int32 right, optional Int32 bottom)`
- `public static RectangleF Pad(RectangleF rc, Int32 all)`
- `public static RectangleF Pad(RectangleF rc, Padding margin)`
- `public static Rectangle Pad(Rectangle rc, Int32 all)`
- `public static Rectangle Rotate(Rectangle rectangle, Matrix rotationMatrix)`
- `public static Rectangle Rotate(Rectangle rectangle, ImageRotation rotation)`
- `public static Rectangle Rotate(Rectangle rectangle, Int32 angle)`
- `public static Rectangle Round(RectangleF rect)`
- `public static Rectangle Scale(Rectangle rect, Single scaleX, Single scaleY)`
- `public static Rectangle Scale(Rectangle rect, Single scale)`
- `public static RectangleF Scale(RectangleF rect, Single scaleX, Single scaleY)`
- `public static RectangleF Scale(RectangleF rect, Single scale)`
- `public static Rectangle Subtract(Rectangle a, Rectangle b)`
- `public static PointF[] ToLineStrip(RectangleF rect)`
- `public static PointF TopLeft(RectangleF rect)`
- `public static Point TopLeft(Rectangle rect)`
- `public static Point[] ToPoints(Rectangle rect)`
- `public static PointF[] ToPoints(RectangleF rect)`
- `public static Point TopRight(Rectangle rect)`
- `public static PointF TopRight(RectangleF rect)`
- `public static RectangleF ToRectangle(IEnumerable<PointF> points)`
- `public static Rectangle ToRectangle(IEnumerable<Point> points)`
- `public static RectangleF Union(RectangleF a, RectangleF b)`
- `public static Rectangle Union(Rectangle a, Rectangle b)`

<a id="t-rectanglescalemode"></a>
### `RectangleScaleMode` - enum

**Values** (3):

- None, Center, OnlyShrink

<a id="t-resizefastinterpolation"></a>
### `ResizeFastInterpolation` - enum

**Values** (3):

- NearestNeighbor, Bilinear, Bicubic

<a id="t-scalemode"></a>
### `ScaleMode` - enum

**Values** (6):

- None, FitWidth, FitHeight, FitAll, Fill, Center

<a id="t-simpletextrenderer"></a>
### `SimpleTextRenderer` - static class

- `public static Rectangle DrawText(Graphics gr, IEnumerable<TextLine> textLines, Rectangle rect, optional Int32 offset)`
- `public static Rectangle MeasureText(Graphics gr, IEnumerable<TextLine> textLines, Rectangle rect)`

<a id="t-sizeextensions"></a>
### `SizeExtensions` - static class

- `public static Rectangle Align(Size size, Rectangle bounds, ContentAlignment alignment)`
- `public static Single GetScale(Size size, Size targetSize, optional ScaleMode scaleMode, optional Boolean allowOversize)`
- `public static Single GetScale(SizeF size, SizeF targetSize, optional ScaleMode scaleMode, optional Boolean allowOverSize)`
- `public static Boolean IsEmpty(SizeF size)`
- `public static Boolean IsEmpty(Size size)`
- `public static Size Rotate(Size size, ImageRotation rotation)`
- `public static Size Scale(Size size, Single scale)`
- `public static Size Scale(Size size, Single scaleX, Single scaleY)`
- `public static Rectangle ToRectangle(Size size, Rectangle targetBounds, optional RectangleScaleMode mode)`
- `public static Rectangle ToRectangle(Size size)`
- `public static Rectangle ToRectangle(Size size, Size targetSize, optional RectangleScaleMode mode)`
- `public static RectangleF ToRectangle(SizeF size)`
- `public static RectangleF ToRectangle(SizeF size, SizeF targetSize, optional RectangleScaleMode mode)`
- `public static RectangleF ToRectangle(SizeF size, RectangleF targetBounds, optional RectangleScaleMode mode)`

<a id="t-textline"></a>
### `TextLine` - class : DisposableObject

- `public new TextLine(String text, Font font, Color foreColor, StringFormat format, optional Int32 beforeSpacing, optional Int32 afterSpacing)`
- `public new TextLine(String text, Font font, Color foreColor, optional StringFormatFlags options, optional StringAlignment alignment, optional Int32 beforeSpacing, optional Int32 afterSpacing)`
- `public new TextLine(Int32 spacing)`
- `public Int32 AfterSpacing` (get/set)
- `public Int32 BeforeSpacing` (get/set)
- `public Font Font` (get/set)
- `public Boolean FontOwned` (get/set)
- `public Color ForeColor` (get/set)
- `public StringFormat Format` (get/set)
- `public Boolean ScrollStart` (get/set)
- `public Boolean Separator` (get/set)
- `public String Text` (get/set)
- `protected virtual Void Dispose(Boolean disposing)`

---

[Back to the menu](../README.md)
