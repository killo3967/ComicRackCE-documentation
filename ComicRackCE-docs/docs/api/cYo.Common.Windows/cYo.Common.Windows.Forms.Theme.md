[API menu](../README.md) | `cYo.Common.Windows`

# `cYo.Common.Windows.Forms.Theme`

- Types: 12 of 12 in the namespace

<a id="t-buttonrendererex"></a>
### `ButtonRendererEx` - static class

- `public static Void DrawButton(Graphics g, Rectangle bounds, PushButtonState state)`

<a id="t-controlpaintex"></a>
### `ControlPaintEx` - static class

- `public static Void DrawBorder3D(Graphics graphics, Rectangle rectangle, Border3DStyle borderStyle)`
- `public static Void DrawFocusRectangle(Graphics graphics, Rectangle bounds)`
- `public static Void DrawStringDisabled(Graphics graphics, String text, Font font, Color color, Rectangle bounds, TextFormatFlags textFormatFlags)`

<a id="t-draweventextensions"></a>
### `DrawEventExtensions` - static class

- `public static Void DrawThemeBackground(DrawToolTipEventArgs e)`
- `public static Void DrawThemeBackground(DrawItemEventArgs e, optional Boolean focused)`
- `public static Void DrawThemeBackground(DrawListViewSubItemEventArgs e)`
- `public static Void DrawThemeBorder(DrawToolTipEventArgs e)`
- `public static Void DrawThemeFocusRectangle(DrawItemEventArgs e, optional Boolean focused)`
- `public static Void DrawThemeFocusRectangle(DrawItemEventArgs e, Rectangle bounds, optional Boolean focused)`

<a id="t-itheme"></a>
### `ITheme` - interface

- `public UIComponent UIComponent` (get)
- `public abstract Void ApplyTheme(Control control)`

<a id="t-ithemecustom"></a>
### `IThemeCustom` - interface

- `public ThemeControlDefinition ControlDefinition` (get)

<a id="t-tabrendererex"></a>
### `TabRendererEx` - static class

- `public static Void DrawTabItem(Graphics g, Rectangle bounds, TabItemState state)`

<a id="t-themebinding"></a>
### `ThemeBinding` - static class

- `public static Void AttachTheme(Control control, ITheme theme)`
- `public static ITheme GetAttachedTheme(Control control)`

<a id="t-themeextensions"></a>
### `ThemeExtensions` - static class

- `public static Boolean InvokeAction(Action action, optional Boolean isDefaultAction)`
- `public static Void InvokeAction(Action defaultAction, Action darkModeAction)`
- `public static TResult InvokeFunc(Func<TResult> defaultFunc, Func<TResult> darkModeFunc)`
- `public static Void ListView_DrawColumnHeader(Object sender, DrawListViewColumnHeaderEventArgs e)`
- `public static String ReplaceWebColors(String webPage)`
- `public static Void SetComboBoxButton(Button button)`
- `public static Void SetContentColor(Control control)`
- `public static Void SetSidePanelColor(Control control)`
- `public static Void SetTreeViewColor(TreeView treeView)`
- `public static Void SetWindowColor(Control control)`
- `public static Void Theme(Control control)`
- `public static Void ThemeControl(Control control)`

<a id="t-thememanager"></a>
### `ThemeManager` - class

- `public new ThemeManager()`
- `public static Boolean IsDarkModeEnabled` (get)
- `public static Void Initialize(Themes theme)`

<a id="t-themes"></a>
### `Themes` - enum

**Values** (2):

- Default, Dark

<a id="t-uicomponent"></a>
### `UIComponent` - enum

**Values** (4):

- None, SidePanel, Content, Window

<a id="t-visualstylerendererex"></a>
### `VisualStyleRendererEx` - static class

- `public static Void DrawThemeBackground(VisualStyleRenderer vsr, IDeviceContext dc, Rectangle bounds)`
- `public static Void DrawThemeText(VisualStyleRenderer vsr, FontDC dc, Rectangle bounds, String textToDraw)`
- `public static Void DrawThemeText(VisualStyleRenderer vsr, FontDC dc, Rectangle bounds, String textToDraw, Boolean drawDisabled, TextFormatFlags flags)`
- `public static Color GetThemeColor(VisualStyleRenderer vsr, ColorProperty property)`

---

[Back to the menu](../README.md)
