[API menu](../README.md) | `cYo.Common.Windows`

# `cYo.Common.Windows`

- Types: 11 of 11 in the namespace

<a id="t-commandkey"></a>
### `CommandKey` - enum

**Values** (111):

- None, Tab, Enter, Escape, Space, PageUp, PageDown, End, Home, Left, Up, Right, Down, D0, D1,
  D2, D3, D4, D5, D6, D7, D8, D9, A, B, C, D, E, F, G, H, I, J, K, L, M, N, O, P, Q, R, S, T,
  U, V, W, X, Y, Z, NumPad0, NumPad1, NumPad2, NumPad3, NumPad4, NumPad5, NumPad6, NumPad7,
  NumPad8, NumPad9, Multiply, Add, Subtract, Decimal, Divide, MediaNextTrack,
  MediaPreviousTrack, MediaStop, MediaPlayPause, Zoom, MouseLeft, MouseDoubleLeft, MouseMiddle,
  MouseDoubleMiddle, MouseRight, MouseDoubleRight, MouseButton4, MouseDoubleButton4,
  MouseButton5, MouseDoubleButton5, MouseWheelUp, MouseWheelDown, MouseTiltRight,
  MouseTiltLeft, Gesture1, Gesture2, Gesture3, Gesture4, Gesture5, Gesture6, Gesture7,
  Gesture8, Gesture9, GestureDouble1, GestureDouble2, GestureDouble3, GestureDouble4,
  GestureDouble5, GestureDouble6, GestureDouble7, GestureDouble8, GestureDouble9, TouchTap,
  TouchDoubleTap, TouchPressAndTap, TouchTwoFingerTap, FlickLeft, FlickRight, Shift, Ctrl, Alt,
  Modifiers

<a id="t-commandkeyextension"></a>
### `CommandKeyExtension` - static class

- `public static Boolean IsMouseButton(CommandKey key)`

<a id="t-contexthelp"></a>
### `ContextHelp` - class

- `public new ContextHelp(String helpPath)`
- `public String HelpName` (get)
- `public String HelpPath` (get/set)
- `public IEnumerable<String> HelpSystems` (get)
- `public Dictionary<String, String> Lookup` (get/set)
- `public Boolean ShowKey` (get/set)
- `public Dictionary<String, String> Variables` (get)
- `public Boolean Execute(String lookup)`
- `public IEnumerable<ToolStripItem> GetCustomHelpMenu()`
- `public Void Initialize()`
- `public Boolean Load(String help)`
- `public static Void StartDocument(String document)`
- `public static Void StartProgram(String exe, String commandLine)`

<a id="t-controlextensions"></a>
### `ControlExtensions` - static class

- `public static Void BeginInvoke(Control control, Action action, optional Boolean catchErrors)`
- `public static Boolean BeginInvokeIfRequired(Control control, Action action, optional Boolean catchErrors)`
- `public static Control Clone(Control controlToClone)`
- `public static Void Invoke(Control control, Action action)`
- `public static Boolean InvokeIfRequired(Control control, Action action)`
- `public static Control TopParent(Control c)`

<a id="t-keyboardcommand"></a>
### `KeyboardCommand` - class

- `protected new KeyboardCommand(Image image, String id, String group, String text, CommandKey[] keys)`
- `public new KeyboardCommand(Image image, String id, String group, String text, Action<CommandKey> method, CommandKey[] keys)`
- `public new KeyboardCommand(Image image, String id, String group, String text, Action method, CommandKey[] keys)`
- `public new KeyboardCommand(String id, String group, String text, Action method, CommandKey[] keys)`
- `public new KeyboardCommand(KeyboardCommand copy)`
- `public String Group` (get)
- `public String Id` (get)
- `public Image Image` (get)
- `public CommandKey[] Keyboard` (get)
- `public String KeyList` (get/set)
- `public String KeyNames` (get)
- `public String Text` (get)
- `public static Int32 NumberOfKeys` (field)
- `public static String GetKeyName(CommandKey key)`
- `public Boolean Handles(CommandKey key)`
- `public Void Invoke(CommandKey key)`
- `public static Boolean IsKeyValue(CommandKey key)`

<a id="t-keyboardshortcuts"></a>
### `KeyboardShortcuts` - class

- `public new KeyboardShortcuts()`
- `public new KeyboardShortcuts(KeyboardShortcuts copy)`
- `public List<KeyboardCommand> Commands` (get)
- `public virtual Object Clone()`
- `public KeyboardCommand FindCommandByKey(String key)`
- `public IEnumerable<StringPair> GetKeyMapping()`
- `public Boolean HandleKey(CommandKey key)`
- `public Boolean HandleKey(Keys k)`
- `public Boolean HandleKey(CommandKey key, Keys modifiers)`
- `public Boolean HandleKey(CommandKey key, CommandKey modifiers)`
- `public Boolean HandleKey(MouseButtons button, Boolean doubleClick, Boolean isTouch)`
- `public Void SetKeyMapping(IEnumerable<StringPair> list)`

<a id="t-listboxskinner"></a>
### `ListBoxSkinner` - class : Component

- `public new ListBoxSkinner(ListBox listBox)`
- `protected virtual Void Dispose(Boolean disposing)`

<a id="t-localizeutility"></a>
### `LocalizeUtility` - static class

- `public static String GetText(Control control, String key, String value)`
- `public static Void Localize(Control control, String controlName, IContainer components)`
- `public static Void Localize(Control control, IContainer components)`
- `public static Void Localize(TR tr, ToolStripItemCollection tsic)`
- `public static Void Localize(TR tr, ToolStrip ts)`
- `public static Void Localize(TR tr, ToolStripItem tsi)`
- `public static Void Localize(TR tr, ComboBox cb)`
- `public static Void Localize(TR tr, Control c)`
- `public static String LocalizeEnum(Type enumType, Int32 value)`
- `public static Void UpdateRightToLeft(Form f)`

<a id="t-nativelibraryhelper"></a>
### `NativeLibraryHelper` - class

- `public new NativeLibraryHelper(optional String lpPathName)`
- `public Boolean LibraryLoadStatus` (get/set)
- `public static Boolean RegisterDirectory(optional String lpPathName)`

<a id="t-osversionex"></a>
### `OsVersionEx` - static class

- `public static Boolean IsWindows10_1507OrGreater()`
- `public static Boolean IsWindows10_1607OrGreater()`
- `public static Boolean IsWindows10_1703OrGreater()`
- `public static Boolean IsWindows10_1709OrGreater()`
- `public static Boolean IsWindows10_18030rGreater()`
- `public static Boolean IsWindows11_22H2OrGreater()`
- `public static Boolean IsWindows11_OrGreater()`
- `public static Boolean IsWindows8_1OrGreater()`
- `public static Boolean IsWindows8OrGreater()`

<a id="t-screenextension"></a>
### `ScreenExtension` - static class

- `public static Boolean IsLandscape(Screen screen)`
- `public static Boolean IsPortrait(Screen screen)`

---

[Back to the menu](../README.md)
