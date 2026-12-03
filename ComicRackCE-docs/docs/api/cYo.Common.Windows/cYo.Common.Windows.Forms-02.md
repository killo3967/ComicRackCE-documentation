[API menu](../README.md) | `cYo.Common.Windows`

# `cYo.Common.Windows.Forms (2/2: ContextMenuSource - WrappingCheckBox)`

- Types: 16 of 136 in the namespace
- Previous: [cYo.Common.Windows.Forms-01.md](cYo.Common.Windows.Forms-01.md)

<a id="t-contextmenusource"></a>
### `TextBoxContextMenu.ContextMenuSource` - class

- `public new TextBoxContextMenu.ContextMenuSource()`
- `public new TextBoxContextMenu.ContextMenuSource(Control control, String text)`
- `public Control Control` (get/set)
- `public String Text` (get/set)

<a id="t-textboxex"></a>
### `TextBoxEx` - class : TextBox (implements IPromptText, IDelayedAutoCompleteList)

- `public new TextBoxEx()`
- `public Boolean FocusSelect` (get/set)
- `public String PromptText` (get/set)
- `public virtual Void BuildAutoComplete()`
- `protected virtual Boolean IsInputKey(Keys keyData)`
- `protected virtual Void OnEnter(EventArgs e)`
- `protected virtual Void OnHandleCreated(EventArgs e)`
- `protected virtual Void OnKeyDown(KeyEventArgs e)`
- `protected virtual Void OnLeave(EventArgs e)`
- `protected virtual Void OnMouseDown(MouseEventArgs e)`
- `protected virtual Void OnMouseUp(MouseEventArgs mevent)`
- `protected virtual Void OnTextChanged(EventArgs e)`
- `public virtual Void ResetLazyAutoComplete()`
- `public virtual Void SetLazyAutoComplete(Func<AutoCompleteStringCollection> autoCompletePredicate)`

<a id="t-textboxextensions"></a>
### `TextBoxExtensions` - static class

- `public static String OnlyNumberKeys` (field)
- `public static Void EnableKeys(TextBoxBase tb, IEnumerable<Char> enabledKeys)`
- `public static Void EnableOnlyNumberKeys(TextBoxBase tb)`
- `public static Void SetCueText(TextBox tb, String text)`

<a id="t-textboxstream"></a>
### `TextBoxStream` - class : Stream

- `public new TextBoxStream(TextBoxBase textBox)`
- `public Boolean CanRead` (get)
- `public Boolean CanSeek` (get)
- `public Boolean CanWrite` (get)
- `public Int64 Length` (get)
- `public Int64 Position` (get/set)
- `public virtual Void Flush()`
- `public virtual Int32 Read(Byte[] buffer, Int32 offset, Int32 count)`
- `public virtual Int64 Seek(Int64 offset, SeekOrigin origin)`
- `public virtual Void SetLength(Int64 value)`
- `public virtual Void Write(Byte[] buffer, Int32 offset, Int32 count)`

<a id="t-thumbstickcontrol"></a>
### `ThumbStickControl` - class : Control

- `public new ThumbStickControl()`
- `public Single Acceleration` (get/set)
- `public Boolean AutoScroll` (get/set)
- `public Int32 AutoScrollInterval` (get/set)
- `public PointF Movement` (get/set)
- `public SizeF Sensitivity` (get/set)
- `public Image StickImage` (get/set)
- `public Image StickImagePressed` (get/set)
- `public Size StickSize` (get/set)
- `protected virtual Void Dispose(Boolean disposing)`
- `protected virtual Void OnMouseDown(MouseEventArgs e)`
- `protected virtual Void OnMouseMove(MouseEventArgs e)`
- `protected virtual Void OnMouseUp(MouseEventArgs e)`
- `protected virtual Void OnMovementChanged()`
- `protected virtual Void OnPaint(PaintEventArgs pe)`
- `protected virtual Void OnScroll()`

<a id="t-toolstripextensions"></a>
### `ToolStripExtensions` - static class

- `public static ToolStripMenuItem Clone(ToolStripMenuItem item)`
- `public static Void FixSeparators(ContextMenuStrip contextMenu)`
- `public static Void FixSeparators(ToolStripItemCollection items)`

<a id="t-toolstripsearchtextbox"></a>
### `ToolStripSearchTextBox` - class : ToolStripControlHost

- `public new ToolStripSearchTextBox()`
- `public SearchTextBox TextBox` (get)
- `public virtual Size GetPreferredSize(Size constrainingSize)`

<a id="t-trackbarlite"></a>
### `TrackBarLite` - class : Control

- `public new TrackBarLite()`
- `public Int32 BarMargin` (get/set)
- `public Int32 BarThickness` (get/set)
- `public Boolean EnableFocusIndicator` (get/set)
- `public Boolean EnableVisualStyles` (get/set)
- `public Int32 LargeChange` (get/set)
- `public Int32 Maximum` (get/set)
- `public Int32 Minimum` (get/set)
- `public Int32 SmallChange` (get/set)
- `public Size ThumbSize` (get/set)
- `public Int32 TickFrequency` (get/set)
- `protected Int32 TicksCount` (get)
- `public TickStyle TickStyle` (get/set)
- `public Int32 TickThickness` (get/set)
- `protected TrackBarThumbState TrackBarThumbState` (get/set)
- `public Int32 Value` (get/set)
- `protected virtual Void Dispose(Boolean disposing)`
- `public Rectangle GetBarRectangle()`
- `public Rectangle GetBarRectangle(Rectangle rc)`
- `public Rectangle GetThumbRectangle()`
- `public Rectangle GetThumbRectangle(Rectangle rc, Size sz)`
- `public Rectangle GetThumbRectangle(Rectangle rc)`
- `public Rectangle GetTicksRectangle()`
- `protected virtual Boolean IsInputKey(Keys keyData)`
- `protected virtual Void OnEnabledChanged(EventArgs e)`
- `protected virtual Void OnGotFocus(EventArgs e)`
- `protected virtual Void OnKeyDown(KeyEventArgs e)`
- `protected virtual Void OnLostFocus(EventArgs e)`
- `protected virtual Void OnMouseDown(MouseEventArgs e)`
- `protected virtual Void OnMouseMove(MouseEventArgs e)`
- `protected virtual Void OnMouseUp(MouseEventArgs e)`
- `protected virtual Void OnPaint(PaintEventArgs e)`
- `protected virtual Void OnScroll()`
- `protected virtual Void OnValueChanged()`
- `public Void SetRange(Int32 minimum, Int32 maximum)`

<a id="t-treeviewex"></a>
### `TreeViewEx` - class : TreeView

- `public new TreeViewEx()`
- `public Int32 DragScrollRegion` (get/set)
- `protected virtual Void Dispose(Boolean disposing)`
- `public static Void EnableDoubleBuffer(TreeView tv)`
- `protected virtual Void OnCreateControl()`
- `protected virtual Void OnDragLeave(EventArgs e)`
- `protected virtual Void OnDragOver(DragEventArgs e)`
- `protected virtual Void OnScroll(ScrollEventArgs sea)`
- `public static Void SetColor(TreeView treeView, optional Nullable<Color> backColor, optional Nullable<Color> foreColor)`
- `protected virtual Void WndProc(ref Message& m)`

<a id="t-treeviewskinner"></a>
### `TreeViewSkinner` - class : Component

- `public new TreeViewSkinner(TreeView tv)`
- `public new TreeViewSkinner()`
- `public TreeNode DropNode` (get/set)
- `public Boolean SeparatorDropNodeStyle` (get/set)
- `public TreeView TreeView` (get/set)
- `protected virtual Void Dispose(Boolean disposing)`
- `protected virtual Void DrawNode(TreeViewSkinnerDrawInfo di)`
- `protected virtual Void DrawNodeBackground(TreeViewSkinnerDrawInfo di)`
- `protected virtual Void DrawNodeCheckBox(TreeViewSkinnerDrawInfo di)`
- `protected virtual Void DrawNodeContent(TreeViewSkinnerDrawInfo di)`
- `protected virtual Void DrawNodeFrame(TreeViewSkinnerDrawInfo di)`
- `protected virtual Void DrawNodeLabel(TreeViewSkinnerDrawInfo di)`
- `public Bitmap GetBitmap(TreeNode node)`
- `public IBitmapCursor GetDragCursor(TreeNode node, Byte alpha, Point cursorLocation)`
- `public static Void InvalidateNode(TreeNode node)`

<a id="t-treeviewskinnerdrawinfo"></a>
### `TreeViewSkinnerDrawInfo` - class

- `public new TreeViewSkinnerDrawInfo(Graphics graphics, Rectangle itemBounds, Rectangle labelBounds, TreeNode node, TreeNodeStates state, Font font)`
- `public Font Font` (get/set)
- `public Graphics Graphics` (get/set)
- `public Rectangle ItemBounds` (get/set)
- `public Rectangle LabelBounds` (get/set)
- `public TreeNode Node` (get/set)
- `public TreeNodeStates State` (get/set)
- `public Boolean HasState(TreeNodeStates treeNodeStates)`

<a id="t-usercontrolex"></a>
### `UserControlEx` - class : UserControl (implements ITheme)

- `public new UserControlEx()`
- `public UIComponent UIComponent` (get)
- `public virtual Void ApplyTheme(optional Control control)`
- `protected virtual Void OnHandleCreated(EventArgs e)`

<a id="t-viewableitemcollection1"></a>
### `ViewableItemCollection<T>` - class : SmartList<T> (implements IMoveable)

- `public new ViewableItemCollection<T>()`

<a id="t-visibilityanimator"></a>
### `VisibilityAnimator` - class : Component

- `public new VisibilityAnimator()`
- `public new VisibilityAnimator(IContainer container, optional Control control, optional Int32 duration)`
- `public static Int32 AnimationDuration` (get/set)
- `public List<Control> Controls` (get)
- `public static Boolean EnableAnimation` (get/set)
- `public Boolean Enabled` (get/set)
- `public Boolean Visible` (get/set)
- `protected virtual Void Dispose(Boolean disposing)`

<a id="t-waitcursor"></a>
### `WaitCursor` - class : DisposableObject

- `public new WaitCursor(Form form)`
- `public new WaitCursor(Control c)`
- `public new WaitCursor()`
- `protected virtual Void Dispose(Boolean disposing)`

<a id="t-wrappingcheckbox"></a>
### `WrappingCheckBox` - class : CheckBox

- `public new WrappingCheckBox()`
- `public virtual Size GetPreferredSize(Size proposedSize)`
- `protected virtual Void OnAutoSizeChanged(EventArgs e)`
- `protected virtual Void OnFontChanged(EventArgs e)`
- `protected virtual Void OnTextChanged(EventArgs e)`

---

[Back to the menu](../README.md)
