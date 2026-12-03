[API menu](../README.md) | `ComicRack.Engine.Display.Forms`

# `cYo.Projects.ComicRack.Engine.Display.Forms`

- Types: 16 of 16 in the namespace

<a id="t-comicdisplaycontrol"></a>
### `ComicDisplayControl` - class : ImageDisplayControl (implements IMouseHWheel, IPanableControl, IComicDisplay, IComicDisplayConfig)

- `public new ComicDisplayControl()`
- `public Boolean AutoHideMagnifier` (get/set)
- `public Boolean AutoMagnifier` (get/set)
- `public Color BlankPageColor` (get)
- `public ComicDisplayControl.BlendAnimationHandler Blender` (get/set)
- `public Boolean BlendWhilePaging` (get/set)
- `public Boolean BlindOut` (get/set)
- `public Color BlindOutColor` (get/set)
- `public ComicBookNavigator Book` (get/set)
- `public Int32 CurrentMousePage` (get)
- `public Int32 CurrentPage` (get/set)
- `public Boolean DisableBlending` (get/set)
- `public Int32 DisplayHash` (get)
- `public Single DoublePageOverlap` (get/set)
- `public Single InfoOverlayScaling` (get/set)
- `public Boolean IsDoubleImage` (get)
- `public Boolean IsFlipped` (get)
- `public Boolean IsMovementFlipped` (get)
- `public Boolean IsValid` (get)
- `public Boolean LeftRightMovementReversed` (get/set)
- `public Single MagnifierOpacity` (get/set)
- `public Size MagnifierSize` (get/set)
- `public MagnifierStyle MagnifierStyle` (get/set)
- `public Boolean MagnifierVisible` (get/set)
- `public Single MagnifierZoom` (get/set)
- `protected Boolean MouseHandled` (get)
- `public Boolean NavigationOverlayVisible` (get/set)
- `protected Int32 NextPage` (get)
- `public PageLayoutMode PageLayout` (get/set)
- `public IPagePool PagePool` (get/set)
- `public Int32 PageScrollingTime` (get/set)
- `public PageTransitionEffect PageTransitionEffect` (get/set)
- `public String PaperTexture` (get/set)
- `public Bitmap PaperTextureBitmap` (get/set)
- `public ImageLayout PaperTextureLayout` (get/set)
- `public Single PaperTextureStrength` (get/set)
- `public Boolean PreCache` (get/set)
- `public Boolean RealisticPages` (get/set)
- `public Boolean ShouldPagingBlend` (get)
- `public Boolean ShowStatusMessage` (get/set)
- `public Boolean SoftwareFiltering` (get/set)
- `public IThumbnailPool ThumbnailPool` (get/set)
- `public Boolean TwoPageDisplay` (get)
- `public InfoOverlays VisibleInfoOverlays` (get/set)
- `public static Int32 DefaultFadeTime` (field)
- `public static Cursor EmptyCursor` readonly (field)
- `protected virtual Point AdjustPanOffset(Point offset)`
- `public Void BlendAnimation(Int32 oldPage, ImageDisplayControl.DisplayOutputConfig oldConfig, ComicDisplayControl.BlendAnimationHandler blender, optional ComicDisplayControl.BlendAnimationMode mode)`
- `public Void BlendAnimation(Int32 oldPage, ImageDisplayControl.DisplayOutputConfig oldConfig)`
- `public virtual Bitmap CreatePageImage()`
- `public virtual Void DisplayOpenMessage()`
- `protected virtual Void Dispose(Boolean disposing)`
- `protected virtual Void DrawImage(IBitmapRenderer gr, Rectangle destination, Rectangle source, Boolean clipToDestination)`
- `public Void FadeInBlending(IBitmapRenderer hr, Int32 oldPage, ImageDisplayControl.DisplayOutput oldOut, ImageDisplayControl.DisplayOutput display, Single percent)`
- `protected virtual Color GetAutoBackgroundColor()`
- `protected virtual ImageDisplayControl.DisplayOutputConfig GetEffectiveDisplayConfig(ImageDisplayControl.DisplayOutputConfig config)`
- `public IItemLock<PageImage> GetImage(Int32 page, optional Boolean withCaching)`
- `protected virtual Size GetImageSize()`
- `protected virtual Boolean IsImageValid()`
- `protected virtual Boolean IsInputKey(Keys keyData)`
- `protected virtual Boolean IsMouseOk(Point point)`
- `protected virtual Void OnBookChanged()`
- `protected virtual Void OnBrowse(BrowseEventArgs e)`
- `protected virtual Void OnDisplayChanged()`
- `protected virtual Void OnDoubleClick(EventArgs e)`
- `protected virtual Void OnDrawnPageCountChanged()`
- `protected virtual Void OnGestureStart()`
- `protected virtual Void OnImageDisplayOptionsChanged()`
- `protected virtual Void OnMouseDown(MouseEventArgs e)`
- `protected virtual Void OnMouseLeave(EventArgs e)`
- `protected virtual Void OnMouseMove(MouseEventArgs e)`
- `protected virtual Void OnMouseUp(MouseEventArgs e)`
- `protected virtual Void OnPageChange(BookPageEventArgs e)`
- `protected virtual Void OnPageChanged(BookPageEventArgs e)`
- `protected virtual Void OnPageDisplayModeChanged()`
- `protected virtual Void OnPan()`
- `protected virtual Void OnPanStart()`
- `protected virtual Void OnReadingModeChanged()`
- `protected virtual Void OnRenderImageOverlay(ImageDisplayControl.RenderEventArgs e)`
- `protected virtual Void OnResize(EventArgs e)`
- `protected virtual Void OnVisibleInfoOverlaysChanged()`
- `protected virtual Void OnVisiblePartChanged()`
- `public Void PageBackward(IBitmapRenderer hr, Int32 oldPage, ImageDisplayControl.DisplayOutput oldOut, ImageDisplayControl.DisplayOutput display, Single percent)`
- `public Void PageForward(IBitmapRenderer hr, Int32 oldPage, ImageDisplayControl.DisplayOutput oldOut, ImageDisplayControl.DisplayOutput display, Single percent)`
- `protected virtual Void RenderImageEffect(IBitmapRenderer bitmapRenderer, ImageDisplayControl.DisplayOutput display)`
- `public Void ScrollToBottomBlending(IBitmapRenderer hr, Int32 oldPage, ImageDisplayControl.DisplayOutput oldOut, ImageDisplayControl.DisplayOutput display, Single percent)`
- `public Void ScrollToLeftBlending(IBitmapRenderer hr, Int32 oldPage, ImageDisplayControl.DisplayOutput oldOut, ImageDisplayControl.DisplayOutput display, Single percent)`
- `public Void ScrollToRightBlending(IBitmapRenderer hr, Int32 oldPage, ImageDisplayControl.DisplayOutput oldOut, ImageDisplayControl.DisplayOutput display, Single percent)`
- `public Void ScrollToTopBlending(IBitmapRenderer hr, Int32 oldPage, ImageDisplayControl.DisplayOutput oldOut, ImageDisplayControl.DisplayOutput display, Single percent)`

<a id="t-blendanimationhandler"></a>
### `ComicDisplayControl.BlendAnimationHandler` - class : MulticastDelegate

- `public new ComicDisplayControl.BlendAnimationHandler(Object object, IntPtr method)`
- `public virtual IAsyncResult BeginInvoke(IBitmapRenderer hr, Int32 oldPage, ImageDisplayControl.DisplayOutput oldOut, ImageDisplayControl.DisplayOutput display, Single percent, AsyncCallback callback, Object object)`
- `public virtual Void EndInvoke(IAsyncResult result)`
- `public virtual Void Invoke(IBitmapRenderer hr, Int32 oldPage, ImageDisplayControl.DisplayOutput oldOut, ImageDisplayControl.DisplayOutput display, Single percent)`

<a id="t-blendanimationmode"></a>
### `ComicDisplayControl.BlendAnimationMode` - enum

**Values** (3):

- Default, CurrentAsNew, CurrentAsOld

<a id="t-imageinfo"></a>
### `ComicDisplayControl.ImageInfo` - class

- `public new ComicDisplayControl.ImageInfo()`
- `public Int32 Height` (get/set)
- `public Int32 ImageCount` (get/set)
- `public Boolean IsDoubleImage` (get)
- `public Boolean IsDoublePage` (get)
- `public Boolean IsForcedDoublePage` (get/set)
- `public Boolean IsSingleImage` (get)
- `public Boolean IsValid` (get)
- `public Size Size` (get/set)
- `public Int32 Width` (get/set)

<a id="t-gestureoverlay"></a>
### `GestureOverlay` - class : OverlayPanel

- `public new GestureOverlay()`
- `protected virtual Void OnPaint(PaintEventArgs e)`

<a id="t-imagedisplaycontrol"></a>
### `ImageDisplayControl` - class : ContainerControl (implements IMouseHWheel, IPanableControl)

- `public new ImageDisplayControl()`
- `public Single AnamorphicTolerance` (get/set)
- `public Boolean AutoHideCursor` (get/set)
- `public Int32 AutoHideCursorDelay` (get/set)
- `public String BackgroundTexture` (get/set)
- `public Boolean ClipToDestination` (get/set)
- `public Single CurrentAnamorphicTolerance` (get)
- `public Color CurrentBackColor` (get)
- `public ImageRotation CurrentImageRotation` (get)
- `public Boolean DisableHardwareAcceleration` (get/set)
- `protected Boolean DisableScrolling` (get/set)
- `protected ImageDisplayControl.DisplayOutput Display` (get)
- `public Boolean DisplayChangeAnimation` (get/set)
- `protected ImageDisplayControl.DisplayOutputConfig DisplayConfig` (get)
- `protected Boolean DisplayEventsDisabled` (get/set)
- `public Boolean FlowingMouseScrolling` (get/set)
- `public Boolean FullImageVisible` (get)
- `protected Point GestureLocation` (get)
- `public static ImageDisplayControl.HardwareAccelerationType HardwareAcceleration` (get/set)
- `public Boolean HardwareFiltering` (get/set)
- `public static TextureManagerSettings HardwareSettings` (get)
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
- `protected Boolean IsConstantBackground` (get)
- `public Boolean IsDoubleImage` (get)
- `public Boolean IsHardwareRenderer` (get)
- `protected Boolean IsTexturedBackground` (get)
- `public Boolean IsValid` (get)
- `protected ImageDisplayControl.DisplayOutput LastRenderedDisplay` (get/set)
- `public Boolean MouseActionHappened` (get/set)
- `protected Boolean MouseHandled` (get)
- `public Boolean PageMargin` (get/set)
- `public Single PageMarginPercentWidth` (get/set)
- `public Rectangle PagePartBounds` (get)
- `public Int32 PageScrollingTime` (get/set)
- `public Point PanLocation` (get)
- `public Boolean RightToLeftReading` (get/set)
- `public RightToLeftReadingMode RightToLeftReadingMode` (get/set)
- `public Boolean SmoothScrolling` (get/set)
- `public ContentAlignment TextAlignment` (get/set)
- `public Boolean TwoPageNavigation` (get/set)
- `public static Single MaximumZoom` (field)
- `public static Single MinimumZoom` (field)
- `protected IBitmapRenderer renderer` (field)
- `protected virtual Point AdjustPanOffset(Point offset)`
- `public virtual Void Animate(Object state1, Object state2, Int32 time)`
- `public virtual Void Animate(Action<Single> animate, Int32 time)`
- `public Point ClientToImage(Point pt, optional Boolean withOffset)`
- `public Point ClientToImage(ImageDisplayControl.DisplayOutput output, Point pt, optional Boolean withOffset)`
- `public virtual Bitmap CreatePageImage()`
- `protected virtual Void DefWndProc(ref Message& m)`
- `public virtual Boolean DisplayPart(PartPageToDisplay ptd)`
- `protected virtual Void Dispose(Boolean disposing)`
- `protected virtual Void DrawImage(IBitmapRenderer renderer, Rectangle destination, Rectangle source, Boolean clipToDestination)`
- `protected Void DrawImage(IBitmapRenderer renderer, Rectangle destination, Rectangle source)`
- `public Void FlipDisplayOption(ImageDisplayOptions mask)`
- `public ImageDisplayControl.GestureArea GestureHitTest(Point pt)`
- `protected virtual Color GetAutoBackgroundColor()`
- `protected virtual ImageDisplayControl.DisplayOutputConfig GetEffectiveDisplayConfig(ImageDisplayControl.DisplayOutputConfig config)`
- `protected virtual Size GetImageSize()`
- `public virtual Object GetState()`
- `protected Boolean HandleRendererError(Exception e)`
- `public Boolean HasDisplayOption(ImageDisplayOptions mask)`
- `public static Boolean HasDisplayOption(ImageDisplayOptions option, ImageDisplayOptions mask)`
- `protected virtual Boolean IsImageValid()`
- `protected virtual Boolean IsMouseOk(Point point)`
- `public virtual Boolean MovePart(Point offset)`
- `public virtual Void MovePartDown(Single percent)`
- `protected virtual Void OnClick(EventArgs e)`
- `protected virtual Void OnCreateControl()`
- `protected virtual Void OnDoubleClick(EventArgs e)`
- `protected virtual Void OnGesture(GestureEventArgs e)`
- `protected virtual Void OnGestureStart()`
- `protected virtual Void OnImageDisplayOptionsChanged()`
- `protected virtual Void OnMouseClick(MouseEventArgs e)`
- `protected virtual Void OnMouseDown(MouseEventArgs e)`
- `protected virtual Void OnMouseEnter(EventArgs e)`
- `protected virtual Void OnMouseHWheel(MouseEventArgs e)`
- `protected virtual Void OnMouseLeave(EventArgs e)`
- `protected virtual Void OnMouseMove(MouseEventArgs e)`
- `protected virtual Void OnMouseUp(MouseEventArgs e)`
- `protected virtual Void OnPageDisplayModeChanged()`
- `protected virtual Void OnPaint(PaintEventArgs e)`
- `protected virtual Void OnPaintBackground(PaintEventArgs e)`
- `protected virtual Void OnPan()`
- `protected virtual Void OnPanEnd()`
- `protected virtual Void OnPanStart()`
- `protected virtual Void OnPreviewGesture(GestureEventArgs e)`
- `protected virtual Void OnReadingModeChanged()`
- `protected virtual Void OnRenderImageOverlay(ImageDisplayControl.RenderEventArgs e)`
- `protected virtual Void OnUpdateDisplayConfig()`
- `protected virtual Void OnVisiblePartChanged()`
- `protected virtual Void RenderImage(IBitmapRenderer renderer, ImageDisplayControl.DisplayOutput display, optional ImageDisplayControl.RenderType renderType)`
- `protected virtual Void RenderImageBackground(IBitmapRenderer bitmapRenderer, ImageDisplayControl.DisplayOutput output)`
- `protected virtual Void RenderImageEffect(IBitmapRenderer renderer, ImageDisplayControl.DisplayOutput display)`
- `protected virtual Void RenderImageOverlay(IBitmapRenderer renderer, ImageDisplayControl.DisplayOutput output)`
- `protected Void RenderImageSafe(IBitmapRenderer bitmapRenderer, ImageDisplayControl.DisplayOutput output, optional ImageDisplayControl.RenderType renderType)`
- `public Void RenderScene(Graphics gr, ImageDisplayControl.DisplayOutput output)`
- `public Void SetDisplayOption(ImageDisplayOptions mask, Boolean on)`
- `public virtual Boolean SetRenderer(Boolean hardware)`
- `public virtual Void ZoomTo(Point location, Single zoom)`

<a id="t-displayoutput"></a>
### `ImageDisplayControl.DisplayOutput` - class : DisposableObject

- `public ImageDisplayControl.DisplayOutputConfig Config` (get)
- `public Single ImageZoom` (get)
- `public Boolean IsAllVisible` (get)
- `public Boolean IsEmpty` (get)
- `public Rectangle OutputBounds` (get)
- `public Rectangle OutputBoundsScreen` (get)
- `public Int32 Part` (get)
- `public Rectangle PartBounds` (get)
- `public Int32 PartCount` (get)
- `public Boolean PartIsEnd` (get)
- `public Boolean PartIsStart` (get)
- `public SizeF Scale` (get)
- `public Matrix Transform` (get)
- `public virtual Object Clone()`
- `public static ImageDisplayControl.DisplayOutput Create(ImageDisplayControl.DisplayOutputConfig dp, Single anamorphicTolerance)`
- `protected virtual Void Dispose(Boolean disposing)`
- `public virtual Boolean Equals(Object obj)`
- `public ImagePartInfo GetBestPartFit(ImagePartInfo newPart)`
- `public virtual Int32 GetHashCode()`
- `public Rectangle GetPart(Int32 partIndex, Point offset)`
- `public Rectangle GetPart(ImagePartInfo ipi)`
- `public Rectangle GetPart(Int32 index)`
- `public Point GetPartOffset(Int32 partIndex, Point offset)`
- `public Rectangle[] GetParts(Int32 startIndex, Int32 endIndex)`
- `public Rectangle[] GetParts(Int32 startIndex)`
- `public static ImageDisplayControl.DisplayOutput Interpolate(ImageDisplayControl.DisplayOutput a, ImageDisplayControl.DisplayOutput b, Single p)`
- `public Boolean IsEndPart(Rectangle part)`
- `public Boolean IsEndPart(ImagePartInfo ipi)`
- `public Boolean IsStartPart(ImagePartInfo ipi)`
- `public Boolean IsStartPart(Rectangle part)`

<a id="t-displayoutputconfig"></a>
### `ImageDisplayControl.DisplayOutputConfig` - struct : ValueType

- `public new ImageDisplayControl.DisplayOutputConfig(Size viewSize, Size imageSize, ImageFitMode imageDisplayMode, Boolean fitOnlyIfOversized, RightToLeftReadingMode rightToLeftReadingMode, Boolean rightToLeftReading, ImagePartInfo part, Single imageZoom, Single zoom, ImageRotation rotation, Boolean twoPageAutoScroll)`
- `public Boolean FitOnlyIfOversized` (get)
- `public ImageFitMode ImageDisplayMode` (get)
- `public Size ImageSize` (get)
- `public Single ImageZoom` (get)
- `public Boolean IsEmpty` (get)
- `public ImagePartInfo Part` (get)
- `public Boolean RightToLeftReading` (get)
- `public RightToLeftReadingMode RightToLeftReadingMode` (get)
- `public ImageRotation Rotation` (get/set)
- `public Boolean TwoPageAutoScroll` (get)
- `public Size ViewSize` (get)
- `public Single Zoom` (get)
- `public static ImageDisplayControl.DisplayOutputConfig Empty` readonly (field)

<a id="t-gesturearea"></a>
### `ImageDisplayControl.GestureArea` - class

- `public new ImageDisplayControl.GestureArea(ContentAlignment alignment, Rectangle area)`
- `public ContentAlignment Alignment` (get/set)
- `public Rectangle Area` (get/set)

<a id="t-hardwareaccelerationtype"></a>
### `ImageDisplayControl.HardwareAccelerationType` - enum

**Values** (3):

- Disabled, Enabled, Forced

<a id="t-rendereventargs"></a>
### `ImageDisplayControl.RenderEventArgs` - class : EventArgs

- `public new ImageDisplayControl.RenderEventArgs(IBitmapRenderer renderer, ImageDisplayControl.DisplayOutput display)`
- `public ImageDisplayControl.DisplayOutput Display` (get)
- `public IBitmapRenderer Graphics` (get)

<a id="t-rendertype"></a>
### `ImageDisplayControl.RenderType` - enum

**Values** (7):

- None, Background, Image, WithoutEffect, Effect, WithoutBackground, Default

<a id="t-navigationoverlay"></a>
### `NavigationOverlay` - class : OverlayPanel

- `public new NavigationOverlay(Size size)`
- `public String Caption` (get/set)
- `public Int32 DisplayedPageIndex` (get/set)
- `public IImageKeyProvider ImageKeyProvider` (get/set)
- `public Boolean IsDoublePage` (get/set)
- `public Boolean Mirror` (get/set)
- `public Int32[] Pages` (get/set)
- `public IThumbnailPool Pool` (get/set)
- `public IImageProvider Provider` (get/set)
- `public Int32 SelectedPage` (get/set)
- `protected virtual Void Dispose(Boolean disposing)`
- `public Void Invalidate(Int32 page)`
- `protected virtual Void OnBrowse(BrowseEventArgs e)`
- `protected virtual Void OnMouseDown(MouseEventArgs e)`
- `protected virtual Void OnMouseLeave(MouseEventArgs e)`
- `protected virtual Void OnMouseMove(MouseEventArgs e)`
- `protected virtual Void OnMouseUp(MouseEventArgs e)`
- `protected virtual Void OnPaint(PaintEventArgs e)`
- `protected virtual Void OnScaleChanged()`
- `protected virtual Void OnSizeChanged()`

<a id="t-panelrenderer"></a>
### `PanelRenderer` - static class

- `public static RectangleF Draw(IBitmapRenderer gr, RectangleF dest, Single opacity, optional PanelType pt)`
- `public static RectangleF DrawGraphics(Graphics gr, RectangleF dest, Single opacity, optional PanelType pt)`
- `public static Color GetForeColor(optional PanelType pt)`
- `public static Padding GetMargin(RectangleF dest, optional PanelType pt)`

<a id="t-paneltype"></a>
### `PanelType` - enum

**Values** (3):

- Default, BlackGlass, BlueGlass

<a id="t-textoverlay"></a>
### `TextOverlay` - class : OverlayPanel

- `public new TextOverlay(Int32 width, Int32 height, ContentAlignment align, Font font)`
- `public Font Font` (get/set)
- `public Boolean Html` (get/set)
- `public Bitmap Icon` (get/set)
- `public Size MaxSize` (get/set)
- `public Size MinSize` (get/set)
- `public String Text` (get/set)
- `protected virtual Void OnPaint(PaintEventArgs e)`

---

[Back to the menu](../README.md)
