[API menu](../README.md) | `ComicRack.Engine`

# `cYo.Projects.ComicRack.Engine.Controls`

- Types: 9 of 9 in the namespace

<a id="t-comicpagecontainercontrol"></a>
### `ComicPageContainerControl` - class : ContainerControl

- `public new ComicPageContainerControl()`
- `public IEnumerable<ComicPageControl> Pages` (get)
- `protected virtual Void Dispose(Boolean disposing)`
- `protected virtual Void OnControlAdded(ControlEventArgs e)`
- `protected virtual Void OnControlRemoved(ControlEventArgs e)`
- `public Void ShowInfo(IEnumerable<ComicBook> books)`

<a id="t-comicpagecontrol"></a>
### `ComicPageControl` - class : UserControlEx (implements ITheme)

- `public new ComicPageControl()`
- `public Image Icon` (get/set)
- `public Void MarkAsDirty()`
- `protected virtual Void OnShowInfo(IEnumerable<ComicBook> books)`
- `protected virtual Void OnVisibleChanged(EventArgs e)`
- `public Void ShowInfo(IEnumerable<ComicBook> books)`

<a id="t-liststyles"></a>
### `ListStyles` - static class

- `public static Void SetOwnerDrawn(ListView lv)`

<a id="t-magnifysetupcontrol"></a>
### `MagnifySetupControl` - class : UserControlEx (implements ITheme)

- `public new MagnifySetupControl()`
- `public Boolean AutoHideMagnifier` (get/set)
- `public Boolean AutoMagnifier` (get/set)
- `public Int32 MagnifyHeight` (get/set)
- `public Single MagnifyOpaque` (get/set)
- `public Size MagnifySize` (get/set)
- `public MagnifierStyle MagnifyStyle` (get/set)
- `public Int32 MagnifyWidth` (get/set)
- `public Single MagnifyZoom` (get/set)
- `protected virtual Void Dispose(Boolean disposing)`

<a id="t-menurenderer"></a>
### `MenuRenderer` - class : ThemeToolStripProRenderer

- `public new MenuRenderer(Image starImage, ProfessionalColorTable colorTable)`
- `public new MenuRenderer(Image starImage)`
- `public Image StarImage` (get/set)
- `public static ProfessionalColorTable GetManagerColors()`
- `protected virtual Void OnRenderItemText(ToolStripItemTextRenderEventArgs e)`

<a id="t-ratingcontrol"></a>
### `RatingControl` - class : Control

- `public new RatingControl()`
- `public Boolean CenterRating` (get/set)
- `public Boolean DrawBorder` (get/set)
- `public Boolean DrawText` (get/set)
- `public Int32 MaximumRating` (get/set)
- `public Single Rating` (get/set)
- `public Int32 RatingDigits` (get/set)
- `public Image RatingImage` (get/set)
- `public String Text` (get/set)
- `public static ToolStripControlHost AddRatingControl(ContextMenuStrip strip, Image star, Func<IEditRating> rating)`
- `public static ToolStripControlHost InsertRatingControl(ContextMenuStrip strip, Int32 index, Image star, Func<IEditRating> rating)`
- `protected virtual Boolean IsInputKey(Keys keyData)`
- `protected virtual Void OnKeyDown(KeyEventArgs e)`
- `protected virtual Void OnKeyPress(KeyPressEventArgs e)`
- `protected virtual Void OnMouseDown(MouseEventArgs e)`
- `protected virtual Void OnMouseMove(MouseEventArgs e)`
- `protected virtual Void OnMouseWheel(MouseEventArgs e)`
- `protected virtual Void OnPaint(PaintEventArgs e)`

<a id="t-searchbrowsercontrol"></a>
### `SearchBrowserControl` - class : UserControlEx (implements ITheme)

- `public new SearchBrowserControl()`
- `public ComicBookCollection Books` (get)
- `public Int32 Column1` (get/set)
- `public Int32 Column2` (get/set)
- `public Int32 Column3` (get/set)
- `public ComicBookMatcher CurrentMatcher` (get)
- `public String UnspecifiedText` (get/set)
- `public static Int32 ColumnCount` (field)
- `public Void ClearNot()`
- `protected virtual Void Dispose(Boolean disposing)`
- `public Void FillTypeCombos(optional Boolean update)`
- `public SearchBrowserControl.SelectionEntry GetSelectionColumn(Int32 column)`
- `protected virtual Void OnCurrentMatcherChanged()`
- `protected virtual Void OnItemDrag(MouseButtons buttons, Object data)`
- `protected virtual Void OnLayout(LayoutEventArgs levent)`
- `protected virtual Void OnLoad(EventArgs e)`
- `public Void SelectEntry(Int32 column, String value)`
- `public Void UpdateLists()`

<a id="t-selectionentry"></a>
### `SearchBrowserControl.SelectionEntry` - class

- `public new SearchBrowserControl.SelectionEntry(Int32 index, Int32 id, String property, String caption, Type matcherType, Boolean multiValue)`
- `public String Caption` (get)
- `public Int32 Id` (get)
- `public Int32 Index` (get)
- `public Type MatcherType` (get)
- `public Boolean MultipleValues` (get)
- `public String Property` (get)
- `public virtual Int32 CompareTo(SearchBrowserControl.SelectionEntry other)`

<a id="t-thumbnailcontrol"></a>
### `ThumbnailControl` - class : Control (implements IBitmapDisplayControl)

- `public new ThumbnailControl()`
- `public String AgeRatingIcon` (get/set)
- `public Bitmap Bitmap` (get/set)
- `public YesNo BlackAndWhiteIcon` (get/set)
- `public BitmapAdjustment ColorAdjustment` (get/set)
- `public ComicBook ComicBook` (get/set)
- `public ThumbnailDrawingOptions DrawingFlags` (get/set)
- `public String FormatIcon` (get/set)
- `public Boolean HighQuality` (get/set)
- `public String ImprintIcon` (get/set)
- `public MangaYesNo MangaIcon` (get/set)
- `public Int32 Page` (get/set)
- `public String PublishedYear` (get/set)
- `public String PublisherIcon` (get/set)
- `public YesNo SeriesCompleteIcon` (get/set)
- `public String TagsIcon` (get/set)
- `public ComicTextElements TextElements` (get/set)
- `public Boolean ThreeD` (get/set)
- `public IThumbnailPool ThumbnailPool` (get/set)
- `public Boolean Tile` (get/set)
- `protected virtual Void Dispose(Boolean disposing)`
- `protected virtual Void OnPaint(PaintEventArgs e)`
- `public virtual Void SetBitmap(Bitmap image)`

---

[Back to the menu](../README.md)
