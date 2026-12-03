[API menu](../README.md) | `ComicRack.Engine`

# `cYo.Projects.ComicRack.Engine.Drawing`

- Types: 12 of 12 in the namespace

<a id="t-comicbox3d"></a>
### `ComicBox3D` - class

- `public new ComicBox3D()`
- `public static Bitmap Create(Bitmap cover, Bitmap coverBack, Size size, Single thickness, Single distance, Single rx, Single ry, Single rz, optional ComicBox3DOptions options)`
- `public static Bitmap CreateDefaultBook(Bitmap cover, Bitmap coverBack, Size size, Int32 pages, optional ComicBox3DOptions options)`

<a id="t-comicbox3doptions"></a>
### `ComicBox3DOptions` - enum

**Values** (6):

- Trim, Filter, SimpleShadow, Wireless, SplitDoublePages, Default

<a id="t-comictextbuilder"></a>
### `ComicTextBuilder` - static class

- `public static IEnumerable<TextLine> GetTextBlocks(ComicBook comicBook, Font font, Color foreColor, ComicTextElements flags)`
- `public static IEnumerable<TextLine> GetTextBlocks(ComicPageInfo cpi, Int32 page, Font font, Color foreColor, ComicTextElements flags)`

<a id="t-comictextelements"></a>
### `ComicTextElements` - enum

**Values** (33):

- None, Caption, CaptionWithoutTitle, AlternateCaption, Title, ArtistInfo, Summary, FileSize,
  Opened, FileName, FileFormat, DefaultComic, LinkedElements, DefaultFileComic, Added,
  PublisherAndImprint, AgeRating, Genre, CharactersAndTeams, Locations, Notes,
  PurchaseInformation, StorageInfoformation, CollectionStatus, ScanInformation, Released,
  AllComic, StackTitle, StackBookCount, StackBooksOpened, DefaultStack, DefaultPage,
  NoEmptyDates

<a id="t-pagerendering"></a>
### `PageRendering` - static class

- `public static Bitmap CreatePageBow(Size size, Single angle)`

<a id="t-ratingrenderer"></a>
### `RatingRenderer` - class

- `public new RatingRenderer(Image image, Rectangle bounds, optional Int32 count, optional Boolean vertical)`
- `public Rectangle Bounds` (get/set)
- `public Boolean Fast` (get/set)
- `public Int32 Height` (get/set)
- `public Int32 MaximumRating` (get/set)
- `public Image RatingImage` (get/set)
- `public RectangleScaleMode RatingScaleMode` (get/set)
- `public Color RatingTextColor` (get/set)
- `public Boolean VerticalAlignment` (get/set)
- `public Int32 Width` (get/set)
- `public Int32 X` (get/set)
- `public Int32 Y` (get/set)
- `public RectangleF DrawRatingStrip(Graphics gr, Single rating, optional Single alpha1, optional Single alpha2)`
- `public RectangleF DrawRatingTag(Graphics gr, Single rating, optional Int32 ratingDigits)`
- `public Single GetRatingFromStrip(Point pt)`
- `public SizeF GetRenderSize()`

<a id="t-thumbiconrenderer"></a>
### `ThumbIconRenderer` - class : ViewItemRenderer

- `public new ThumbIconRenderer(Image image, ThumbnailDrawingOptions flags)`
- `public Int32 TextHeight` (get/set)
- `public Rectangle Draw(Graphics graphics, Rectangle bounds)`

<a id="t-thumbnaildrawingoptions"></a>
### `ThumbnailDrawingOptions` - enum

**Values** (23):

- None, EnableShadow, EnableBorder, EnableRating, EnableVerticalBookmarks,
  EnableHorizontalBookmarks, EnablePageNumber, EnableBackImage, EnableBackground, EnableStates,
  KeepAspect, EnableBowShadow, DefaultWithoutBackground, Default, DisableMissingThumbnail,
  FastMode, NoOpaqueCover, Selected, Hot, Focused, Stacked, Bookmarked, AspectFill

<a id="t-thumbnailratingmode"></a>
### `ThumbnailRatingMode` - enum

**Values** (3):

- Tags, StarsOverlay, StarsBelow

<a id="t-thumbrenderer"></a>
### `ThumbRenderer` - class

- `public new ThumbRenderer()`
- `public new ThumbRenderer(Image image, ThumbnailDrawingOptions flags)`
- `public Boolean BackgroundEnabled` (get)
- `public Image BackImage` (get/set)
- `public Boolean BackImageEnabled` (get)
- `public Color[] BookmarkColors` (get/set)
- `public Boolean Bookmarked` (get/set)
- `public Boolean BookmarkPercentMode` (get/set)
- `public Int32[] Bookmarks` (get/set)
- `public Boolean BorderEnabled` (get)
- `public Boolean BowShadowEnabled` (get)
- `public Int32 ComicCount` (get/set)
- `public Boolean FastModeEnabled` (get)
- `public Boolean FillAspect` (get)
- `public Boolean Focused` (get)
- `public Boolean HasStateOverlay` (get)
- `public Boolean HasTagRatingOverlay` (get)
- `public Boolean HorizontalBookmarksEnabled` (get)
- `public Boolean Hot` (get)
- `public Image Image` (get/set)
- `public Single ImageOpacity` (get/set)
- `public Boolean KeepAspect` (get)
- `public Color MissingBackColor` (get/set)
- `public Boolean MissingThumbnailDisabled` (get)
- `public ThumbnailDrawingOptions Options` (get/set)
- `public Int32 PageCount` (get/set)
- `public Int32 PageNumber` (get/set)
- `public ContentAlignment PageNumberAlignment` (get/set)
- `public Boolean PageNumberEnabled` (get)
- `public Single Rating1` (get/set)
- `public Single Rating2` (get/set)
- `public Boolean RatingEnabled` (get/set)
- `public Image RatingImage1` (get/set)
- `public Image RatingImage2` (get/set)
- `public ThumbnailRatingMode RatingMode` (get/set)
- `public RatingRenderer RatingStripRenderer` (get)
- `public Boolean Selected` (get)
- `public StyledRenderer.AlphaStyle SelectionAlphaState` (get)
- `public Color SelectionBackColor` (get/set)
- `public Boolean ShadowEnabled` (get)
- `public List<Image> StateImages` (get)
- `public Single StateOverlap` (get/set)
- `public Boolean StatesEnabled` (get/set)
- `public Image TagRatingImage1` (get/set)
- `public Image TagRatingImage2` (get/set)
- `public Rectangle ThumbnailBounds` (get)
- `public Boolean VerticalBookmarksEnabled` (get)
- `public static Color[] DefaultBookmarkColors` (field)
- `public static Bitmap[] DefaultNewPagesImages` (field)
- `public static Image DefaultPageCurlImage` (field)
- `public static Image DefaultPageCurlShadowImage` (field)
- `public static Bitmap DefaultRatingImage1` (field)
- `public static Bitmap DefaultRatingImage2` (field)
- `public static Single DefaultStateOverlap` (field)
- `public static Bitmap DefaultTagRatingImage1` (field)
- `public static Bitmap DefaultTagRatingImage2` (field)
- `public static Single DefaultThumbnailAspect` (field)
- `public Void DrawBookmarks(Graphics graphics, Rectangle thumbnailBounds)`
- `public static Int32 DrawImageList(Graphics graphics, IEnumerable<Image> images, Rectangle bounds, ContentAlignment alignment, optional Single overlapPercent, optional Boolean allowOversize)`
- `public static Void DrawMissingThumbnail(Graphics graphics, Rectangle bounds, Color backColor)`
- `public static Void DrawPageCurlOverlay(Graphics graphics, Image uncoveredImage, Rectangle rc, optional Single width)`
- `public static Void DrawPageCurlOverlay(Graphics graphics, Image uncoveredImage, Image pageCurl, Image pageCurlShadow, Rectangle rc, Single width, Color pageCurlColor)`
- `public Void DrawPageNumber(Graphics graphics, Rectangle thumbnailBounds, ContentAlignment align)`
- `public Void DrawPageNumber(Graphics graphics, Rectangle thumbnailBounds)`
- `public Int32 DrawRating(Graphics graphics, Rectangle thumbnailBounds, optional Int32 height)`
- `public static Void DrawRatingStrip(Graphics graphics, Rectangle thumbnailBounds, Image image, Single rating, PointF offset, optional Int32 height)`
- `public Int32 DrawStateImage(Graphics graphics, Rectangle thumbnailBounds)`
- `public static Int32 DrawTagRating(Graphics graphics, Rectangle thumbnailBounds, Image image, Single rating, optional Int32 height)`
- `public static Rectangle DrawThumbnail(Graphics graphics, Image image, Rectangle bounds, ThumbnailDrawingOptions flags, ComicBook comicBook, optional Single opacity)`
- `public Rectangle DrawThumbnail(Graphics graphics, Rectangle thumbnailBounds)`
- `public Void DrawThumbnailOverlays(Graphics graphics, Rectangle thumbnailBounds)`
- `public static Bitmap GetNewPageStatusImage(Int32 newPages)`
- `public static Int32 GetOverlaysHeight(Rectangle thumbnailBounds)`
- `public static Size GetSafeScaledImageSize(Image image, Size canvasSize)`
- `public static Size GetSafeScaledImageSize(Image image, Size canvasSize, Single defaultAspect)`
- `public static Size GetSafeScaledImageSize(Size imageSize, Size canvasSize)`
- `public static Size GetSafeScaledImageSize(Size imageSize, Size canvasSize, Single defaultAspect)`
- `public static Int32 GetTagHeight(Rectangle thumbnailBounds)`

<a id="t-thumbtilerenderer"></a>
### `ThumbTileRenderer` - class : ViewItemRenderer

- `public new ThumbTileRenderer(Image image, ThumbnailDrawingOptions flags)`
- `public Font Font` (get/set)
- `public IEnumerable<Image> Icons` (get/set)
- `public Int32 ScrollOffset` (get/set)
- `public Boolean ThreeD` (get/set)
- `public Void DrawBackground(Graphics graphics, Rectangle tileBounds)`
- `public static Void DrawTile(Graphics graphics, Rectangle bounds, Image image, ComicBook comicBook, Int32 page, Font font, Color foreColor, Color backColor, ThumbnailDrawingOptions options, ComicTextElements elements, Boolean threeD, optional IEnumerable<Image> icons)`
- `public static Void DrawTile(Graphics graphics, Rectangle bounds, Image image, ComicBook comicBook, Font font, Color foreColor, Color backColor, ThumbnailDrawingOptions options, ComicTextElements elements, Boolean threeD, optional IEnumerable<Image> icons)`
- `public Void DrawTile(Graphics graphics, Rectangle tileBounds)`

<a id="t-viewitemrenderer"></a>
### `ViewItemRenderer` - abstract class : ThumbRenderer

- `protected new ViewItemRenderer()`
- `public Color BackColor` (get/set)
- `public Size Border` (get/set)
- `public Color ForeColor` (get/set)
- `public List<TextLine> TextLines` (get)
- `public Void DisposeTextLines()`

---

[Back to the menu](../README.md)
