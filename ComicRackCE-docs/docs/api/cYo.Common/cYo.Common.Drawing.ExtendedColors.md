[API menu](../README.md) | `cYo.Common`

# `cYo.Common.Drawing.ExtendedColors`

- Types: 6 of 6 in the namespace

<a id="t-collectionextensions"></a>
### `CollectionExtensions` - static class

- `public static TVal TryGet(IReadOnlyDictionary<TKey, TVal> dict, TKey key, TVal defaultValue)`
- `public static TVal TryGet(IDictionary<TKey, TVal> dict, TKey key)`

<a id="t-knowncolortableex"></a>
### `KnownColorTableEx` - class

- `public new KnownColorTableEx()`
- `public HashSet<KnownColor> KnownColors` readonly (field)
- `public Int32 GetColor(KnownColor knownColor)`
- `public Int32 GetOriginalColor(KnownColor knownColor)`
- `public static Color GetSystemColor(KnownColor color)`
- `public static UInt32 GetSystemColorArgb(KnownColor color)`
- `public Void Initialize(optional Boolean useAlternateColors)`
- `public Void Load(IReadOnlyDictionary<Int32, Int32> saved)`
- `public Void Reset(KnownColor color)`
- `public Void ResetAll()`
- `public IReadOnlyDictionary<Int32, Int32> Save()`
- `public Void SetColor(KnownColor knownColor, Int32 argb)`

<a id="t-professionalcolortableex"></a>
### `ProfessionalColorTableEx` - class : ProfessionalColorTable

- `public new ProfessionalColorTableEx()`
- `public Color ButtonCheckedGradientBegin` (get)
- `public Color ButtonCheckedGradientEnd` (get)
- `public Color ButtonCheckedGradientMiddle` (get)
- `public Color ButtonCheckedHighlight` (get)
- `public Color ButtonCheckedHighlightBorder` (get)
- `public Color ButtonPressedBorder` (get)
- `public Color ButtonPressedGradientBegin` (get)
- `public Color ButtonPressedGradientEnd` (get)
- `public Color ButtonPressedGradientMiddle` (get)
- `public Color ButtonPressedHighlight` (get)
- `public Color ButtonPressedHighlightBorder` (get)
- `public Color ButtonSelectedBorder` (get)
- `public Color ButtonSelectedGradientBegin` (get)
- `public Color ButtonSelectedGradientEnd` (get)
- `public Color ButtonSelectedGradientMiddle` (get)
- `public Color ButtonSelectedHighlight` (get)
- `public Color ButtonSelectedHighlightBorder` (get)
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
- `public Color StatusStripBorder` (get)
- `public Color StatusStripGradientBegin` (get)
- `public Color StatusStripGradientEnd` (get)
- `public Color ToolStripBorder` (get)
- `public Color ToolStripContentPanelGradientBegin` (get)
- `public Color ToolStripContentPanelGradientEnd` (get)
- `public Color ToolStripDropDownBackground` (get)
- `public Color ToolStripGradientBegin` (get)
- `public Color ToolStripGradientEnd` (get)
- `public Color ToolStripGradientMiddle` (get)
- `public Color ToolStripPanelGradientBegin` (get)
- `public Color ToolStripPanelGradientEnd` (get)

<a id="t-systembrushesex"></a>
### `SystemBrushesEx` - static class

- `public static Brush ActiveBorder` (get)
- `public static Brush ActiveCaption` (get)
- `public static Brush ActiveCaptionText` (get)
- `public static Brush AppWorkspace` (get)
- `public static Brush ButtonFace` (get)
- `public static Brush ButtonHighlight` (get)
- `public static Brush ButtonShadow` (get)
- `public static Brush Control` (get)
- `public static Brush ControlDark` (get)
- `public static Brush ControlDarkDark` (get)
- `public static Brush ControlLight` (get)
- `public static Brush ControlLightLight` (get)
- `public static Brush ControlText` (get)
- `public static Brush Desktop` (get)
- `public static Brush GradientActiveCaption` (get)
- `public static Brush GradientInactiveCaption` (get)
- `public static Brush GrayText` (get)
- `public static Brush Highlight` (get)
- `public static Brush HighlightText` (get)
- `public static Brush HotTrack` (get)
- `public static Brush InactiveBorder` (get)
- `public static Brush InactiveCaption` (get)
- `public static Brush InactiveCaptionText` (get)
- `public static Brush Info` (get)
- `public static Brush InfoText` (get)
- `public static Brush Menu` (get)
- `public static Brush MenuBar` (get)
- `public static Brush MenuHighlight` (get)
- `public static Brush MenuText` (get)
- `public static Brush ScrollBar` (get)
- `public static Brush Window` (get)
- `public static Brush WindowFrame` (get)
- `public static Brush WindowText` (get)
- `public static Brush FromSystemColor(Color c)`
- `public static Void Reset()`

<a id="t-systemcolorsex"></a>
### `SystemColorsEx` - static class

- `public static Color ActiveBorder` (get)
- `public static Color ActiveCaption` (get)
- `public static Color ActiveCaptionText` (get)
- `public static Color AppWorkspace` (get)
- `public static Color ButtonFace` (get)
- `public static Color ButtonHighlight` (get)
- `public static Color ButtonShadow` (get)
- `public static Color Control` (get)
- `public static Color ControlDark` (get)
- `public static Color ControlDarkDark` (get)
- `public static Color ControlLight` (get)
- `public static Color ControlLightLight` (get)
- `public static Color ControlText` (get)
- `public static Color Desktop` (get)
- `public static Color GradientActiveCaption` (get)
- `public static Color GradientInactiveCaption` (get)
- `public static Color GrayText` (get)
- `public static Color Highlight` (get)
- `public static Color HighlightText` (get)
- `public static Color HotTrack` (get)
- `public static Color InactiveBorder` (get)
- `public static Color InactiveCaption` (get)
- `public static Color InactiveCaptionText` (get)
- `public static Color Info` (get)
- `public static Color InfoText` (get)
- `public static Color Menu` (get)
- `public static Color MenuBar` (get)
- `public static Color MenuHighlight` (get)
- `public static Color MenuText` (get)
- `public static Color ScrollBar` (get)
- `public static Boolean UseAlternativeColorSet` (get/set)
- `public static Color Window` (get)
- `public static Color WindowFrame` (get)
- `public static Color WindowText` (get)

<a id="t-systempensex"></a>
### `SystemPensEx` - static class

- `public static Pen ActiveBorder` (get)
- `public static Pen ActiveCaption` (get)
- `public static Pen ActiveCaptionText` (get)
- `public static Pen AppWorkspace` (get)
- `public static Pen ButtonFace` (get)
- `public static Pen ButtonHighlight` (get)
- `public static Pen ButtonShadow` (get)
- `public static Pen Control` (get)
- `public static Pen ControlDark` (get)
- `public static Pen ControlDarkDark` (get)
- `public static Pen ControlLight` (get)
- `public static Pen ControlLightLight` (get)
- `public static Pen ControlText` (get)
- `public static Pen Desktop` (get)
- `public static Pen GradientActiveCaption` (get)
- `public static Pen GradientInactiveCaption` (get)
- `public static Pen GrayText` (get)
- `public static Pen Highlight` (get)
- `public static Pen HighlightText` (get)
- `public static Pen HotTrack` (get)
- `public static Pen InactiveBorder` (get)
- `public static Pen InactiveCaption` (get)
- `public static Pen InactiveCaptionText` (get)
- `public static Pen Info` (get)
- `public static Pen InfoText` (get)
- `public static Pen Menu` (get)
- `public static Pen MenuBar` (get)
- `public static Pen MenuHighlight` (get)
- `public static Pen MenuText` (get)
- `public static Pen ScrollBar` (get)
- `public static Pen Window` (get)
- `public static Pen WindowFrame` (get)
- `public static Pen WindowText` (get)
- `public static Pen FromSystemColor(Color c)`
- `public static Void Reset()`

---

[Back to the menu](../README.md)
