[API menu](../README.md) | `cYo.Common.Windows`

# `cYo.Common.Windows.Forms (1/2: AutoHideBounds - TextBoxContextMenu)`

- Types: 120 of 136 in the namespace
- Next: [cYo.Common.Windows.Forms-02.md](cYo.Common.Windows.Forms-02.md)

<a id="t-autohidebounds"></a>
### `AutoHideBounds` - enum

**Values** (5):

- None, Top, Bottom, Left, Right

<a id="t-autohidemanager"></a>
### `AutoHideManager` - class : Component

- `public new AutoHideManager()`
- `public AutoHideBounds AutoBounds` (get/set)
- `public Control AutoHideControl` (get/set)
- `public Int32 AutoWidth` (get/set)
- `public Control Control` (get/set)
- `public Boolean Enabled` (get/set)
- `public TimeSpan HideTime` (get/set)
- `public Rectangle HotBounds` (get/set)
- `public TimeSpan ShowTime` (get/set)
- `protected virtual Void Dispose(Boolean disposing)`

<a id="t-automaticprogressdialog"></a>
### `AutomaticProgressDialog` - class : FormEx (implements ITheme)

- `public new AutomaticProgressDialog()`
- `public static Boolean ShouldAbort` (get)
- `public static Int32 Value` (get/set)
- `protected virtual Void Dispose(Boolean disposing)`
- `public static Boolean Process(Form parent, String caption, String description, Int32 timeToWait, Action exectuteMethod, AutomaticProgressDialogOptions options)`
- `public static Boolean Process(IWin32Window parent, String caption, String description, Int32 timeToWait, Action exectuteMethod, AutomaticProgressDialogOptions options)`

<a id="t-automaticprogressdialogextension"></a>
### `AutomaticProgressDialogExtension` - static class

- `public static Boolean ForEachProgress(IEnumerable<T> items, Action<T> action, optional IWin32Window parent, optional String caption, optional String description, optional Boolean enableCancel, optional Int32 timeToWait)`

<a id="t-automaticprogressdialogoptions"></a>
### `AutomaticProgressDialogOptions` - enum

**Values** (2):

- None, EnableCancel

<a id="t-autorepeatbutton"></a>
### `AutoRepeatButton` - class : Button

- `public new AutoRepeatButton()`
- `public Boolean RepeatEnabled` (get/set)
- `public Int32 RepeatTime` (get/set)
- `public Int32 SpeedUp` (get/set)
- `protected virtual Void Dispose(Boolean disposing)`
- `protected virtual Void OnClick(EventArgs e)`
- `protected virtual Void OnMouseDown(MouseEventArgs mevent)`
- `protected virtual Void OnMouseUp(MouseEventArgs mevent)`

<a id="t-autoscrolleventargs"></a>
### `AutoScrollEventArgs` - class : CancelEventArgs

- `public new AutoScrollEventArgs()`
- `public Point Delta` (get/set)
- `public Int32 X` (get/set)
- `public Int32 Y` (get/set)

<a id="t-autoscrollmode"></a>
### `AutoScrollMode` - enum

**Values** (3):

- Off, Pan, Drag

<a id="t-autosizecombobox"></a>
### `AutoSizeComboBox` - class : ComboBox

- `public new AutoSizeComboBox()`
- `public Boolean AutoSizeEnabled` (get/set)
- `public Int32 AutoSizePadding` (get/set)
- `protected virtual Void OnTextChanged(EventArgs e)`

<a id="t-autosizetextbox"></a>
### `AutoSizeTextBox` - class : TextBox

- `public new AutoSizeTextBox()`
- `public Boolean AutoSizeEnabled` (get/set)
- `public Int32 AutoSizePadding` (get/set)
- `public Boolean HandleTab` (get/set)
- `protected virtual Void OnTextChanged(EventArgs e)`
- `protected virtual Boolean ProcessDialogKey(Keys keyData)`

<a id="t-backgroundimagedisplayer"></a>
### `BackgroundImageDisplayer` - class : DisposableObject (implements IBitmapDisplayControl)

- `public new BackgroundImageDisplayer(Control c)`
- `public ContentAlignment Alignment` (get/set)
- `public Boolean AutoDispose` (get/set)
- `public Bitmap Bitmap` (get/set)
- `public Control Control` (get)
- `public Single Opacity` (get/set)
- `public Object Tag` (get/set)
- `protected virtual Void Dispose(Boolean disposing)`
- `protected virtual Void OnSetImage(Bitmap image)`
- `public virtual Void SetBitmap(Bitmap image)`

<a id="t-baseviewitem"></a>
### `BaseViewItem` - abstract class (implements IBaseViewItem)

- `protected new BaseViewItem()`
- `protected new BaseViewItem(String text)`
- `protected new BaseViewItem(String text, Object tag)`
- `protected new BaseViewItem(String text, Object tag, Object data)`
- `public Object Data` (get/set)
- `public String Name` (get/set)
- `public Object Tag` (get/set)
- `public String Text` (get/set)
- `public String TooltipText` (get/set)
- `public ItemView View` (get/set)
- `public virtual Int32 HitTest(Point pt)`
- `protected virtual Void OnPropertyChanged(String name)`

<a id="t-bitmapviewer"></a>
### `BitmapViewer` - class : ScrollControl (implements IBitmapDisplayControl)

- `public new BitmapViewer()`
- `public Bitmap Bitmap` (get/set)
- `public BitmapAdjustment ColorAdjustment` (get/set)
- `public ScaleMode ScaleMode` (get/set)
- `public ContentAlignment TextAlignment` (get/set)
- `public Color GetPixel(Point location)`
- `protected virtual Void OnImageChanged()`
- `protected virtual Void OnMouseWheel(MouseEventArgs e)`
- `protected virtual Void OnPaint(PaintEventArgs e)`
- `protected virtual Void OnPaintBackground(PaintEventArgs e)`
- `protected virtual Void OnResize(EventArgs e)`
- `protected virtual Void OnScaleModeChanged()`
- `public virtual Void SetBitmap(Bitmap image)`

<a id="t-borderutility"></a>
### `BorderUtility` - static class

- `public static Rectangle AdjustBorder(Rectangle bounds, ExtendedBorderStyle style)`
- `public static Rectangle AdjustBorder(Rectangle bounds, ExtendedBorderStyle style, Boolean inwards)`
- `public static Void DrawBorder(Graphics g, Rectangle bounds, ExtendedBorderStyle style)`

<a id="t-captioncontrol"></a>
### `CaptionControl` - class : UserControlEx (implements ITheme)

- `public new CaptionControl()`
- `public String Caption` (get/set)
- `public Padding CaptionMargin` (get/set)
- `public Boolean CloseButton` (get/set)
- `public Rectangle DisplayRectangle` (get)
- `protected virtual Void Dispose(Boolean disposing)`
- `protected virtual Void OnEnter(EventArgs e)`
- `protected virtual Void OnLeave(EventArgs e)`
- `protected virtual Void OnPaintBackground(PaintEventArgs e)`

<a id="t-checkedlistboxex"></a>
### `CheckedListBoxEx` - class : CheckedListBox

- `public new CheckedListBoxEx()`
- `public Boolean CustomDrawing` (get/set)
- `public Void DrawDefaultItemText(DrawItemEventArgs e)`
- `public virtual Void DrawDefaultItemText(DrawItemEventArgs e, StringFormat format)`
- `protected virtual Void OnDrawItem(DrawItemEventArgs e)`
- `protected virtual Void OnDrawItemText(DrawItemEventArgs e)`
- `protected virtual Void OnMouseDown(MouseEventArgs e)`
- `protected virtual Void OnMouseUp(MouseEventArgs e)`

<a id="t-collapsiblegroupbox"></a>
### `CollapsibleGroupBox` - class : ContainerControl

- `public new CollapsibleGroupBox()`
- `public Color BackColor` (get/set)
- `public Boolean Collapsed` (get/set)
- `public Bitmap CollapsedImage` (get/set)
- `public Rectangle DisplayRectangle` (get)
- `public Bitmap ExpandedImage` (get/set)
- `public Int32 FullHeight` (get)
- `public FontStyle HeaderFontStyle` (get/set)
- `public Int32 HeaderHeight` (get/set)
- `protected Rectangle HeaderRectangle` (get)
- `protected Rectangle ToggleRectange` (get)
- `public Boolean TransparentTouch` (get/set)
- `public Boolean UsesTheme` (get)
- `public Boolean UseTheme` (get/set)
- `protected virtual Void OnCollapseClicked()`
- `protected virtual Void OnCollapsedChanged()`
- `protected virtual Void OnControlAdded(ControlEventArgs e)`
- `protected virtual Void OnControlRemoved(ControlEventArgs e)`
- `protected virtual Void OnDoubleClick(EventArgs e)`
- `protected virtual Void OnMouseUp(MouseEventArgs e)`
- `protected virtual Void OnPaint(PaintEventArgs e)`
- `protected virtual Void OnPaintBackground(PaintEventArgs e)`
- `protected virtual Void OnSizeChanged(EventArgs e)`
- `protected virtual Void OnTextChanged(EventArgs e)`

<a id="t-comboboxex"></a>
### `ComboBoxEx` - class : ComboBox (implements IPromptText)

- `public new ComboBoxEx()`
- `public Boolean FocusSelect` (get/set)
- `public String PromptText` (get/set)
- `protected virtual Void OnEnter(EventArgs e)`
- `protected virtual Void OnHandleCreated(EventArgs e)`
- `protected virtual Void OnKeyDown(KeyEventArgs e)`
- `protected virtual Void OnLeave(EventArgs e)`
- `protected virtual Void OnMouseDown(MouseEventArgs e)`
- `protected virtual Void OnMouseUp(MouseEventArgs mevent)`
- `protected virtual Void WndProc(ref Message& m)`

<a id="t-comboboxskinner"></a>
### `ComboBoxSkinner` - class

- `public new ComboBoxSkinner()`
- `public new ComboBoxSkinner(ComboBox comboBox, optional IImagePackage icons)`
- `public Boolean AutoSizeDropDown` (get/set)
- `public ComboBox ComboBox` (get/set)
- `public IImagePackage IconPackage` (get/set)
- `public Size IconSize` (get/set)
- `public Int32 MaxHeightScale` (get/set)
- `public Int32 SeparatorHeight` (get/set)
- `public Int32 VerticalItemPadding` (get/set)
- `public static IList AutoSeparatorList(IEnumerable st)`
- `public Void SizeDropDown()`

<a id="t-comboboxitem"></a>
### `ComboBoxSkinner.ComboBoxItem` - class : ComboBoxSkinner.ComboBoxItem<Object> (implements ComboBoxSkinner.IComboBoxItem)

- `public new ComboBoxSkinner.ComboBoxItem(Object item)`

<a id="t-comboboxitem1"></a>
### `ComboBoxSkinner.ComboBoxItem<T>` - class (implements ComboBoxSkinner.IComboBoxItem)

- `public new ComboBoxSkinner.ComboBoxItem<T>(T item)`
- `public Boolean IsOwnerDrawn` (get/set)
- `public Boolean IsSeparator` (get/set)
- `public T Item` (get/set)
- `public virtual Void Draw(Graphics gr, Rectangle bounds, Color foreColor, Font font)`
- `public virtual Int32 GetHashCode()`
- `public virtual Size Measure(Graphics gr, Font font)`
- `public virtual String ToString()`

<a id="t-comboboxseparator"></a>
### `ComboBoxSkinner.ComboBoxSeparator` - class : ComboBoxSkinner.ComboBoxSeparator<Object> (implements ComboBoxSkinner.IComboBoxItem)

- `public new ComboBoxSkinner.ComboBoxSeparator(Object item)`

<a id="t-comboboxseparator1"></a>
### `ComboBoxSkinner.ComboBoxSeparator<T>` - class : ComboBoxSkinner.ComboBoxItem<T> (implements ComboBoxSkinner.IComboBoxItem)

- `public new ComboBoxSkinner.ComboBoxSeparator<T>(T item)`

<a id="t-icomboboxitem"></a>
### `ComboBoxSkinner.IComboBoxItem` - interface

- `public Boolean IsOwnerDrawn` (get/set)
- `public Boolean IsSeparator` (get/set)
- `public abstract Void Draw(Graphics gr, Rectangle bounds, Color foreColor, Font font)`
- `public abstract Size Measure(Graphics gr, Font font)`

<a id="t-contextmenubuilder"></a>
### `ContextMenuBuilder` - class

- `public new ContextMenuBuilder()`
- `public Int32 Count` (get)
- `public Void Add(String text, Boolean topLevel, Boolean chk, EventHandler handler, Object tag, DateTime lastTimeUsed)`
- `public ToolStripItem[] Create(Int32 maxLength)`

<a id="t-controlstylecolortable"></a>
### `ControlStyleColorTable` - class : ProfessionalColorTable

- `public new ControlStyleColorTable()`
- `public Color GripDark` (get)
- `public Color GripLight` (get)
- `public Color MenuBorder` (get)
- `public Color MenuStripGradientBegin` (get)
- `public Color MenuStripGradientEnd` (get)
- `public Color OverflowButtonGradientBegin` (get)
- `public Color OverflowButtonGradientEnd` (get)
- `public Color OverflowButtonGradientMiddle` (get)
- `public Color StatusStripGradientBegin` (get)
- `public Color StatusStripGradientEnd` (get)
- `public Color ToolStripBorder` (get)
- `public Color ToolStripContentPanelGradientBegin` (get)
- `public Color ToolStripContentPanelGradientEnd` (get)
- `public Color ToolStripGradientBegin` (get)
- `public Color ToolStripGradientEnd` (get)
- `public Color ToolStripGradientMiddle` (get)
- `public Color ToolStripPanelGradientBegin` (get)
- `public Color ToolStripPanelGradientEnd` (get)

<a id="t-drawitemviewoptions"></a>
### `DrawItemViewOptions` - enum

**Values** (7):

- Background, BackgroundImage, ColumnHeaders, GroupHeaders, SelectedOnly, FocusRectangle,
  Default

<a id="t-dropdownhost1"></a>
### `DropDownHost<T>` - class : ToolStripDropDown

- `public new DropDownHost<T>()`
- `public T Control` (get)
- `protected virtual Void OnOpened(EventArgs e)`

<a id="t-enummenuutility"></a>
### `EnumMenuUtility` - class

- `protected new EnumMenuUtility(Type enumType, Boolean flagsMode, IDictionary<Int32, Image> images, Keys startKey)`
- `public new EnumMenuUtility(ToolStripDropDownItem item, Type enumType, Boolean flagsMode, IDictionary<Int32, Image> images, Keys startKey)`
- `public new EnumMenuUtility(ToolStripDropDown cms, Type enumType, Boolean flagsMode, IDictionary<Int32, Image> images, Keys startKey)`
- `public Boolean Enabled` (get/set)
- `public Type EnumType` (get)
- `public Boolean FlagsMode` (get)
- `public Boolean IsFlags` (get)
- `public IEnumerable<ToolStripItem> Items` (get)
- `public String Text` (get)
- `public Int32 Value` (get/set)
- `protected virtual Void OnValueChanged()`
- `public virtual String ToString()`

<a id="t-eventhelper"></a>
### `EventHelper` - static class

- `public static Void SafeSubscribe(Component control, String eventName, Delegate handler)`

<a id="t-extendedborderstyle"></a>
### `ExtendedBorderStyle` - enum

**Values** (4):

- None, Flat, Sunken, Raised

<a id="t-extendedtoolstriprenderer"></a>
### `ExtendedToolStripRenderer` - class : ToolStripRenderer

- `public new ExtendedToolStripRenderer(ToolStripRenderer renderer)`
- `protected virtual Void OnRenderArrow(ToolStripArrowRenderEventArgs e)`
- `protected virtual Void OnRenderButtonBackground(ToolStripItemRenderEventArgs e)`
- `protected virtual Void OnRenderDropDownButtonBackground(ToolStripItemRenderEventArgs e)`
- `protected virtual Void OnRenderGrip(ToolStripGripRenderEventArgs e)`
- `protected virtual Void OnRenderImageMargin(ToolStripRenderEventArgs e)`
- `protected virtual Void OnRenderItemBackground(ToolStripItemRenderEventArgs e)`
- `protected virtual Void OnRenderItemCheck(ToolStripItemImageRenderEventArgs e)`
- `protected virtual Void OnRenderItemImage(ToolStripItemImageRenderEventArgs e)`
- `protected virtual Void OnRenderItemText(ToolStripItemTextRenderEventArgs e)`
- `protected virtual Void OnRenderLabelBackground(ToolStripItemRenderEventArgs e)`
- `protected virtual Void OnRenderMenuItemBackground(ToolStripItemRenderEventArgs e)`
- `protected virtual Void OnRenderOverflowButtonBackground(ToolStripItemRenderEventArgs e)`
- `protected virtual Void OnRenderSeparator(ToolStripSeparatorRenderEventArgs e)`
- `protected virtual Void OnRenderSplitButtonBackground(ToolStripItemRenderEventArgs e)`
- `protected virtual Void OnRenderStatusStripSizingGrip(ToolStripRenderEventArgs e)`
- `protected virtual Void OnRenderToolStripBackground(ToolStripRenderEventArgs e)`
- `protected virtual Void OnRenderToolStripBorder(ToolStripRenderEventArgs e)`
- `protected virtual Void OnRenderToolStripContentPanelBackground(ToolStripContentPanelRenderEventArgs e)`
- `protected virtual Void OnRenderToolStripPanelBackground(ToolStripPanelRenderEventArgs e)`
- `protected virtual Void OnRenderToolStripStatusLabelBackground(ToolStripItemRenderEventArgs e)`

<a id="t-fastscrollcontrol"></a>
### `FastScrollControl` - class : UserControlEx (implements ITheme)

- `public new FastScrollControl()`
- `public Int32 ColumnWidth` (get/set)
- `public Boolean EnableStick` (get/set)
- `public Int32 LineHeight` (get/set)
- `public Point ScrollPosition` (get/set)
- `public Int32 ScrollPositionX` (get/set)
- `public Int32 ScrollPositionY` (get/set)
- `public Rectangle ViewRectangle` (get)
- `public Size VirtualSize` (get/set)
- `protected virtual Void Dispose(Boolean disposing)`
- `protected virtual Void OnAutoScrolling(AutoScrollEventArgs e)`
- `protected virtual Void OnMouseHWheel(MouseEventArgs e)`
- `protected virtual Void OnScroll()`
- `protected virtual Void OnScroll(ScrollEventArgs se)`
- `public Rectangle Translate(Rectangle rc, Boolean fromClient)`
- `public Point Translate(Point pt, Boolean fromClient)`

<a id="t-folderbrowserdialogex"></a>
### `FolderBrowserDialogEx` - class : FormEx (implements ITheme)

- `public new FolderBrowserDialogEx()`
- `public Boolean CheckboxChecked` (get/set)
- `public String CheckboxText` (get/set)
- `public String Description` (get/set)
- `public String InitialDirectory` (get/set)
- `public String SelectedPath` (get)
- `public Boolean ShowNewFolderButton` (get/set)
- `public String Title` (get/set)
- `protected virtual Void OnLoad(EventArgs e)`

<a id="t-foldertreeview"></a>
### `FolderTreeView` - class : TreeViewEx

- `public new FolderTreeView()`
- `public Boolean SortNetworkFolders` (get/set)
- `protected virtual Void Dispose(Boolean disposing)`
- `public Boolean DrillToFolder(String folderPath)`
- `public static Nullable<Environment.SpecialFolder> FindSpecialFolder(String filePath)`
- `public String GetSelectedNodePath()`
- `public Void Init()`
- `protected virtual Void OnAfterLabelEdit(NodeLabelEditEventArgs e)`
- `protected virtual Void OnBeforeExpand(TreeViewCancelEventArgs e)`
- `protected virtual Void OnBeforeSelect(TreeViewCancelEventArgs e)`

<a id="t-nativemethods"></a>
### `FolderTreeView.NativeMethods` - static class

- `public static Icon GetDesktopIcon()`

<a id="t-shelloperations"></a>
### `FolderTreeView.ShellOperations` - static class

- `public static Void ExpandBranch(TreeNode tn, ImageList imageList, Boolean sortNetworkFolders)`
- `public static Void FillNode(TreeNode tn, ImageList imageList, Boolean sortNetworkFolders)`
- `public static String GetFilePath(TreeNode tn)`
- `public static Image GetImage(ShellPidl item, Boolean selected)`
- `public static Void PopulateTree(TreeView tree, ImageList imageList, Boolean sortNetworkFolders)`
- `public static Boolean RenameFolderPath(TreeNode tn, String newPath)`

<a id="t-formex"></a>
### `FormEx` - class : Form (implements ITheme)

- `public new FormEx()`
- `public UIComponent UIComponent` (get)
- `public virtual Void ApplyTheme(optional Control control)`
- `protected virtual Void OnHandleCreated(EventArgs e)`

<a id="t-formutility"></a>
### `FormUtility` - static class

- `public static PointF DpiScale` (get)
- `public static Dictionary<String, Rectangle> FormPositions` (get)
- `public static Dictionary<Object, Object> ServiceTranslation` readonly (field)
- `public static Void AddRange(ComboBox.ObjectCollection collection, IEnumerable<T> list)`
- `public static IEnumerable<TreeNode> All(TreeNodeCollection nodes)`
- `public static IEnumerable<TreeNode> AllNodes(TreeView tree)`
- `public static Void AutoResizeColumn(ListView listView, Int32 autoSizeColumnIndex, optional Int32 spaces)`
- `public static Void AutoTabIndex(Control control)`
- `public static Int32 Clamp(NumericUpDown num, Int32 n)`
- `public static Void Clear(Control control, Boolean withDispose)`
- `public static Void EnableRightClickSplitButtons(ToolStripItemCollection tsic)`
- `public static IEnumerable<ListViewItem> Enumerate(ListView listView)`
- `public static Void FillListWithOptions(ListView lv, Object data, TR tr)`
- `public static Void FillListWithOptions(ListView lv, Object data)`
- `public static Void FillPanelWithOptions(Control panel, Object data, TR tr, optional Boolean rebuild)`
- `public static TreeNode Find(TreeNodeCollection tnc, Predicate<TreeNode> pred, optional Boolean all)`
- `public static Object FindActiveService(Control root, Type service)`
- `public static T FindActiveService()`
- `public static T FindActiveService(Control root)`
- `public static T FindFirstService(Control root)`
- `public static T FindParentService(Control c)`
- `public static IEnumerable<T> FindServices(Control root)`
- `public static String FixAmpersand(String text)`
- `public static Void ForEachControl(Control container, Action<T> action, optional Boolean all)`
- `public static IEnumerable<T> GetControls(Control container, optional Boolean all)`
- `public static Rectangle GetSafeBounds(Form form)`
- `public static IEnumerable<ToolStripItem> GetTools(ToolStripItemCollection tic)`
- `public static Void InvokeActiveService(Control root, Action<T> action)`
- `public static K InvokeActiveService(Control root, Func<T, K> predicate, optional K defaultReturn)`
- `public static Boolean IsTouchMessage(Control control)`
- `public static Boolean MessageHasExtraInfo(Control control)`
- `public static Boolean PanelToTab(Control control, Boolean on, optional Action<Boolean> setState)`
- `public static Void PrefixToolStrip(ToolStripItemCollection tsic)`
- `public static Void PrefixToolStrip(ToolStrip ts)`
- `public static Void PrefixToolStrips(Form f, ComponentCollection components)`
- `public static Void RegisterPanelToTabToggle(Control control, optional Func<Boolean> getState, optional Action<Boolean> setState)`
- `public static Void RegisterPanelToTabToggle(Control control, IValueStore<Boolean> setting)`
- `public static Boolean RegisterTouchScrolling(Control control)`
- `public static Void RestorePanelStates(Form control)`
- `public static Void RestorePosition(Form form, optional String key)`
- `public static Void RetrieveOptionsFromList(ListView lv, Object data)`
- `public static Void RetrieveOptionsFromPanel(Control panel, Object data)`
- `public static Void SafeToolStripClear(ToolStripItemCollection tsic, optional Int32 startAt)`
- `public static Point ScaleDpi(Point pt)`
- `public static Padding ScaleDpi(Padding pd)`
- `public static Bitmap ScaleDpi(Bitmap bitmap)`
- `public static Rectangle ScaleDpi(Rectangle rect)`
- `public static Void ScaleDpi(ListView.ColumnHeaderCollection chc)`
- `public static Size ScaleDpi(Size size)`
- `public static RectangleF ScaleDpi(RectangleF rect)`
- `public static Int32 ScaleDpiX(Int32 v)`
- `public static Single ScaleDpiX(Single v)`
- `public static Int32 ScaleDpiY(Int32 v)`
- `public static Single ScaleDpiY(Single v)`
- `public static Void SortGroups(ListView listView, optional IComparer comparer)`
- `public static Boolean TogglePanelTab(Control control, optional Action<Boolean> setState)`

<a id="t-groupheaderinformation"></a>
### `GroupHeaderInformation` - class

- `public new GroupHeaderInformation(String caption, List<IViewableItem> items, optional Boolean collapsed)`
- `public Rectangle ArrowBounds` (get/set)
- `public Rectangle Bounds` (get/set)
- `public String Caption` (get/set)
- `public Boolean Collapsed` (get/set)
- `public Rectangle ExpandedColumnBounds` (get/set)
- `public Int32 ItemCount` (get/set)
- `public List<IViewableItem> Items` (get)
- `public Rectangle TextBounds` (get/set)

<a id="t-headeradornments"></a>
### `HeaderAdornments` - enum

**Values** (4):

- None, SortUp, SortDown, DropDown

<a id="t-headercontrol"></a>
### `HeaderControl` - class : Control

- `public new HeaderControl()`
- `public HeaderAdornments HeaderAdornments` (get/set)
- `public Boolean Pressed` (get/set)
- `public StringAlignment TextAlignment` (get/set)
- `public static Void Draw(Graphics graphics, Rectangle bounds, Font font, String text, Color textColor, StringFormat format, HeaderState state, HeaderAdornments adornments)`
- `public static Void Draw(Graphics graphics, Rectangle bounds, Font font, StringAlignment alignment, String text, HeaderState state, HeaderAdornments adornments)`
- `public static Rectangle GetDropDownBounds(Rectangle bounds)`
- `protected virtual Void OnPaint(PaintEventArgs e)`
- `protected virtual Void OnTextChanged(EventArgs e)`

<a id="t-headerstate"></a>
### `HeaderState` - enum

**Values** (4):

- Normal, Active, Hot, Pressed

<a id="t-ibaseviewitem"></a>
### `IBaseViewItem` - interface

- `public Object Data` (get/set)
- `public String Name` (get)
- `public Object Tag` (get/set)
- `public String Text` (get)
- `public String TooltipText` (get)
- `public ItemView View` (get/set)
- `public abstract Int32 HitTest(Point pt)`

<a id="t-ibitmapdisplaycontrol"></a>
### `IBitmapDisplayControl` - interface

- `public Bitmap Bitmap` (get/set)
- `public Object Tag` (get/set)
- `public abstract Void SetBitmap(Bitmap bitmap)`

<a id="t-icolumn"></a>
### `IColumn` - interface (implements IBaseViewItem)

- `public StringAlignment Alignment` (get/set)
- `public IGrouper<IViewableItem> ColumnGrouper` (get/set)
- `public IComparer<IViewableItem> ColumnSorter` (get/set)
- `public Int32 FormatId` (get/set)
- `public String[] FormatTexts` (get)
- `public Int32 Id` (get/set)
- `public DateTime LastTimeVisible` (get/set)
- `public Boolean Visible` (get/set)
- `public Int32 Width` (get/set)
- `public abstract Void DrawHeader(Graphics gr, Rectangle rc, HeaderState style)`

<a id="t-idelayedautocompletelist"></a>
### `IDelayedAutoCompleteList` - interface

- `public abstract Void BuildAutoComplete()`
- `public abstract Void ResetLazyAutoComplete()`
- `public abstract Void SetLazyAutoComplete(Func<AutoCompleteStringCollection> predicate)`

<a id="t-imousehwheel"></a>
### `IMouseHWheel` - interface

_No declared members._

<a id="t-iprompttext"></a>
### `IPromptText` - interface

- `public String PromptText` (get/set)
- `public String Text` (get/set)

<a id="t-itemdrawinformation"></a>
### `ItemDrawInformation` - class : ItemSizeInformation

- `public new ItemDrawInformation()`
- `public Boolean ControlFocused` (get/set)
- `public Boolean DrawBorder` (get/set)
- `public Boolean ExpandedColumn` (get/set)
- `public ItemViewStates State` (get/set)
- `public Color TextColor` (get/set)

<a id="t-itemselectiondrawingstyle"></a>
### `ItemSelectionDrawingStyle` - enum

**Values** (3):

- Windows, Rounded, Default

<a id="t-itemsizeinformation"></a>
### `ItemSizeInformation` - class

- `public new ItemSizeInformation()`
- `public Rectangle Bounds` (get/set)
- `public ItemViewMode DisplayType` (get/set)
- `public Graphics Graphics` (get/set)
- `public Int32 GroupItem` (get/set)
- `public IColumn Header` (get/set)
- `public Int32 Height` (get/set)
- `public Int32 Item` (get/set)
- `public Size Size` (get/set)
- `public Int32 SubItem` (get/set)
- `public Int32 Width` (get/set)

<a id="t-itemview"></a>
### `ItemView` - class : ScrollControl

- `public new ItemView()`
- `public MouseButtons ActivateButton` (get)
- `public Boolean AreGroupsVisible` (get)
- `public Boolean AutomaticHeaderMenu` (get/set)
- `public Boolean AutomaticViewMenu` (get/set)
- `public ContextMenuStrip AutoViewContextMenuStrip` (get)
- `public ContentAlignment BackgroundImageAlignment` (get/set)
- `public Int32 ColumnHeaderHeight` (get/set)
- `protected Rectangle ColumnHeadersRectangle` (get)
- `public ItemViewColumnCollection<IColumn> Columns` (get)
- `public Int32 CurrentFontHeight` (get)
- `public IEnumerable<String> DisplayedGroups` (get)
- `public IEnumerable<IViewableItem> DisplayedItems` (get)
- `public Int32 ExpandedDetailColumnMinimumHeight` (get/set)
- `public String ExpandedDetailColumnName` (get/set)
- `public IViewableItem FocusedItem` (get/set)
- `public Int32 FocusedItemDisplayIndex` (get)
- `public Int32 FocusedItemIndex` (get/set)
- `public Bitmap GroupCollapsedImage` (get/set)
- `public IColumn GroupColumn` (get)
- `public IColumn[] GroupColumns` (get/set)
- `public String GroupColumnsKey` (get/set)
- `public Boolean GroupDisplayEnabled` (get/set)
- `public Bitmap GroupExpandedImage` (get/set)
- `public Int32 GroupHeaderHeight` (get/set)
- `public Boolean GroupHeaderTrueCount` (get/set)
- `public SortOrder GroupSortingOrder` (get/set)
- `public ItemViewGroupsStatus GroupsStatus` (get/set)
- `public ContextMenuStrip HeaderContextMenuStrip` (get/set)
- `public Boolean HeaderToolTips` (get/set)
- `public Boolean HideSelection` (get/set)
- `public HorizontalAlignment HorizontalItemAlignment` (get/set)
- `public IViewableItem InplaceEditItem` (get)
- `public Int32 InplaceEditSubItem` (get)
- `protected Boolean InUpdateBlock` (get)
- `public Boolean IsHeaderVisible` (get)
- `public Boolean IsStacked` (get)
- `public Boolean IsTopLayout` (get)
- `public ContextMenuStrip ItemContextMenuStrip` (get/set)
- `public IGrouper<IViewableItem> ItemGrouper` (get/set)
- `public Size ItemPadding` (get/set)
- `public Int32 ItemRowHeight` (get/set)
- `public ViewableItemCollection<IViewableItem> Items` (get)
- `public IComparer<IViewableItem> ItemSorter` (get/set)
- `public SortOrder ItemSortOrder` (get/set)
- `public Boolean ItemsOwned` (get/set)
- `public IGrouper<IViewableItem> ItemStacker` (get/set)
- `public IComparer<IViewableItem> ItemStackSorter` (get/set)
- `public Size ItemThumbSize` (get/set)
- `public Size ItemTileSize` (get/set)
- `public ItemViewLayout ItemViewLayout` (get/set)
- `public ItemViewMode ItemViewMode` (get/set)
- `public Boolean LabelEdit` (get/set)
- `public IViewableItem MarkerItem` (get/set)
- `public Boolean MarkerVisible` (get/set)
- `public Boolean Multiselect` (get/set)
- `public Int32 SelectedCount` (get)
- `public IEnumerable<IViewableItem> SelectedItems` (get)
- `public SelectionMode SelectionMode` (get/set)
- `public Boolean ShowGroupCount` (get/set)
- `public Boolean ShowHeader` (get/set)
- `public IColumn SortColumn` (get/set)
- `public IColumn[] SortColumns` (get/set)
- `public String SortColumnsKey` (get/set)
- `public IColumn StackColumn` (get)
- `public IColumn[] StackColumns` (get/set)
- `public String StackColumnsKey` (get/set)
- `public Func<String, IComparer<IViewableItem>[]> StackColumnSorter` (get/set)
- `public Boolean StackDisplayEnabled` (get/set)
- `public IColumn StackSorterColum` (get)
- `public ItemViewConfig ViewConfig` (get/set)
- `public ContextMenuStrip ViewContextMenuStrip` (get/set)
- `public Rectangle ViewRectangle` (get)
- `public ReadOnlyCollection<IViewableItem> VisibleItems` (get)
- `public Void AutoFitHeaders(Boolean withAutosize)`
- `public Void AutoSizeHeader(IColumn header)`
- `public Void AutoSizeHeaders(Boolean all)`
- `public Void BeginUpdate()`
- `public IColumn ColumnHeaderHitTest(Int32 x, Int32 y)`
- `public Int32 ColumnHeaderSeparatorHitTest(Int32 x, Int32 y)`
- `public IEnumerable<IColumn> ConvertKeyToColumns(String key)`
- `public String CovnertColumnsToKey(IEnumerable<IColumn> cols)`
- `public Void CreateArrangeMenu(ToolStripItemCollection toolStripItemCollection)`
- `public Void CreateGroupMenu(ToolStripItemCollection toolStripItemCollection)`
- `public Void CreateHeaderMenu(ToolStripItemCollection toolStripItemCollection, optional IColumn sizeColumn)`
- `public Void CreateStackMenu(ToolStripItemCollection toolStripItemCollection)`
- `protected virtual Void Dispose(Boolean disposing)`
- `protected Void DrawBackground(Graphics gr, optional DrawItemViewOptions drawItemsFlags)`
- `protected Void DrawItems(Graphics gr, optional DrawItemViewOptions drawItemsFlags)`
- `protected virtual Void DrawMarker(Graphics gr, Rectangle bounds)`
- `public Boolean EditItem(Point screenCursorLocation)`
- `public Boolean EditItem(IViewableItem editItem, optional Int32 editSubItem)`
- `public Void EndUpdate()`
- `public Void EnsureGroupVisible(String caption)`
- `public Void EnsureItemVisible(IViewableItem item, optional Int32 subItem)`
- `public Void ExpandGroups(Boolean expand, optional String caption)`
- `public static SortOrder FlipSortOrder(SortOrder sortOrder)`
- `public Int32 GetAutoHeaderSize(IColumn header)`
- `public IViewableItem[] GetColumnRowItems(Int32 column, Int32 row)`
- `public Bitmap GetDisplayBitmap(DrawItemViewOptions flags)`
- `public IBitmapCursor GetDragCursor(Single alpha)`
- `public IColumn GetExpandedColumn()`
- `public Int32 GetExpandedColumnMinimumHeight(Int32 width)`
- `public IViewableItem GetFirstGroupItem(String group)`
- `public Int32 GetGroupSizeFromCaption(String caption)`
- `protected Rectangle GetItemBounds(IViewableItem item, Int32 subItem)`
- `public Rectangle GetItemBounds(IViewableItem item)`
- `public ItemViewStates GetItemState(IViewableItem item)`
- `public IViewableItem GetRelativeItem(IViewableItem item, Int32 deltaColumns, Int32 deltaRows)`
- `public String GetStackCaption(IViewableItem item)`
- `public Int32 GetStackCount(IViewableItem item)`
- `public IGroupInfo GetStackGroupInfo(IViewableItem item)`
- `public IViewableItem[] GetStackItems(IViewableItem item)`
- `public Object GetStackKey(IViewableItem item)`
- `public ContextMenuStrip GetViewMenu()`
- `protected Void InvalidateItem(IViewableItem item, Boolean withSize)`
- `public Void InvertSelection()`
- `public Void InvokeActivate()`
- `public Boolean InvokeItemClick(IViewableItem item, Point pt)`
- `protected virtual Boolean IsInputKey(Keys keyData)`
- `public Boolean IsItemFocused(IViewableItem item)`
- `public Boolean IsItemSelected(IViewableItem item)`
- `public Boolean IsStack(IViewableItem item)`
- `public IViewableItem ItemHitTest(Int32 x, Int32 y, out Int32& subItem)`
- `public IViewableItem ItemHitTest(Point pt)`
- `public IViewableItem ItemHitTest(Int32 x, Int32 y)`
- `public Boolean ItemIntersects(IViewableItem item, Point pt)`
- `public Boolean ItemIntersects(IViewableItem item, Rectangle rc)`
- `protected virtual Void OnAutoScrolling(AutoScrollEventArgs e)`
- `protected virtual Void OnDoubleClick(EventArgs e)`
- `protected virtual Void OnDoubleClickColumnHeaderSeperator(IColumn column, Point point)`
- `protected virtual Void OnDragColumnHeader(IColumn column, MouseEventArgs e)`
- `protected virtual Void OnDrawColumnHeaders(Graphics gr)`
- `protected virtual Void OnDrawGroupHeader(Graphics graphics, GroupHeaderInformation groupHeaderInformation)`
- `protected virtual Void OnDrawItemSelection(Graphics gr, Rectangle rc, ItemViewStates drawState)`
- `protected virtual Void OnDrawItemStates(Graphics gr, IViewableItem item, Rectangle rc, ItemViewStates drawState)`
- `protected virtual Void OnFontChanged(EventArgs e)`
- `protected virtual Void OnGotFocus(EventArgs e)`
- `protected virtual Void OnGroupDisplayChanged()`
- `protected virtual Void OnHeaderClick(IColumn header)`
- `protected virtual Void OnItemActivate()`
- `protected virtual Void OnItemDisplayChanged()`
- `protected virtual Void OnItemDrag(ItemDragEventArgs itemDragEventArgs)`
- `protected virtual Void OnKeyDown(KeyEventArgs e)`
- `protected virtual Void OnLongClick(IViewableItem editItem, Int32 editSubItem)`
- `protected virtual Void OnLostFocus(EventArgs e)`
- `protected virtual Void OnMouseClickGroupHeader(GroupHeaderInformation groupHeaderInformation, Boolean arrow)`
- `protected virtual Void OnMouseDoubleClickGroupHeader(GroupHeaderInformation groupHeaderInformation, Boolean arrow)`
- `protected virtual Void OnMouseDown(MouseEventArgs e)`
- `protected virtual Void OnMouseDownColumnHeader(IColumn column, Point pt)`
- `protected virtual Void OnMouseDownColumnHeaderSeparator(IColumn column, Point point)`
- `protected virtual Void OnMouseDownView(MouseEventArgs e)`
- `protected virtual Void OnMouseLeave(EventArgs e)`
- `protected virtual Void OnMouseMove(MouseEventArgs e)`
- `protected virtual Void OnMouseMoveResizeColumnHeader(MouseEventArgs e)`
- `protected virtual Void OnMouseUp(MouseEventArgs e)`
- `protected virtual Void OnMouseUpColumnHeader(IColumn column, MouseEventArgs e)`
- `protected virtual Void OnMouseUpResizeColumnHeader(IColumn column, MouseEventArgs e)`
- `protected virtual Void OnMouseUpView(MouseEventArgs e)`
- `protected virtual Void OnMouseWheel(MouseEventArgs e)`
- `protected virtual Void OnPaint(PaintEventArgs e)`
- `protected virtual Void OnPaintBackground(PaintEventArgs e)`
- `protected virtual Void OnPostPaint(PaintEventArgs e)`
- `protected virtual Void OnProcessStack(ItemView.StackInfo lsi)`
- `protected virtual Void OnResize(EventArgs e)`
- `protected virtual Void OnScroll()`
- `protected virtual Void OnSelectedIndexChanged()`
- `protected virtual Void OnStartDragColumnHeader(IColumn column, MouseEventArgs e)`
- `public Void ResetMouse()`
- `public Void ScrollView(Single linesOrColumns)`
- `public Void Select(IViewableItem item)`
- `public Void Select(IViewableItem item, Boolean selectionState)`
- `public Void SelectAll(Boolean selectionState)`
- `public Void SelectAll()`
- `public Void SelectNone()`
- `public Void SetItemState(IViewableItem item, ItemViewStates state)`
- `public Void SetItemState(IViewableItem item, ItemViewStates state, Boolean multiSelect)`
- `public Void ToggleGroups()`
- `public Void UpdateItem(IViewableItem item, Boolean sizeChanged)`
- `public Void UpdateItems()`
- `protected Boolean UpdatePositions(Graphics gr)`

<a id="t-stackeventargs"></a>
### `ItemView.StackEventArgs` - class : EventArgs

- `public new ItemView.StackEventArgs(ItemView.StackInfo stack)`
- `public ItemView.StackInfo Stack` (get)

<a id="t-stackinfo"></a>
### `ItemView.StackInfo` - class

- `public new ItemView.StackInfo(GroupContainer<IViewableItem> groupContainer)`
- `public IGroupInfo GroupInfo` (get)
- `public List<IViewableItem> Items` (get)
- `public Object Key` (get)
- `public String Text` (get)

<a id="t-itemviewcolumn"></a>
### `ItemViewColumn` - class : BaseViewItem (implements IBaseViewItem, IColumn)

- `public new ItemViewColumn()`
- `public new ItemViewColumn(Int32 id, String text, Int32 width, Object tag, optional IComparer<IViewableItem> sorter, optional IGrouper<IViewableItem> grouper, optional Boolean visible, optional StringAlignment align, optional String[] formatTexts)`
- `public StringAlignment Alignment` (get/set)
- `public IGrouper<IViewableItem> ColumnGrouper` (get/set)
- `public IComparer<IViewableItem> ColumnSorter` (get/set)
- `public Int32 FormatId` (get/set)
- `public String[] FormatTexts` (get)
- `public Int32 Id` (get/set)
- `public DateTime LastTimeVisible` (get/set)
- `public Boolean Visible` (get/set)
- `public Int32 Width` (get/set)
- `public virtual Void DrawHeader(Graphics gr, Rectangle rc, HeaderState state)`

<a id="t-itemviewcolumncollection1"></a>
### `ItemViewColumnCollection<T>` - class : SmartList<T> (implements IMoveable)

- `public new ItemViewColumnCollection<T>()`
- `public T FindByGrouper(IGrouper<IViewableItem> comp)`
- `public T FindById(Int32 id)`
- `public T FindBySorter(IComparer<IViewableItem> comp)`

<a id="t-itemviewcolumnheaderclickeventargs"></a>
### `ItemViewColumnHeaderClickEventArgs` - class : EventArgs

- `public new ItemViewColumnHeaderClickEventArgs(IColumn header)`
- `public IColumn Header` (get)

<a id="t-itemviewcolumninfo"></a>
### `ItemViewColumnInfo` - class

- `public new ItemViewColumnInfo()`
- `public new ItemViewColumnInfo(IColumn header)`
- `public Int32 FormatId` (get/set)
- `public Int32 Id` (get/set)
- `public DateTime LastTimeVisible` (get/set)
- `public String Name` (get)
- `public Object Tag` (get)
- `public Boolean Visible` (get/set)
- `public Int32 Width` (get/set)
- `public virtual String ToString()`

<a id="t-itemviewconfig"></a>
### `ItemViewConfig` - class

- `public new ItemViewConfig()`
- `public List<ItemViewColumnInfo> Columns` (get/set)
- `public String GrouperId` (get/set)
- `public Boolean Grouping` (get/set)
- `public SortOrder GroupSortOrder` (get/set)
- `public ItemViewGroupsStatus GroupsStatus` (get/set)
- `public Int32 ItemRowHeight` (get/set)
- `public SortOrder ItemSortOrder` (get/set)
- `public ItemViewMode ItemViewMode` (get/set)
- `public String SortKey` (get/set)
- `public String StackerId` (get/set)
- `public Size ThumbnailSize` (get/set)
- `public Size TileSize` (get/set)

<a id="t-itemviewgroupsstatus"></a>
### `ItemViewGroupsStatus` - class

- `public new ItemViewGroupsStatus()`
- `public new ItemViewGroupsStatus(IEnumerable<GroupHeaderInformation> headers)`
- `public HashSet<Int32> Keys` (get)
- `public ItemViewGroupsStatus.GroupStatus Status` (get/set)
- `public Boolean IsCollapsed(GroupHeaderInformation header)`
- `public Boolean IsCollapsed(String caption)`
- `public Boolean IsExpanded(GroupHeaderInformation header)`
- `public Boolean IsExpanded(String caption)`

<a id="t-groupstatus"></a>
### `ItemViewGroupsStatus.GroupStatus` - enum

**Values** (4):

- AllExpanded, AllCollapsed, KeysExpanded, KeysCollapsed

<a id="t-itemviewinvalidateoptions"></a>
### `ItemViewInvalidateOptions` - enum

**Values** (3):

- None, Position, Full

<a id="t-itemviewitem"></a>
### `ItemViewItem` - class : BaseViewItem (implements IBaseViewItem, IViewableItem)

- `public new ItemViewItem()`
- `public new ItemViewItem(String text)`
- `public Boolean Focused` (get/set)
- `public Boolean Hot` (get/set)
- `public Int32 Index` (get)
- `public Boolean Selected` (get/set)
- `protected ItemViewStates State` (get/set)
- `public Void EnsureVisible()`
- `public virtual Control GetEditControl(Int32 subItem)`
- `public virtual ItemViewStates GetOwnerDrawnStates(ItemViewMode displayType)`
- `public Size Measure(Graphics graphics, Size defaultSize, ItemViewMode displayType)`
- `protected virtual Size MeasureColumn(Graphics graphics, IColumn header, Size defaultSize)`
- `protected virtual Size MeasureItem(Graphics graphics, Size defaultSize, ItemViewMode displayType)`
- `protected virtual Void OnBookChanged(PropertyChangedEventArgs e)`
- `public virtual Boolean OnClick(Point pt)`
- `public virtual Void OnDraw(ItemDrawInformation drawInfo)`
- `public virtual Void OnMeasure(ItemSizeInformation sizeInfo)`
- `protected virtual Void OnPropertyChanged(String name)`
- `public Void Update(Boolean sizeChanged)`
- `public Void Update()`

<a id="t-itemviewlayout"></a>
### `ItemViewLayout` - enum

**Values** (2):

- Top, Left

<a id="t-itemviewmode"></a>
### `ItemViewMode` - enum

**Values** (3):

- Thumbnail, Tile, Detail

<a id="t-itemviewstates"></a>
### `ItemViewStates` - enum

**Values** (5):

- None, Selected, Focused, Hot, All

<a id="t-iviewableitem"></a>
### `IViewableItem` - interface (implements IBaseViewItem)

- `public abstract Control GetEditControl(Int32 subItem)`
- `public abstract ItemViewStates GetOwnerDrawnStates(ItemViewMode mode)`
- `public abstract Boolean OnClick(Point pt)`
- `public abstract Void OnDraw(ItemDrawInformation drawInfo)`
- `public abstract Void OnMeasure(ItemSizeInformation sizeInfo)`

<a id="t-iviewableitemhittest"></a>
### `IViewableItemHitTest` - interface

- `public abstract Boolean Contains(Point pt)`
- `public abstract Boolean IntersectsWith(Rectangle rc)`

<a id="t-iviewableitemtooltip"></a>
### `IViewableItemToolTip` - interface

- `public abstract String GetToolTip(IColumn column)`

<a id="t-keyboardshortcuteditor"></a>
### `KeyboardShortcutEditor` - class : UserControlEx (implements ITheme)

- `public new KeyboardShortcutEditor()`
- `public KeyboardShortcuts Shortcuts` (get/set)
- `protected virtual Void Dispose(Boolean disposing)`
- `public Void RefreshList()`

<a id="t-keyinputform"></a>
### `KeyInputForm` - class : FormEx (implements ITheme)

- `public new KeyInputForm()`
- `public String Description` (get/set)
- `public CommandKey Key` (get)
- `protected virtual Void Dispose(Boolean disposing)`
- `protected virtual Boolean IsInputKey(Keys keyData)`
- `protected virtual Void OnKeyDown(KeyEventArgs e)`
- `protected virtual Void OnPaint(PaintEventArgs e)`
- `public static CommandKey Show(IWin32Window parent, String caption, String description)`

<a id="t-keysearch"></a>
### `KeySearch` - class : Component

- `public new KeySearch(Func<String, Boolean> select)`
- `public String CurrentText` (get)
- `public Int32 SearchDelay` (get/set)
- `public static Void Create(ListView listView)`
- `public static Void Create(ItemView itemView)`
- `public static Void Create(ListView listView, Boolean ignoreAricles)`
- `public static Void Create(ItemView itemView, Boolean ignoreAricles)`
- `public Void Reset()`
- `public Boolean Select(Char c)`

<a id="t-keysequence"></a>
### `KeySequence` - class

- `public new KeySequence(String name, IEnumerable<Keys> sequence)`
- `public new KeySequence(String name, Keys[] keys)`
- `public new KeySequence()`
- `public String Name` (get/set)
- `public List<Keys> Sequence` (get)
- `public virtual String ToString()`

<a id="t-keysequencecollection"></a>
### `KeySequenceCollection` - class : List<KeySequence>

- `public new KeySequenceCollection()`
- `public KeySequence Add(String name, Keys[] keys)`

<a id="t-keysequenceeventargs"></a>
### `KeySequenceEventArgs` - class : EventArgs

- `public new KeySequenceEventArgs(KeySequence sequence)`
- `public KeySequence Sequence` (get)

<a id="t-keysequencehandler"></a>
### `KeySequenceHandler` - class : Component

- `public new KeySequenceHandler()`
- `public new KeySequenceHandler(IContainer container)`
- `public KeySequenceCollection ActiveSequences` (get)
- `public Control Control` (get/set)
- `public Int32 IntervallTime` (get/set)
- `public KeySequenceCollection Sequences` (get)
- `protected virtual Void Dispose(Boolean disposing)`
- `protected virtual Void OnKeyDown(KeyEventArgs e)`
- `protected virtual Void OnKeyUp(KeyEventArgs e)`
- `protected virtual Void OnSequenceCompleted(KeySequence sequence)`
- `public Void Reset()`

<a id="t-languagecombobox"></a>
### `LanguageComboBox` - class : ComboBox

- `public new LanguageComboBox()`
- `public CultureTypes CultureTypes` (get/set)
- `public String SelectedCulture` (get/set)
- `public String SelectedTwoLetterISOLanguage` (get/set)
- `public String Text` (get/set)
- `public IEnumerable<String> TopISOLanguages` (get/set)

<a id="t-layeredform"></a>
### `LayeredForm` - class : FormEx (implements ITheme)

- `public new LayeredForm()`
- `public Int32 Alpha` (get/set)
- `protected CreateParams CreateParams` (get)
- `public Bitmap Surface` (get/set)
- `protected virtual Void OnInvalidated(InvalidateEventArgs e)`

<a id="t-layeredapi"></a>
### `LayeredForm.LayeredApi` - static class

- `public static Byte AC_SRC_ALPHA` (field)
- `public static Byte AC_SRC_OVER` (field)
- `public static Int32 HTCAPTION` (field)
- `public static Int32 ULW_ALPHA` (field)
- `public static Int32 WM_NCHITTEST` (field)
- `public static Int32 WS_EX_LAYERED` (field)
- `public static Void SelectBitmap(Form form, Bitmap bitmap, Int32 alpha)`

<a id="t-listboxex"></a>
### `ListBoxEx` - class : ListBox

- `public new ListBoxEx()`
- `protected virtual Void OnItemDrag(ItemDragEventArgs e)`
- `protected virtual Void OnMouseDown(MouseEventArgs e)`
- `protected virtual Void OnMouseMove(MouseEventArgs e)`
- `protected virtual Void OnMouseUp(MouseEventArgs e)`

<a id="t-listselectorcontrol"></a>
### `ListSelectorControl` - class : UserControlEx (implements ITheme, Popup.INotifyClose)

- `public new ListSelectorControl()`
- `public HashSet<String> CurrentPool` (get/set)
- `public HashSet<String> Pool` (get/set)
- `public Int32 Tab` (get/set)
- `public String Text` (get/set)
- `protected virtual Void Dispose(Boolean disposing)`
- `protected virtual Void OnSizeChanged(EventArgs e)`
- `protected virtual Void OnTextChanged(EventArgs e)`
- `public virtual Void PopupClosed()`
- `public static Void Register(TextBox textBox, optional IEnumerable<INetSearch> search, optional AnchorStyles anchorStyles)`
- `public static Void Register(optional IEnumerable<INetSearch> search, TextBox[] textBoxes)`
- `public static Void Register(optional IEnumerable<INetSearch> search, optional AnchorStyles anchorStyles, TextBox[] textBoxes)`
- `public static Popup ShowPopup(TextBox textBox, optional IEnumerable<INetSearch> search)`
- `protected virtual Void WndProc(ref Message& m)`

<a id="t-listviewex"></a>
### `ListViewEx` - class : ListView

- `public new ListViewEx()`
- `public Boolean EnableMouseReorder` (get/set)
- `public Int32 InsertLineAfter` (get/set)
- `public Int32 InsertLineBefore` (get/set)
- `public Color InsertLineColor` (get/set)
- `protected virtual Void Dispose(Boolean disposing)`
- `protected virtual Void OnCreateControl()`
- `protected virtual Void OnMouseDown(MouseEventArgs e)`
- `protected virtual Void OnMouseMove(MouseEventArgs e)`
- `protected virtual Void OnMouseReorder(ListViewEx.MouseReorderEventArgs e)`
- `protected virtual Void OnMouseUp(MouseEventArgs e)`
- `protected virtual Void OnMouseWheel(MouseEventArgs e)`
- `protected virtual Void OnScroll()`
- `protected virtual Void WndProc(ref Message& m)`

<a id="t-mousereordereventargs"></a>
### `ListViewEx.MouseReorderEventArgs` - class : CancelEventArgs

- `public new ListViewEx.MouseReorderEventArgs(ListViewItem item, Int32 from, Int32 to)`
- `public Int32 FromIndex` (get)
- `public ListViewItem Item` (get)
- `public Int32 ToIndex` (get)

<a id="t-nicetreeskin"></a>
### `NiceTreeSkin` - class : TreeViewSkinner

- `public new NiceTreeSkin()`
- `public new NiceTreeSkin(TreeView tv)`
- `protected virtual Void DrawNodeBackground(TreeViewSkinnerDrawInfo di)`
- `protected virtual Void DrawNodeContent(TreeViewSkinnerDrawInfo di)`
- `protected virtual Void DrawNodeFrame(TreeViewSkinnerDrawInfo di)`
- `protected virtual Void DrawNodeIcon(TreeViewSkinnerDrawInfo di, Image image, Rectangle bounds)`
- `protected virtual Void DrawNodeLabel(TreeViewSkinnerDrawInfo di)`

<a id="t-nullabledatetimepicker"></a>
### `NullableDateTimePicker` - class : DateTimePicker

- `public new NullableDateTimePicker()`
- `public DateTime Value` (get/set)
- `protected virtual Void OnCloseUp(EventArgs eventargs)`
- `protected virtual Void OnKeyDown(KeyEventArgs e)`

<a id="t-passwordtextbox"></a>
### `PasswordTextBox` - class : TextBox

- `public new PasswordTextBox()`
- `public String Password` (get/set)
- `protected virtual Void OnTextChanged(EventArgs e)`

<a id="t-popup"></a>
### `Popup` - class : ToolStripDropDown

- `public new Popup(Control content, optional Boolean autoDispose)`
- `public Boolean AcceptAlt` (get/set)
- `public Int32 AnimationDuration` (get/set)
- `public Boolean AutoDispose` (get/set)
- `public Control Content` (get)
- `protected CreateParams CreateParams` (get)
- `public Boolean FocusOnOpen` (get/set)
- `public Popup.PopupAnimations HidingAnimation` (get/set)
- `public Size MaximumSize` (get/set)
- `public Size MinimumSize` (get/set)
- `public Boolean Resizable` (get/set)
- `public Popup.PopupAnimations ShowingAnimation` (get/set)
- `protected virtual Void Dispose(Boolean disposing)`
- `protected virtual Void OnClosed(ToolStripDropDownClosedEventArgs e)`
- `protected virtual Void OnOpened(EventArgs e)`
- `protected virtual Void OnOpening(CancelEventArgs e)`
- `protected virtual Void OnSizeChanged(EventArgs e)`
- `protected virtual Void OnVisibleChanged(EventArgs e)`
- `public Void PaintSizeGrip(PaintEventArgs e)`
- `protected virtual Boolean ProcessDialogKey(Keys keyData)`
- `public Boolean ProcessResizing(ref Message& m)`
- `protected Void SetOwnerItem(Control control)`
- `public Void Show(Control control, Rectangle area)`
- `public Void Show(Control control)`
- `protected Void UpdateRegion()`
- `protected virtual Void WndProc(ref Message& m)`

<a id="t-inotifyclose"></a>
### `Popup.INotifyClose` - interface

- `public abstract Void PopupClosed()`

<a id="t-popupanimations"></a>
### `Popup.PopupAnimations` - enum

**Values** (10):

- None, LeftToRight, RightToLeft, TopToBottom, BottomToTop, Center, Slide, Blend, Roll,
  SystemDefault

<a id="t-popupcombobox"></a>
### `PopupComboBox` - class : PopupComboBoxBase

- `public new PopupComboBox()`
- `public Control DropDownControl` (get/set)
- `public Int32 DropDownHeight` (get/set)
- `public Int32 DropDownWidth` (get/set)
- `public Boolean IntegralHeight` (get/set)
- `public Int32 ItemHeight` (get/set)
- `public ComboBox.ObjectCollection Items` (get)
- `protected virtual Void Dispose(Boolean disposing)`
- `public Void HideDropDown()`
- `public Void ShowDropDown()`
- `protected virtual Void WndProc(ref Message& m)`

<a id="t-popupcomboboxbase"></a>
### `PopupComboBoxBase` - class : ComboBox

- `public new PopupComboBoxBase()`
- `protected virtual Void OnDropDown(EventArgs e)`
- `protected virtual Void OnDropDownClosed(EventArgs e)`

<a id="t-questiondialog"></a>
### `QuestionDialog` - class : FormEx (implements ITheme)

- `public new QuestionDialog()`
- `public String CancelButtonText` (get/set)
- `public Image Image` (get/set)
- `public String OkButtonText` (get/set)
- `public Boolean Option2Exclusive` (get/set)
- `public Boolean Option2Independent` (get/set)
- `public String Option2Text` (get/set)
- `public String OptionText` (get/set)
- `public String Question` (get/set)
- `public Boolean ShowCancel` (get/set)
- `public static Boolean Ask(IWin32Window owner, String question, String okButtonText)`
- `public QuestionResult Ask(IWin32Window owner)`
- `public static QuestionResult AskQuestion(IWin32Window owner, String question, String okText, optional String optionText, optional Image image, optional Boolean showCancel, optional String cancelText, optional String option2Text)`
- `public static QuestionResult AskQuestion(IWin32Window owner, String question, optional String okButtonText, optional Action<QuestionDialog> setParameters)`
- `protected virtual Void Dispose(Boolean disposing)`

<a id="t-questionresult"></a>
### `QuestionResult` - enum

**Values** (5):

- Cancel, Ok, Option, OkWithOption, Option2

<a id="t-richtextboxextensions"></a>
### `RichTextBoxExtensions` - static class

- `public static Void RegisterColorize(RichTextBox rtb, Color color, String expression)`
- `public static Void RegisterColorize(RichTextBox rtb, Color color, Regex expression)`
- `public static Void RegisterColorize(RichTextBox rtb, IEnumerable<ValuePair<Color, Regex>> colors)`
- `public static Void RegisterColorize(RichTextBox rtb, IEnumerable<ValuePair<Color, String>> colors)`
- `public static IDisposable SuspendPainting(RichTextBox rtb)`

<a id="t-scrollcontrol"></a>
### `ScrollControl` - class : Control

- `public new ScrollControl()`
- `public AutoScrollMode AutoScrollMode` (get/set)
- `public ExtendedBorderStyle BorderStyle` (get/set)
- `public Int32 ColumnWidth` (get/set)
- `public Rectangle DisplayRectangle` (get)
- `public Int32 DragScrollRegion` (get/set)
- `public Boolean EnableStick` (get/set)
- `public Boolean InScrollOrResize` (get)
- `public Int32 LineHeight` (get/set)
- `public Cursor PanCursor` (get/set)
- `protected Boolean ScaleChildren` (get)
- `public Point ScrollPosition` (get/set)
- `public Int32 ScrollPositionX` (get/set)
- `public Int32 ScrollPositionY` (get/set)
- `public Boolean ScrollResizeRefresh` (get/set)
- `public Rectangle ViewRectangle` (get)
- `public Size VirtualSize` (get/set)
- `protected virtual Void Dispose(Boolean disposing)`
- `protected virtual Void OnAutoScrolling(AutoScrollEventArgs e)`
- `protected virtual Void OnDragLeave(EventArgs e)`
- `protected virtual Void OnDragOver(DragEventArgs e)`
- `protected virtual Void OnLayout(LayoutEventArgs levent)`
- `protected virtual Void OnMouseDown(MouseEventArgs e)`
- `protected virtual Void OnMouseLeave(EventArgs e)`
- `protected virtual Void OnMouseMove(MouseEventArgs e)`
- `protected virtual Void OnMouseUp(MouseEventArgs e)`
- `protected virtual Void OnPaint(PaintEventArgs e)`
- `protected virtual Boolean OnPanHitTest(MouseButtons buttons, Point location)`
- `protected virtual Void OnScroll()`
- `protected virtual Void OnViewResized()`
- `public Point Translate(Point pt, Boolean fromClient)`
- `public Rectangle Translate(Rectangle rc, Boolean fromClient)`

<a id="t-searchcontextmenubuilder"></a>
### `SearchContextMenuBuilder` - class

- `public new SearchContextMenuBuilder()`
- `public ContextMenuStrip CreateContextMenu(IEnumerable<INetSearch> searches, String hint, String text, Action<ContextMenuStrip> customItems)`
- `public IEnumerable<ToolStripItem> CreateItems(INetSearch search, String hint, String text, Boolean withImages)`
- `public ToolStripMenuItem CreateMenuItem(INetSearch search, String hint, String text)`
- `public IEnumerable<ToolStripMenuItem> CreateMenuItems(IEnumerable<INetSearch> searches, String hint, String text)`

<a id="t-searchtextbox"></a>
### `SearchTextBox` - class : ToolStrip

- `public new SearchTextBox()`
- `public AutoCompleteStringCollection AutoCompleteList` (get/set)
- `public Image ClearButtonImage` (get/set)
- `public LayoutEngine LayoutEngine` (get)
- `public Image SearchButtonImage` (get/set)
- `public Boolean SearchButtonVisible` (get/set)
- `public ToolStripDropDown SearchMenu` (get/set)
- `public String Text` (get/set)
- `protected virtual Void Dispose(Boolean disposing)`
- `protected virtual Void OnEnter(EventArgs e)`
- `public Void SetCueText(String text)`

<a id="t-myrenderer"></a>
### `SearchTextBox.MyRenderer` - class : ThemeToolStripProRenderer

- `public new SearchTextBox.MyRenderer()`
- `protected virtual Void OnRenderToolStripBackground(ToolStripRenderEventArgs e)`
- `protected virtual Void OnRenderToolStripBorder(ToolStripRenderEventArgs e)`

<a id="t-selectitemdialog"></a>
### `SelectItemDialog` - class : FormEx (implements ITheme)

- `public new SelectItemDialog()`
- `public Func<IWin32Window, String> BrowseAction` (get/set)
- `public String CheckOptionText` (get/set)
- `public Boolean DefaultCheckResult` (get/set)
- `public List<String> SelectionItems` (get)
- `public String TextCaption` (get/set)
- `public String TextValue` (get/set)
- `protected virtual Void Dispose(Boolean disposing)`
- `public static T GetName(IWin32Window parent, String caption, T itemValue, IEnumerable<T> list, optional String itemCaption, optional Func<IWin32Window, String> browseAction)`
- `public static String GetName(IWin32Window parent, String caption, String itemValue, optional Func<IWin32Window, String> browseAction)`
- `public String GetName(IWin32Window parent)`
- `public static String GetName(IWin32Window parent, String caption, String itemValue, IEnumerable<T> list, optional String itemCaption, optional Func<IWin32Window, String> browseAction)`

<a id="t-simplecolorpicker"></a>
### `SimpleColorPicker` - class : ComboBox

- `public new SimpleColorPicker()`
- `public Color SelectedColor` (get/set)
- `public String SelectedColorName` (get/set)
- `protected virtual Void Dispose(Boolean disposing)`
- `public Void FillKnownColors(Boolean includingSystem)`
- `protected virtual Void OnDrawItem(DrawItemEventArgs e)`

<a id="t-sizablecontainer"></a>
### `SizableContainer` - class : ScrollableControl

- `public new SizableContainer()`
- `public Boolean AnimateExpand` (get/set)
- `public Boolean AutoGripPosition` (get/set)
- `public ExtendedBorderStyle BorderStyle` (get/set)
- `public Boolean Collapsed` (get/set)
- `public Rectangle DisplayRectangle` (get)
- `public Size DockSize` (get/set)
- `public Boolean Expanded` (get/set)
- `public Int32 ExpandedWidth` (get/set)
- `public Boolean ForceLayout` (get/set)
- `public SizableContainer.GripPosition Grip` (get/set)
- `public Rectangle GripRectangle` (get)
- `public Int32 GripWidth` (get/set)
- `public Color HotColor` (get/set)
- `public Boolean IsHorizontal` (get)
- `public Boolean IsVertical` (get)
- `public Boolean KeepGripVisible` (get/set)
- `public Color PressedColor` (get/set)
- `public Int32 SlideTime` (get/set)
- `public static Boolean EnableAnimation` (field)
- `protected virtual Void Dispose(Boolean disposing)`
- `protected virtual Void OnDockChanged(EventArgs e)`
- `protected virtual Void OnExpandedChanged()`
- `protected virtual Void OnLayout(LayoutEventArgs levent)`
- `protected virtual Void OnMouseDown(MouseEventArgs e)`
- `protected virtual Void OnMouseEnter(EventArgs e)`
- `protected virtual Void OnMouseLeave(EventArgs e)`
- `protected virtual Void OnMouseMove(MouseEventArgs e)`
- `protected virtual Void OnMouseUp(MouseEventArgs e)`
- `protected virtual Void OnPaint(PaintEventArgs e)`
- `protected virtual Void OnPaintGrip(PaintEventArgs e)`
- `protected virtual Void OnResize(EventArgs e)`
- `protected virtual Void OnVisibleChanged(EventArgs e)`

<a id="t-gripposition"></a>
### `SizableContainer.GripPosition` - enum

**Values** (5):

- None, Top, Left, Right, Bottom

<a id="t-gripstyle"></a>
### `SizableContainer.GripStyle` - enum

**Values** (3):

- None, Mozilla, Office

<a id="t-spinbutton"></a>
### `SpinButton` - class : Control

- `public new SpinButton()`
- `public Boolean DownEnabled` (get/set)
- `public Boolean Flat` (get/set)
- `public Int32 RepeatInterval` (get/set)
- `public Boolean UpEnabled` (get/set)
- `public static Void AddUpDown(TextBoxBase textBox, optional Int32 start, optional Int32 min, optional Int32 max, optional Int32 increment, optional Boolean registerKeys, optional Boolean hidden, optional Boolean visuallyLinkToParent, optional AnchorStyles anchorStyles)`
- `protected virtual Void Dispose(Boolean disposing)`
- `public static Void Draw(Graphics gr, Rectangle rc, optional Boolean styleMode, optional SpinButton.SpinButtonType hit, optional SpinButton.SpinButtonType hot, optional Boolean flat, optional Boolean upEnabled, optional Boolean downEnabled)`
- `public static SpinButton.SpinButtonType HitTest(Rectangle rc, Point location, optional Boolean upEnabled, optional Boolean downEnabled)`
- `protected virtual Boolean IsInputKey(Keys keyData)`
- `protected virtual Void OnButtonDown()`
- `protected virtual Void OnButtonPressed(SpinButton.SpinButtonType button)`
- `protected virtual Void OnButtonUp()`
- `protected virtual Void OnKeyDown(KeyEventArgs e)`
- `protected virtual Void OnMouseDown(MouseEventArgs e)`
- `protected virtual Void OnMouseLeave(EventArgs e)`
- `protected virtual Void OnMouseMove(MouseEventArgs e)`
- `protected virtual Void OnMouseUp(MouseEventArgs e)`
- `protected virtual Void OnPaint(PaintEventArgs e)`

<a id="t-spinbuttontype"></a>
### `SpinButton.SpinButtonType` - enum

**Values** (3):

- None, Up, Down

<a id="t-splitbutton"></a>
### `SplitButton` - class : Button

- `public new SplitButton()`
- `public Boolean ShowSplit` (set)
- `protected virtual Void Dispose(Boolean disposing)`
- `public virtual Size GetPreferredSize(Size proposedSize)`
- `protected virtual Boolean IsInputKey(Keys keyData)`
- `protected virtual Void OnContextMenuStripChanged(EventArgs e)`
- `protected virtual Void OnGotFocus(EventArgs e)`
- `protected virtual Void OnKeyDown(KeyEventArgs kevent)`
- `protected virtual Void OnKeyUp(KeyEventArgs kevent)`
- `protected virtual Void OnLostFocus(EventArgs e)`
- `protected virtual Void OnMouseDown(MouseEventArgs e)`
- `protected virtual Void OnMouseEnter(EventArgs e)`
- `protected virtual Void OnMouseLeave(EventArgs e)`
- `protected virtual Void OnMouseUp(MouseEventArgs mevent)`
- `protected virtual Void OnPaint(PaintEventArgs pevent)`
- `protected virtual Void OnShowContextMenu()`

<a id="t-splitterex"></a>
### `SplitterEx` - class : Control

- `public new SplitterEx()`
- `public Boolean IsHorizontal` (get)
- `public Control Sibling` (get/set)
- `protected static Void DrawGrip(Graphics gr, Rectangle bounds, Pen pen, Brush brush)`
- `protected virtual Void OnDockChanged(EventArgs e)`
- `protected virtual Void OnMouseDown(MouseEventArgs e)`
- `protected virtual Void OnMouseMove(MouseEventArgs e)`
- `protected virtual Void OnMouseUp(MouseEventArgs e)`
- `protected virtual Void OnPaint(PaintEventArgs e)`
- `protected virtual Void OnSplitterMoving(SplitterEventArgs sevent)`

<a id="t-styledrenderer"></a>
### `StyledRenderer` - static class

- `public static StyledRenderer.StyleDefinition Default` (get)
- `public static StyledRenderer.StyleDefinition Vista` readonly (field)
- `public static Color VistaColor` readonly (field)
- `public static StyledRenderer.StyleDefinition Windows8` readonly (field)
- `public static Void DrawRectangle(Graphics gr, Rectangle rc, Color baseColor, Int32 rounding, Int32 frameWidth, Int32 frameAlpha, Int32 backAlphaStart, Int32 backAlphaEnd)`
- `public static Void DrawStyledRectangle(Graphics gr, Rectangle rc, Int32 baseAlpha, Color baseColor, optional StyledRenderer.StyleDefinition style)`
- `public static Void DrawStyledRectangle(Graphics gr, Rectangle rc, StyledRenderer.AlphaStyle state, Color baseColor, optional StyledRenderer.StyleDefinition style)`
- `public static StyledRenderer.AlphaStyle GetAlphaStyle(Boolean selected, Boolean hot, Boolean focused)`
- `public static Color GetSelectionColor(Boolean focused)`

<a id="t-alphastyle"></a>
### `StyledRenderer.AlphaStyle` - enum

**Values** (5):

- None, Hot, Selected, SelectedHot, Focused

<a id="t-styledefinition"></a>
### `StyledRenderer.StyleDefinition` - class

- `public new StyledRenderer.StyleDefinition(Int32 hot, Int32 selected, Int32 selectedHot, Int32 rounding, Int32 frameWidth, Single backAlpha, Int32 backGradient)`
- `public new StyledRenderer.StyleDefinition(StyledRenderer.StyleDefinition sd)`
- `public Int32 AlphaHot` (get)
- `public Int32 AlphaSelected` (get)
- `public Int32 AlphaSelectedHot` (get)
- `public Single BackAlpha` (get)
- `public Int32 BackGradient` (get)
- `public Int32 FrameWidth` (get)
- `public Int32 Rounding` (get)
- `public StyledRenderer.StyleDefinition Frame(Int32 rounding, Int32 width)`
- `public StyledRenderer.StyleDefinition NoGradient()`

<a id="t-tabbar"></a>
### `TabBar` - class : ContainerControl

- `public new TabBar()`
- `public Boolean AutoSize` (get/set)
- `public Int32 BottomPadding` (get/set)
- `public Bitmap CloseImage` (get/set)
- `public Boolean DragDropReorder` (get/set)
- `public Boolean DrawBaseLine` (get/set)
- `public TabBar.TabBarItemCollection Items` (get)
- `public Int32 LeftIndent` (get/set)
- `public Int32 MarkerPosition` (get/set)
- `public Int32 MinimumTabWidth` (get/set)
- `public Boolean OwnerDrawnTooltips` (get/set)
- `public TabBar.TabBarItem SelectedTab` (get/set)
- `public Int32 SelectedTabIndex` (get/set)
- `public Boolean ShowDropDown` (get/set)
- `public Int32 TabHeight` (get/set)
- `public Int32 TopPadding` (get/set)
- `public static Boolean StyleEnabled` (field)
- `protected virtual Void Dispose(Boolean disposing)`
- `protected virtual Void DrawArrows(Graphics gr, Rectangle rc)`
- `protected virtual Void DrawBackground(Graphics gr, Rectangle bounds)`
- `protected virtual Void DrawDropDown(Graphics gr, Rectangle rc)`
- `protected virtual Void DrawMarker(Graphics gr, Rectangle rc)`
- `protected virtual Void DrawTab(Graphics gr, TabBar.TabBarItem item)`
- `public Void EnsureVisible(TabBar.TabBarItem item)`
- `public virtual Size GetPreferredSize(Size proposedSize)`
- `protected virtual Boolean IsInputKey(Keys keyData)`
- `protected virtual Void OnCreateControl()`
- `protected virtual Void OnDragOver(DragEventArgs drgevent)`
- `protected virtual Void OnEnter(EventArgs e)`
- `protected virtual Void OnKeyDown(KeyEventArgs e)`
- `protected virtual Void OnLayout(LayoutEventArgs e)`
- `protected virtual Void OnLeave(EventArgs e)`
- `protected virtual Void OnMouseDown(MouseEventArgs e)`
- `protected virtual Void OnMouseLeave(EventArgs e)`
- `protected virtual Void OnMouseMove(MouseEventArgs e)`
- `protected virtual Void OnMouseUp(MouseEventArgs e)`
- `protected virtual Void OnMouseWheel(MouseEventArgs e)`
- `protected virtual Void OnPaint(PaintEventArgs e)`
- `protected virtual Void OnResize(EventArgs e)`
- `protected virtual Void OnSelectedTabChanged(TabBar.SelectedTabChangedEventArgs e)`
- `public Void SelectFirstTab()`
- `public Void SelectLastTab()`
- `public Boolean SelectNextTab()`
- `public Boolean SelectNextTab(Boolean rollOver)`
- `public Boolean SelectPreviousTab(Boolean rollOver)`
- `public Boolean SelectPreviousTab()`
- `public Boolean SelectTab(Int32 tab, Int32 offset, Boolean rollover)`

<a id="t-selectedtabchangedeventargs"></a>
### `TabBar.SelectedTabChangedEventArgs` - class : CancelEventArgs

- `public new TabBar.SelectedTabChangedEventArgs(TabBar.TabBarItem oldItem, TabBar.TabBarItem newItem)`
- `public TabBar.TabBarItem NewItem` (get)
- `public TabBar.TabBarItem OldItem` (get)

<a id="t-tabbaritem"></a>
### `TabBar.TabBarItem` - class

- `public new TabBar.TabBarItem()`
- `public new TabBar.TabBarItem(String text)`
- `public Boolean AdjustWidth` (get/set)
- `public Rectangle Bounds` (get)
- `public Boolean CanClose` (get/set)
- `public ContextMenuStrip ContextMenu` (get/set)
- `public Boolean Enabled` (get/set)
- `public Boolean FontBold` (get/set)
- `public Image Image` (get/set)
- `public Size ImageSize` (get)
- `public Boolean IsSelected` (get)
- `public Int32 MinimumWidth` (get/set)
- `public String Name` (get/set)
- `public Padding Padding` (get/set)
- `public Boolean ShowInDropDown` (get/set)
- `public Boolean ShowText` (get/set)
- `public TabItemState State` (get/set)
- `public Object Tag` (get/set)
- `public String Text` (get/set)
- `public TextFormatFlags TextFormat` (get/set)
- `public Size ToolTipSize` (get/set)
- `public String ToolTipText` (get/set)
- `public Boolean Visible` (get/set)
- `public virtual Void DrawTooltip(Graphics gr, Rectangle rc)`
- `public Boolean InvokeCaptionClick()`
- `public Void InvokeClick()`
- `public Void InvokeCloseClick()`
- `public Void InvokeRemoved()`
- `protected virtual Void OnCaptionClick(CancelEventArgs e)`
- `protected virtual Void OnChanged()`
- `protected virtual Void OnClick()`
- `protected virtual Void OnCloseClick()`
- `protected virtual Void OnRemoved()`
- `protected virtual Void OnSelected(CancelEventArgs e)`
- `public virtual Boolean ShowToolTip()`

<a id="t-tabbaritemcollection"></a>
### `TabBar.TabBarItemCollection` - class : SmartList<TabBar.TabBarItem> (implements IMoveable)

- `public new TabBar.TabBarItemCollection()`
- `public TabBar.TabBarItem Item` (get)

<a id="t-tabbartoolstriprenderer"></a>
### `TabBar.TabBarToolStripRenderer` - class : ExtendedToolStripRenderer

- `public new TabBar.TabBarToolStripRenderer(ToolStripRenderer renderer)`
- `protected virtual Void OnRenderToolStripBackground(ToolStripRenderEventArgs e)`
- `protected virtual Void OnRenderToolStripBorder(ToolStripRenderEventArgs e)`

<a id="t-toolstriphost"></a>
### `TabBar.ToolStripHost` - class : ToolStripControlHost

- `public new TabBar.ToolStripHost(TabBar tabBar)`
- `public Boolean Spring` (get/set)
- `public TabBar TabBar` (get)
- `public virtual Size GetPreferredSize(Size constrainingSize)`

<a id="t-tabcontrolex"></a>
### `TabControlEx` - class : TabControl (implements ITheme)

- `public new TabControlEx()`
- `public Boolean ReorderTabsWhileDragging` (get/set)
- `public UIComponent UIComponent` (get)
- `public virtual Void ApplyTheme(optional Control control)`
- `protected virtual Void OnDragDrop(DragEventArgs e)`
- `protected virtual Void OnDragOver(DragEventArgs e)`
- `protected virtual Void OnHandleCreated(EventArgs e)`
- `protected virtual Void OnMouseDown(MouseEventArgs e)`
- `protected virtual Void OnMouseMove(MouseEventArgs e)`
- `protected virtual Void OnMouseUp(MouseEventArgs e)`

<a id="t-tancolortable"></a>
### `TanColorTable` - class : ProfessionalColorTable

- `public new TanColorTable()`
- `public Color ButtonCheckedGradientBegin` (get)
- `public Color ButtonCheckedGradientEnd` (get)
- `public Color ButtonCheckedGradientMiddle` (get)
- `public Color ButtonPressedBorder` (get)
- `public Color ButtonPressedGradientBegin` (get)
- `public Color ButtonPressedGradientEnd` (get)
- `public Color ButtonPressedGradientMiddle` (get)
- `public Color ButtonSelectedBorder` (get)
- `public Color ButtonSelectedGradientBegin` (get)
- `public Color ButtonSelectedGradientEnd` (get)
- `public Color ButtonSelectedGradientMiddle` (get)
- `public Color CheckBackground` (get)
- `public Color CheckPressedBackground` (get)
- `public Color CheckSelectedBackground` (get)
- `public Color GripDark` (get)
- `public Color GripLight` (get)
- `public Color ImageMarginGradientBegin` (get)
- `public Color ImageMarginGradientEnd` (get)
- `public Color ImageMarginGradientMiddle` (get)
- `public Color ImageMarginRevealedGradientBegin` (get)
- `public Color ImageMarginRevealedGradientEnd` (get)
- `public Color ImageMarginRevealedGradientMiddle` (get)
- `public Color MenuBorder` (get)
- `public Color MenuItemBorder` (get)
- `public Color MenuItemPressedGradientBegin` (get)
- `public Color MenuItemPressedGradientEnd` (get)
- `public Color MenuItemPressedGradientMiddle` (get)
- `public Color MenuItemSelected` (get)
- `public Color MenuItemSelectedGradientBegin` (get)
- `public Color MenuItemSelectedGradientEnd` (get)
- `public Color MenuStripGradientBegin` (get)
- `public Color MenuStripGradientEnd` (get)
- `public Color OverflowButtonGradientBegin` (get)
- `public Color OverflowButtonGradientEnd` (get)
- `public Color OverflowButtonGradientMiddle` (get)
- `public Color RaftingContainerGradientBegin` (get)
- `public Color RaftingContainerGradientEnd` (get)
- `public Color SeparatorDark` (get)
- `public Color SeparatorLight` (get)
- `public Color ToolStripBorder` (get)
- `public Color ToolStripDropDownBackground` (get)
- `public Color ToolStripGradientBegin` (get)
- `public Color ToolStripGradientEnd` (get)
- `public Color ToolStripGradientMiddle` (get)

<a id="t-textboxcontextmenu"></a>
### `TextBoxContextMenu` - class : ContextMenuStrip

- `public new TextBoxContextMenu()`
- `public new TextBoxContextMenu(IContainer container)`
- `public static Int32 MaxTextLength` (field)
- `public static Action<ContextMenuStrip, TextBoxContextMenu.ContextMenuSource> AddSearchLinks(IEnumerable<INetSearch> searches, optional Boolean top)`
- `protected virtual Void Dispose(Boolean disposing)`
- `public static Void Register(TextBoxBase tb, optional Action<ContextMenuStrip, TextBoxContextMenu.ContextMenuSource> opening)`
- `public static Void Register(ComboBox cb, optional Action<ContextMenuStrip, TextBoxContextMenu.ContextMenuSource> opening)`
- `public static Void Register(Form c, optional Action<ContextMenuStrip, TextBoxContextMenu.ContextMenuSource> opening)`

---

[Back to the menu](../README.md)
