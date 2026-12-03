[API menu](../README.md) | `cYo.Common`

# `cYo.Common.Win32`

- Types: 33 of 33 in the namespace

<a id="t-alternatedatastreamfile"></a>
### `AlternateDataStreamFile` - static class

- `public static StreamWriter AppendText(String path, String stream)`
- `public static FileStream Create(String path, String stream, Int32 bufferSize)`
- `public static FileStream Create(String path, String stream)`
- `public static StreamWriter CreateText(String path, String stream)`
- `public static Void Delete(String path, String stream)`
- `public static Boolean Exists(String path, String stream)`
- `public static IEnumerable<String> GetStreams(String path)`
- `public static FileStream Open(String path, String stream)`
- `public static FileStream OpenRead(String path, String stream)`
- `public static StreamReader OpenText(String path, String stream)`
- `public static FileStream OpenWrite(String path, String stream)`

<a id="t-bitmapcursor"></a>
### `BitmapCursor` - static class

- `public static IBitmapCursor Create(Bitmap bitmap)`
- `public static IBitmapCursor Create(Bitmap bitmap, Point hotSpot)`
- `public static IBitmapCursor Create(Bitmap bitmap, Cursor overlayCursor, Point hotSpot)`

<a id="t-bitmapcursoroverlayeffect"></a>
### `BitmapCursorOverlayEffect` - enum

**Values** (2):

- None, Plus

<a id="t-dataobjectex"></a>
### `DataObjectEx` - class : DataObject

- `public new DataObjectEx()`
- `public virtual Object GetData(String format, Boolean autoConvert)`
- `protected virtual Void OnWriteVirtualFile(Stream s, DataObjectEx.VirtualFileItem vfi)`
- `public Void SetFile(String fileName, Action<Stream> handler)`
- `public Void SetFile(DataObjectEx.VirtualFileItem vfi)`

<a id="t-virtualfileitem"></a>
### `DataObjectEx.VirtualFileItem` - class

- `public new DataObjectEx.VirtualFileItem(String fileName, Int64 fileSize, DateTime writeTime)`
- `public new DataObjectEx.VirtualFileItem(String fileName)`
- `public String FileName` (get/set)
- `public Int64 FileSize` (get/set)
- `public Object Tag` (get/set)
- `public DateTime WriteTime` (get/set)
- `protected virtual Void OnWriteData(DataObjectEx.VirtualFileItemWriteEventArgs e)`
- `public Void Write(Stream s)`

<a id="t-virtualfileitemwriteeventargs"></a>
### `DataObjectEx.VirtualFileItemWriteEventArgs` - class : EventArgs

- `public new DataObjectEx.VirtualFileItemWriteEventArgs(Stream stream)`
- `public Stream Stream` (get)

<a id="t-executeprocess"></a>
### `ExecuteProcess` - static class

- `public static ExecuteProcess.Result Execute(String application, String parameters, ExecuteProcess.Options options)`
- `public static ExecuteProcess.Result Execute(String commandLine, ExecuteProcess.Options options)`
- `public static ExecuteProcess.Result Execute(String commandLine)`
- `public static ExecuteProcess.Result Execute(String application, String parameters, Byte[] inputData, String currentDirectory, ExecuteProcess.Options options)`
- `public static ExecuteProcess.Result Execute(String application, String parameters, String currentDirectory, ExecuteProcess.Options options)`
- `public static ExecuteProcess.Result Execute(String application, String parameters, String currentDirectory)`

<a id="t-options"></a>
### `ExecuteProcess.Options` - enum

**Values** (4):

- None, StoreOutput, EnableWindow, EnableAppStartingCursor

<a id="t-result"></a>
### `ExecuteProcess.Result` - class

- `public new ExecuteProcess.Result(Int32 exitCode, Byte[] output)`
- `public String ConsoleText` (get)
- `public Int32 ExitCode` (get)
- `public Byte[] Output` (get)

<a id="t-fileexplorer"></a>
### `FileExplorer` - static class

- `public static Boolean OpenFolder(String folderPath, optional Boolean useAPI)`
- `public static Boolean OpenFolderAndSelect(String path, optional Boolean useAPI)`

<a id="t-filemethods"></a>
### `FileMethods` - static class

- `public static String GetShortName(String path)`

<a id="t-filesystemenumerable"></a>
### `FileSystemEnumerable` - class

- `public new FileSystemEnumerable(String path, String findMask, FileSystemEnumeratorType entryType)`
- `public new FileSystemEnumerable(String path, String findMask)`
- `public new FileSystemEnumerable(String path, FileSystemEnumeratorType entryType)`
- `public new FileSystemEnumerable(String path)`
- `public virtual IEnumerator<String> GetEnumerator()`

<a id="t-filesystemenumeratortype"></a>
### `FileSystemEnumeratorType` - enum

**Values** (5):

- Folder, File, IncludeSystem, IncludeHidden, AttributeMask

<a id="t-fontdc"></a>
### `FontDC` - class : DisposableObject

- `public new FontDC(Graphics g, Font font)`
- `public new FontDC(Graphics g)`
- `public Font Font` (get/set)
- `protected virtual Void Dispose(Boolean disposing)`
- `public virtual IntPtr GetHdc()`
- `public virtual Void ReleaseHdc()`

<a id="t-ibitmapcursor"></a>
### `IBitmapCursor` - interface

- `public Bitmap Bitmap` (get/set)
- `public Boolean BitmapOwned` (get/set)
- `public Cursor Cursor` (get)
- `public Point HotSpot` (get/set)
- `public Cursor OverlayCursor` (get/set)
- `public BitmapCursorOverlayEffect OverlayEffect` (get/set)

<a id="t-idleprocess"></a>
### `IdleProcess` - static class

- `public static Boolean AddIdleAction(Control form, Func<Control, Boolean> action, optional String key)`
- `public static Boolean AddIdleAction(Control form, Action<Control> action, optional String key, optional Boolean continuous)`
- `public static Boolean AddIdleAction(Control form, Action action, optional String key, optional Boolean continuous)`
- `public static Void RaiseIdle()`
- `public static Boolean ShouldProcess(Form f)`

<a id="t-keyboard"></a>
### `Keyboard` - static class

- `public static String GetLocalizedKeyName(Keys key)`

<a id="t-memoryinfo"></a>
### `MemoryInfo` - static class

- `public static Int64 AvailablePhysicalMemory` (get)
- `public static Int32 CpuSpeedInHz` (get)
- `public static Int64 InstalledPhysicalMemory` (get)

<a id="t-powerrequest"></a>
### `PowerRequest` - class

- `public new PowerRequest(String reason)`
- `public static Boolean IsAvailable` (get)
- `public Void ClearRequest(PowerRequestType type)`
- `protected virtual Void Dispose(Boolean disposing)`
- `public virtual Void Dispose()`
- `public Void SetRequest(PowerRequestType type)`

<a id="t-powerrequesthandle"></a>
### `PowerRequest.PowerRequestHandle` - class : SafeHandleMinusOneIsInvalid

- `protected virtual Boolean ReleaseHandle()`

<a id="t-powerrequesttype"></a>
### `PowerRequestType` - enum

**Values** (4):

- DisplayRequired, SystemRequired, AwayModeRequired, ExecutionRequired

<a id="t-shellfile"></a>
### `ShellFile` - static class

- `public static FileOperationsAPI DeleteAPI` (get/set)
- `public static Void DeleteFile(String[] files)`
- `public static Void DeleteFile(ShellFileDeleteOptions options, String[] files)`
- `public static Void DeleteFile(IWin32Window window, ShellFileDeleteOptions options, String[] files)`

<a id="t-shellfiledeleteoptions"></a>
### `ShellFileDeleteOptions` - enum

**Values** (3):

- None, NoRecycleBin, Confirmation

<a id="t-shellfolder"></a>
### `ShellFolder` - class : DisposableObject

- `public new ShellFolder()`
- `public new ShellFolder(Environment.SpecialFolder specialFolder)`
- `public new ShellFolder(String fullPath)`
- `public new ShellFolder(ShellPidl pidl)`
- `public Object Interface` (get)
- `public ShellPidl Pidl` (get)
- `public Void Close()`
- `protected virtual Void Dispose(Boolean disposing)`
- `public List<ShellPidl> GetChildren(Boolean showHiddenObjects, Boolean showNonFolders, Boolean optimized)`
- `public Void Open(ShellPidl pidl)`
- `public Void Open(Environment.SpecialFolder specialFolder)`
- `public Void Open(String fullPath)`

<a id="t-shellicon"></a>
### `ShellIcon` - static class

- `public static Icon GetFolderIcon(String path, ShellIconType iconType)`

<a id="t-shellicontype"></a>
### `ShellIconType` - enum

**Values** (5):

- None, Open, Large, Link, Directory

<a id="t-shellpidl"></a>
### `ShellPidl` - class : DisposableObject

- `public new ShellPidl()`
- `public new ShellPidl(IntPtr pidl)`
- `public new ShellPidl(IntPtr parentPidl, IntPtr pidl, Int32 attr)`
- `public new ShellPidl(Environment.SpecialFolder specialFolder)`
- `public new ShellPidl(String fullPath)`
- `public Boolean CanCopy` (get)
- `public Boolean CanDelete` (get)
- `public Boolean CanMove` (get)
- `public Boolean CanRename` (get)
- `public String DisplayName` (get)
- `public Boolean HasSubfolders` (get)
- `public Int32 IconIndex` (get)
- `public String IconKey` (get)
- `public Boolean IsBrowsable` (get)
- `public Boolean IsCompressed` (get)
- `public Boolean IsControlPanel` (get)
- `public Boolean IsDesktop` (get)
- `public Boolean IsEncrypted` (get)
- `public Boolean IsFileSystem` (get)
- `public Boolean IsFolder` (get)
- `public Boolean IsGhosted` (get)
- `public Boolean IsHidden` (get)
- `public Boolean IsLink` (get)
- `public Boolean IsNetwork` (get)
- `public Boolean IsReadOnly` (get)
- `public Boolean IsRecycleBin` (get)
- `public Boolean IsRemovable` (get)
- `public Boolean IsShared` (get)
- `public Boolean IsSlow` (get)
- `public String PhysicalPath` (get)
- `public IntPtr Pidl` (get)
- `public String TypeName` (get)
- `public virtual Object Clone()`
- `public Void Close()`
- `public virtual Int32 CompareTo(Object obj)`
- `protected virtual Void Dispose(Boolean disposing)`
- `public virtual Boolean Equals(Object obj)`
- `public List<ShellPidl> GetAncestors()`
- `public virtual Int32 GetHashCode()`
- `public Image GetImage(ShellIconType iconType)`
- `public ShellPidl GetParentFolder()`
- `public Void Open(IntPtr pidl)`
- `public Void Open(String fullPath)`
- `public Void Open(Environment.SpecialFolder specialFolder)`
- `public Void Open(IntPtr parentPidl, IntPtr pidl, Int32 attr)`

<a id="t-shellregister"></a>
### `ShellRegister` - static class

- `public static Boolean CanRegisterShell` (get)
- `public static RegistryKey ClassesRoot` (get)
- `public static Boolean IsFileOpenInUse(String typeId, String docExtension)`
- `public static Boolean IsFileOpenRegistered(String typeId, String docExtension)`
- `public static Boolean IsFileOpenWithRegistered(String docExtension, String appPath, String typeId)`
- `public static Boolean IsFileOpenWithRegistered(String docExtension, String typeId)`
- `public static Void RefreshShell()`
- `public static Void RegisterFileCommand(String docExtension, String verbName, String menuText, String appPath, String commandParameters)`
- `public static Void RegisterFileCommand(String docExtension, String menuText, String commandParameters)`
- `public static Void RegisterFileCommand(String docExtension, String verbName, String menuText, String commandParameters)`
- `public static Void RegisterFileCommand(String docExtension, String menuText)`
- `public static Void RegisterFileOpen(String typeId, String docExtension, String docName, String appPath, String iconPath)`
- `public static Void RegisterFileOpen(String typeId, String docExtension, String docName, Int32 icon)`
- `public static Void RegisterFileOpenWith(String docExtension, String typeId)`
- `public static Void RegisterFileOpenWith(String docExtension, String appPath, String friendlyName, String typeId)`
- `public static Void UnregisterFileOpen(String typeId, String docExtension)`
- `public static Void UnregisterFileOpenWith(String docExtension, String appPath, String typeId)`
- `public static Void UnregisterFileOpenWith(String docExtension, String typeId)`

<a id="t-truevisibility"></a>
### `TrueVisibility` - static class

- `public static Boolean IsVisibleSet(Control c)`

<a id="t-usercredentialsdialog"></a>
### `UserCredentialsDialog` - class : CommonDialog

- `public new UserCredentialsDialog(optional String target, optional String caption, optional String message, optional Image banner)`
- `public Image Banner` (get/set)
- `public String Caption` (get/set)
- `public String Domain` (get/set)
- `public UserCredentialsDialogFlags Flags` (get/set)
- `public String Message` (get/set)
- `public SecureString Password` (get/set)
- `public Boolean SaveChecked` (get/set)
- `public String Target` (get/set)
- `public String User` (get/set)
- `public Void ConfirmCredentials(Boolean confirm)`
- `protected virtual Void Dispose(Boolean disposing)`
- `public String PasswordToString()`
- `public virtual Void Reset()`
- `protected virtual Boolean RunDialog(IntPtr hwndOwner)`

<a id="t-usercredentialsdialogflags"></a>
### `UserCredentialsDialogFlags` - enum

**Values** (19):

- None, IncorrectPassword, DoNotPersist, RequestAdministrator, ExcludesCertificates,
  RequireCertificate, ShowSaveCheckbox, AlwaysShowUI, RequireSmartCard, PasswordOnlyOk,
  ValidateUsername, CompleteUserName, Persist, ServerCredential, ExpectConfirmation,
  GenericCredentials, Default, UsernameTargetCredentials, KeepUsername

<a id="t-uxtheme"></a>
### `UXTheme` - static class

- `public static Boolean IsDarkModeSupported` (field)
- `public static Void Initialize()`
- `public static Void SetComboBoxTheme(IntPtr hwnd)`
- `public static Void SetControlTheme(IntPtr hwnd, optional String themeClass, optional String subClass)`
- `public static Void SetListViewTheme(IntPtr hwnd)`
- `public static Void SetTabControlTheme(IntPtr hwnd)`
- `public static Void SetWindowTheme(IntPtr hwnd)`

<a id="t-variableheighttreenode"></a>
### `VariableHeightTreeNode` - static class

- `public static Int32 GetHeight(TreeNode tn)`
- `public static Void SetHeight(TreeNode tn, Int32 height)`

---

[Back to the menu](../README.md)
