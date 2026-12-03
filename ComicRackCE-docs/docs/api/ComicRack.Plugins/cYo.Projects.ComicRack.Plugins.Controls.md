[API menu](../README.md) | `ComicRack.Plugins`

# `cYo.Projects.ComicRack.Plugins.Controls`

- Types: 3 of 3 in the namespace

<a id="t-htmlcomicpagecontrol"></a>
### `HtmlComicPageControl` - class : ComicPageControl (implements ITheme)

- `public new HtmlComicPageControl()`
- `public Func<ComicBook[], String> InfoFunction` (get/set)
- `public Action<String> SaveConfigFunction` (get/set)
- `public HtmlComicPageControl.ScriptProvider Script` (get)
- `public String ScriptConfig` (get/set)
- `public Object ScriptEngine` (get/set)
- `protected virtual Void Dispose(Boolean disposing)`
- `protected virtual Void OnShowInfo(IEnumerable<ComicBook> books)`

<a id="t-scriptprovider"></a>
### `HtmlComicPageControl.ScriptProvider` - class

- `public new HtmlComicPageControl.ScriptProvider()`
- `public Object ComicRack` (get/set)
- `public String Config` (get/set)

<a id="t-uicomicpagecontrol"></a>
### `UIComicPageControl` - class : ComicPageControl (implements ITheme)

- `public new UIComicPageControl(Control c)`
- `public Func<Control> CreatePlugin` (get/set)
- `public Control Plugin` (get/set)
- `protected virtual Void Dispose(Boolean disposing)`
- `protected virtual Void OnShowInfo(IEnumerable<ComicBook> books)`
- `protected virtual Boolean ProcessKeyPreview(ref Message& m)`

---

[Back to the menu](../README.md)
