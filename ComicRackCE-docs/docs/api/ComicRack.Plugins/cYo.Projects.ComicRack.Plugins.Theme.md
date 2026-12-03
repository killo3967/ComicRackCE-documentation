[API menu](../README.md) | `ComicRack.Plugins`

# `cYo.Projects.ComicRack.Plugins.Theme`

- Types: 2 of 2 in the namespace

<a id="t-ithemeplugin"></a>
### `IThemePlugin` - interface (implements ITheme)

- `public Themes CurrentTheme` (get)
- `public Boolean IsDarkModeEnabled` (get)
- `public ToolStripRenderer ToolStripRenderer` (get)

<a id="t-themeplugin"></a>
### `ThemePlugin` - class (implements IThemePlugin, ITheme)

- `public Themes CurrentTheme` (get)
- `public static ThemePlugin Default` (get)
- `public Boolean IsDarkModeEnabled` (get)
- `public ToolStripRenderer ToolStripRenderer` (get)
- `public UIComponent UIComponent` (get/set)
- `public virtual Void ApplyTheme(optional Control control)`
- `public static Void Register(Themes theme)`

---

[Back to the menu](../README.md)
