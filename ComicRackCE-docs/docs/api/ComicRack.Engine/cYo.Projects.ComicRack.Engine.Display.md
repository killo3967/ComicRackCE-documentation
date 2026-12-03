[API menu](../README.md) | `ComicRack.Engine`

# `cYo.Projects.ComicRack.Engine.Display`

- Types: 17 of 17 in the namespace

<a id="t-browseeventargs"></a>
### `BrowseEventArgs` - class : EventArgs

- `public new BrowseEventArgs(PageSeekOrigin origin, Int32 offset)`
- `public Int32 Offset` (get)
- `public PageSeekOrigin SeekOrigin` (get)

<a id="t-comicdisplay"></a>
### `ComicDisplay` - class : DisposableObject (implements IComicDisplay, IComicDisplayConfig, IEditBookmark, IGetBookList, IRefreshDisplay, IEditPage)

- `public new ComicDisplay(IComicDisplay display)`
- `public Boolean AutoHideCursor` (get/set)
- `public Boolean AutoHideMagnifier` (get/set)
- `public Boolean AutoMagnifier` (get/set)
- `public Boolean AutoScrolling` (get/set)
- `public Color BackColor` (get/set)
- `public ImageLayout BackgroundImageLayout` (get/set)
- `public String BackgroundTexture` (get/set)
- `public Boolean BlendWhilePaging` (get/set)
- `public ComicBookNavigator Book` (get/set)
- `public String Bookmark` (get/set)
- `public String BookmarkProposal` (get)
- `public Boolean CanBookmark` (get)
- `public ImageRotation CurrentImageRotation` (get)
- `public Int32 CurrentMousePage` (get)
- `public Int32 CurrentPage` (get)
- `public Boolean DisplayChangeAnimation` (get/set)
- `public Single DoublePageOverlap` (get/set)
- `public Boolean FlowingMouseScrolling` (get/set)
- `public Boolean FullScreen` (get/set)
- `public Boolean HardwareFiltering` (get/set)
- `public Boolean HideCursorFullScreen` (get/set)
- `public Boolean ImageAutoRotate` (get/set)
- `public ImageBackgroundMode ImageBackgroundMode` (get/set)
- `public ImageDisplayOptions ImageDisplayOptions` (get/set)
- `public ImageFitMode ImageFitMode` (get/set)
- `public Boolean ImageFitOnlyIfOversized` (get/set)
- `public Int32 ImagePartCount` (get)
- `public ImageRotation ImageRotation` (get/set)
- `public Size ImageSize` (get)
- `public ImagePartInfo ImageVisiblePart` (get/set)
- `public Single ImageZoom` (get/set)
- `public Single InfoOverlayScaling` (get/set)
- `public Boolean IsDoubleImage` (get)
- `public Boolean IsHardwareRenderer` (get)
- `public Boolean IsMovementFlipped` (get)
- `public Boolean IsValid` (get)
- `public KeyboardShortcuts KeyboardMap` (get/set)
- `public Boolean LeftRightMovementReversed` (get/set)
- `public Single MagnifierOpacity` (get/set)
- `public Size MagnifierSize` (get/set)
- `public MagnifierStyle MagnifierStyle` (get/set)
- `public Boolean MagnifierVisible` (get/set)
- `public Single MagnifierZoom` (get/set)
- `public Boolean MouseClickEnabled` (get/set)
- `public Single MouseWheelSpeed` (get/set)
- `public Boolean NavigationOverlayVisible` (get/set)
- `public ComicPageType PageFilter` (get/set)
- `public PageLayoutMode PageLayout` (get/set)
- `public Boolean PageMargin` (get/set)
- `public Single PageMarginPercentWidth` (get/set)
- `public IPagePool PagePool` (get/set)
- `public PageTransitionEffect PageTransitionEffect` (get/set)
- `public Int64 PageWallTicks` (get/set)
- `public String PaperTexture` (get/set)
- `public ImageLayout PaperTextureLayout` (get/set)
- `public Single PaperTextureStrength` (get/set)
- `public Boolean RealisticPages` (get/set)
- `public Boolean ResetZoomOnPageChange` (get/set)
- `public Boolean RightToLeftReading` (get/set)
- `public RightToLeftReadingMode RightToLeftReadingMode` (get/set)
- `public Boolean ScrollingDoesBrowse` (get/set)
- `public Boolean ShouldPagingBlend` (get)
- `public Boolean SmoothScrolling` (get/set)
- `public Boolean SoftwareFiltering` (get/set)
- `public Boolean SupressContextMenu` (get/set)
- `public IThumbnailPool ThumbnailPool` (get/set)
- `public Boolean TwoPageDisplay` (get)
- `public Boolean TwoPageNavigation` (get/set)
- `public InfoOverlays VisibleInfoOverlays` (get/set)
- `public Boolean ZoomInOutOnPageChange` (get/set)
- `public static Int32 AnimationTime` (field)
- `public static Int32 DefaultPageWallTicks` (field)
- `public virtual Void Animate(Action<Single> animate, Int32 time)`
- `public virtual Void Animate(Object a, Object b, Int32 time)`
- `public Void Animate(Action m, Int32 time)`
- `public Void Animate(Action<Single> action)`
- `public Void Animate(Action m)`
- `public Void CopyPageToClipboard()`
- `public virtual Bitmap CreatePageImage()`
- `public Void DisplayFirstPage()`
- `public Void DisplayLastPage()`
- `public Void DisplayLastPageRead()`
- `public Void DisplayNextBookmarkedPage()`
- `public Void DisplayNextPage(ComicDisplay.PagingMode mode)`
- `public Void DisplayNextPageOrPart(optional Boolean forceNewPage)`
- `public virtual Void DisplayOpenMessage()`
- `public virtual Boolean DisplayPart(PartPageToDisplay ptd)`
- `public Void DisplayPreviousBookmarkedPage()`
- `public Void DisplayPreviousPage(ComicDisplay.PagingMode mode)`
- `public Void DisplayPreviousPageOrPart(optional Boolean forceNewPage)`
- `protected virtual Void Dispose(Boolean disposing)`
- `public Boolean Focus()`
- `public virtual IEnumerable<ComicBook> GetBookList(ComicBookFilterType cbft)`
- `public Boolean GetInfoOverays(InfoOverlays overlays)`
- `public virtual Object GetState()`
- `public Void GoToPage(Int32 page)`
- `public Boolean IsPageFitAll()`
- `public Boolean IsPageFitBest()`
- `public Boolean IsPageFitHeight()`
- `public Boolean IsPageFitWidth()`
- `public Boolean IsPageFitWidthAdaptive()`
- `public virtual Boolean MovePart(Point offset)`
- `public virtual Void MovePartDown(Single percent)`
- `protected virtual Void OnFirstPageReached()`
- `protected virtual Void OnFullScreenChanged()`
- `protected virtual Void OnLastPageReached()`
- `public virtual Void RefreshDisplay()`
- `public Void ScrollDown(Single lines)`
- `public Void ScrollDown()`
- `public Void ScrollLeft()`
- `public Void ScrollLeft(Single lines)`
- `public Void ScrollRight()`
- `public Void ScrollRight(Single lines)`
- `public Void ScrollUp(Single lines)`
- `public Void ScrollUp()`
- `public Void SetInfoOverlays(InfoOverlays overlays, Boolean enable)`
- `public Void SetPageBestFit()`
- `public Void SetPageFitAll()`
- `public Void SetPageFitHeight()`
- `public Void SetPageFitWidth()`
- `public Void SetPageFitWidthAdaptive()`
- `public Void SetPageOriginal()`
- `public virtual Boolean SetRenderer(Boolean hardware)`
- `public Void ToggleFitOnlyIfOversized()`
- `public Void ToggleFullScreen()`
- `public Void ToggleMagnifier()`
- `public Void ToggleNavigationOverlay()`
- `public Void TogglePageFit()`
- `public Void TogglePageLayout()`
- `public Void ToogleRealisticPages()`
- `public virtual Void ZoomTo(Point location, Single zoom)`

<a id="t-pagingmode"></a>
### `ComicDisplay.PagingMode` - enum

**Values** (3):

- None, Double, Walled

<a id="t-comicdisplayextensions"></a>
### `ComicDisplayExtensions` - static class

- `public static Bitmap CreateThumbnail(IComicDisplay display, Size size)`
- `public static Bitmap CreateThumbnail(IComicDisplay display)`

<a id="t-gestureeventargs"></a>
### `GestureEventArgs` - class : EventArgs

- `public new GestureEventArgs(GestureType gesture)`
- `public ContentAlignment Area` (get/set)
- `public Rectangle AreaBounds` (get/set)
- `public Boolean Double` (get/set)
- `public GestureType Gesture` (get)
- `public Boolean Handled` (get/set)
- `public Boolean IsTouch` (get/set)
- `public Point Location` (get/set)
- `public MouseButtons MouseButton` (get/set)

<a id="t-gesturetype"></a>
### `GestureType` - enum

**Values** (7):

- None, Click, Touch, TwoFingerTap, PressAndTap, FlickLeft, FlickRight

<a id="t-icomicdisplay"></a>
### `IComicDisplay` - interface (implements IComicDisplayConfig)

- `public ComicBookNavigator Book` (get/set)
- `public ImageRotation CurrentImageRotation` (get)
- `public Int32 CurrentMousePage` (get)
- `public Int32 CurrentPage` (get)
- `public Int32 ImagePartCount` (get)
- `public Size ImageSize` (get)
- `public ImagePartInfo ImageVisiblePart` (get/set)
- `public Boolean IsDoubleImage` (get)
- `public Boolean IsHardwareRenderer` (get)
- `public Boolean IsMovementFlipped` (get)
- `public Boolean IsValid` (get)
- `public Boolean NavigationOverlayVisible` (get/set)
- `public IPagePool PagePool` (get/set)
- `public Boolean ShouldPagingBlend` (get)
- `public IThumbnailPool ThumbnailPool` (get/set)
- `public abstract Void Animate(Object a, Object b, Int32 time)`
- `public abstract Void Animate(Action<Single> animate, Int32 time)`
- `public abstract Bitmap CreatePageImage()`
- `public abstract Void DisplayOpenMessage()`
- `public abstract Boolean DisplayPart(PartPageToDisplay ptd)`
- `public abstract Object GetState()`
- `public abstract Boolean MovePart(Point offset)`
- `public abstract Void MovePartDown(Single percent)`
- `public abstract Boolean SetRenderer(Boolean hardware)`
- `public abstract Void ZoomTo(Point location, Single zoom)`

<a id="t-icomicdisplayconfig"></a>
### `IComicDisplayConfig` - interface

- `public Boolean AutoHideCursor` (get/set)
- `public Boolean AutoHideMagnifier` (get/set)
- `public Boolean AutoMagnifier` (get/set)
- `public Color BackColor` (get/set)
- `public ImageLayout BackgroundImageLayout` (get/set)
- `public String BackgroundTexture` (get/set)
- `public Boolean BlendWhilePaging` (get/set)
- `public Boolean DisplayChangeAnimation` (get/set)
- `public Single DoublePageOverlap` (get/set)
- `public Boolean FlowingMouseScrolling` (get/set)
- `public Boolean HardwareFiltering` (get/set)
- `public Boolean ImageAutoRotate` (get/set)
- `public ImageBackgroundMode ImageBackgroundMode` (get/set)
- `public ImageDisplayOptions ImageDisplayOptions` (get/set)
- `public ImageFitMode ImageFitMode` (get/set)
- `public Boolean ImageFitOnlyIfOversized` (get/set)
- `public ImageRotation ImageRotation` (get/set)
- `public Single ImageZoom` (get/set)
- `public Single InfoOverlayScaling` (get/set)
- `public Boolean LeftRightMovementReversed` (get/set)
- `public Single MagnifierOpacity` (get/set)
- `public Size MagnifierSize` (get/set)
- `public MagnifierStyle MagnifierStyle` (get/set)
- `public Boolean MagnifierVisible` (get/set)
- `public Single MagnifierZoom` (get/set)
- `public PageLayoutMode PageLayout` (get/set)
- `public Boolean PageMargin` (get/set)
- `public Single PageMarginPercentWidth` (get/set)
- `public PageTransitionEffect PageTransitionEffect` (get/set)
- `public String PaperTexture` (get/set)
- `public ImageLayout PaperTextureLayout` (get/set)
- `public Single PaperTextureStrength` (get/set)
- `public Boolean RealisticPages` (get/set)
- `public Boolean RightToLeftReading` (get/set)
- `public RightToLeftReadingMode RightToLeftReadingMode` (get/set)
- `public Boolean SmoothScrolling` (get/set)
- `public Boolean SoftwareFiltering` (get/set)
- `public Boolean TwoPageNavigation` (get/set)
- `public InfoOverlays VisibleInfoOverlays` (get/set)

<a id="t-imagebackgroundmode"></a>
### `ImageBackgroundMode` - enum

**Values** (4):

- Auto, Color, Default, Texture

<a id="t-imagedisplayoptions"></a>
### `ImageDisplayOptions` - enum

**Values** (4):

- None, HighQuality, Default, AnamorphicScaling

<a id="t-imagefitmode"></a>
### `ImageFitMode` - enum

**Values** (6):

- Original, Fit, FitWidth, FitWidthAdaptive, FitHeight, BestFit

<a id="t-infooverlays"></a>
### `InfoOverlays` - enum

**Values** (7):

- None, PartInfo, CurrentPage, LoadPage, PageBrowser, PageBrowserOnTop, CurrentPageShowsName

<a id="t-magnifierstyle"></a>
### `MagnifierStyle` - enum

**Values** (2):

- Glass, Simple

<a id="t-pagelayoutmode"></a>
### `PageLayoutMode` - enum

**Values** (4):

- Single, Double, DoubleAdaptive, Continuous

<a id="t-pagetransitioneffect"></a>
### `PageTransitionEffect` - enum

**Values** (5):

- None, Fade, LeftRight, TopDown, Paging

<a id="t-partpagetodisplay"></a>
### `PartPageToDisplay` - enum

**Values** (4):

- First, Previous, Next, Last

<a id="t-righttoleftreadingmode"></a>
### `RightToLeftReadingMode` - enum

**Values** (2):

- FlipParts, FlipPages

---

[Back to the menu](../README.md)
