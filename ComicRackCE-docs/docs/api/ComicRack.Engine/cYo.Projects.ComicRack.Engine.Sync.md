[API menu](../README.md) | `ComicRack.Engine`

# `cYo.Projects.ComicRack.Engine.Sync`

- Types: 24 of 24 in the namespace

<a id="t-devicecapabilites"></a>
### `DeviceCapabilites` - enum

**Values** (2):

- None, WebP

<a id="t-deviceinfo"></a>
### `DeviceInfo` - class

- `public new DeviceInfo(IDictionary<String, String> values)`
- `public Int32 BookSyncLimit` (get/set)
- `public DeviceCapabilites Capabilites` (get)
- `public String DeviceHash` (get)
- `public SyncAppEdition Edition` (get)
- `public String Key` (get)
- `public String Manufacturer` (get)
- `public String Model` (get)
- `public String Name` (get)
- `public PointF ScreenDpi` (get)
- `public SizeF ScreenPhysicalSize` (get)
- `public Size ScreenPixelSize` (get)
- `public String SerialNumber` (get)
- `public Int32 Version` (get)

<a id="t-devicesyncerror"></a>
### `DeviceSyncError` - class

- `public new DeviceSyncError()`
- `public new DeviceSyncError(String name, String message)`
- `public String Message` (get)
- `public String Name` (get)

<a id="t-devicesyncfactory"></a>
### `DeviceSyncFactory` - static class

- `public static IEnumerable<IPAddress> ExtraWifiDeviceAddresses` (get)
- `public static ISyncProvider Create(String deviceKey)`
- `public static IEnumerable<ISyncProvider> Discover()`
- `public static IEnumerable<ISyncProvider> Discover(IEnumerable<IPAddress> adresses)`
- `public static IEnumerable<IPAddress> ParseWifiAddressList(String addresses)`
- `public static Void SetExtraWifiDeviceAddresses(String addresses)`

<a id="t-devicesyncsettings"></a>
### `DeviceSyncSettings` - class

- `public new DeviceSyncSettings()`
- `public new DeviceSyncSettings(DeviceSyncSettings sds)`
- `public DeviceSyncSettings.SharedListSettings DefaultListSettings` (get/set)
- `public String DeviceKey` (get/set)
- `public String DeviceName` (get/set)
- `public SmartList<DeviceSyncSettings.SharedList> Lists` (get)
- `public static String ClipboardFormat` (field)
- `public virtual Boolean Equals(Object obj)`
- `public virtual Int32 GetHashCode()`

<a id="t-limittype"></a>
### `DeviceSyncSettings.LimitType` - enum

**Values** (3):

- Books, MB, GB

<a id="t-listsort"></a>
### `DeviceSyncSettings.ListSort` - enum

**Values** (7):

- Random, Series, AlternateSeries, Published, Added, StoryArc, ListOrder

<a id="t-sharedlist"></a>
### `DeviceSyncSettings.SharedList` - class : DeviceSyncSettings.SharedListSettings

- `public new DeviceSyncSettings.SharedList()`
- `public new DeviceSyncSettings.SharedList(DeviceSyncSettings.SharedList other)`
- `public new DeviceSyncSettings.SharedList(Guid listId, DeviceSyncSettings.SharedListSettings other)`
- `public Guid ListId` (get/set)

<a id="t-sharedlistsettings"></a>
### `DeviceSyncSettings.SharedListSettings` - class

- `public new DeviceSyncSettings.SharedListSettings()`
- `public new DeviceSyncSettings.SharedListSettings(DeviceSyncSettings.SharedListSettings other)`
- `public Boolean KeepLastRead` (get/set)
- `public Boolean Limit` (get/set)
- `public Int32 LimitValue` (get/set)
- `public DeviceSyncSettings.LimitType LimitValueType` (get/set)
- `public DeviceSyncSettings.ListSort ListSortType` (get/set)
- `public Boolean OnlyChecked` (get/set)
- `public Boolean OnlyUnread` (get/set)
- `public Boolean OptimizePortable` (get/set)
- `public Boolean Sort` (get/set)

<a id="t-diskdrivesyncprovider"></a>
### `DiskDriveSyncProvider` - class : SyncProviderBase (implements ISyncProvider)

- `public new DiskDriveSyncProvider(String rootPath, optional String deviceKey)`
- `protected virtual Void DeleteFile(String fileName)`
- `protected virtual Boolean FileExists(String file)`
- `protected virtual IEnumerable<String> GetFileList()`
- `protected virtual Int64 GetFreeSpace()`
- `public static IEnumerable<DriveInfo> GetRemoveableDrives()`
- `protected virtual Void OnCompleted()`
- `protected virtual Void OnStart()`
- `protected virtual Stream ReadFile(String fileName)`
- `protected virtual Void WriteFile(String file, Stream data)`

<a id="t-extrasyncinformation"></a>
### `ExtraSyncInformation` - class

- `public new ExtraSyncInformation()`
- `public Boolean BookmarksChanged` (get/set)
- `public Boolean CheckChanged` (get/set)
- `public Boolean DataChanged` (get/set)
- `public Boolean InformationChanged` (get/set)
- `public Boolean PageTypesChanged` (get/set)
- `public Boolean ReadingStateChanged` (get/set)

<a id="t-isyncprovider"></a>
### `ISyncProvider` - interface

- `public DeviceInfo Device` (get)
- `public abstract Void Add(ComicBook book, Boolean optimize, IPagePool pagePool, Action working, Action start, Action completed)`
- `public abstract Void Completed()`
- `public abstract IEnumerable<ComicBook> GetBooks()`
- `public abstract Boolean Progress(Int32 percent)`
- `public abstract Void Remove(ComicBook book)`
- `public abstract Void SetLists(IEnumerable<ComicIdListItem> myBookLists)`
- `public abstract Void Start()`
- `public abstract Void ValidateDevice(DeviceInfo device)`
- `public abstract Void WaitForWritesCompleted()`

<a id="t-portabledevicesyncprovider"></a>
### `PortableDeviceSyncProvider` - class : SyncProviderBase (implements ISyncProvider)

- `public new PortableDeviceSyncProvider(String deviceNode, optional String deviceKey)`
- `protected virtual Void DeleteFile(String fileName)`
- `protected virtual Boolean FileExists(String file)`
- `protected virtual IEnumerable<String> GetFileList()`
- `protected virtual Int64 GetFreeSpace()`
- `protected virtual Void OnCompleted()`
- `protected virtual Void OnStart()`
- `protected virtual Stream ReadFile(String fileName)`
- `protected virtual Void WriteFile(String fileName, Stream data)`

<a id="t-storagesync"></a>
### `StorageSync` - class

- `public new StorageSync(ISyncProvider provider)`
- `public EventHandler<StorageSync.SyncErrorEventArgs> Error` (field)
- `protected Boolean InvokeError(String message)`
- `protected virtual Void OnError(StorageSync.SyncErrorEventArgs e)`
- `public Void Synchronize(DeviceSyncSettings settings, ComicBookContainer library, ComicListItemCollection comicLists, IPagePool pagePool, IProgressState progress)`

<a id="t-deviceoutofspaceexception"></a>
### `StorageSync.DeviceOutOfSpaceException` - class : StorageSync.FatalSyncException

- `public new StorageSync.DeviceOutOfSpaceException(String message, optional Exception inner)`

<a id="t-fatalsyncexception"></a>
### `StorageSync.FatalSyncException` - class : Exception

- `public new StorageSync.FatalSyncException()`
- `public new StorageSync.FatalSyncException(String message, optional Exception inner)`

<a id="t-syncerroreventargs"></a>
### `StorageSync.SyncErrorEventArgs` - class : CancelEventArgs

- `public new StorageSync.SyncErrorEventArgs(String message)`
- `public String Message` (get)

<a id="t-syncappedition"></a>
### `SyncAppEdition` - enum

**Values** (4):

- Unknown, AndroidFree, AndroidFull, iOS

<a id="t-syncproviderbase"></a>
### `SyncProviderBase` - abstract class (implements ISyncProvider)

- `protected new SyncProviderBase()`
- `protected ComicBookCollection BooksOnDevice` (get/set)
- `public DeviceInfo Device` (get)
- `public static String MarkerFile` (field)
- `public static Int32 MinimumAndroidFreeVersion` (field)
- `public static Int32 MinimumAndroidFullVersion` (field)
- `public static Int32 MinimumIOsVersion` (field)
- `public static String SyncFormatExtension` (field)
- `public static String SyncInformationFile` (field)
- `public virtual Void Add(ComicBook book, Boolean optimize, IPagePool pagePool, Action workingCallback, Action sendCallback, Action completedCallback)`
- `public virtual Void Completed()`
- `public static Boolean ContentIsSame(ComicBook a, ComicBook b)`
- `protected abstract Void DeleteFile(String fileName)`
- `protected ComicBook DeserializeBook(String comicPath, optional Stream inputStream)`
- `protected abstract Boolean FileExists(String file)`
- `public virtual IEnumerable<ComicBook> GetBooks()`
- `protected abstract IEnumerable<String> GetFileList()`
- `protected abstract Int64 GetFreeSpace()`
- `public static ExportSetting GetPortableFormat(DeviceInfo device, Boolean optimized)`
- `protected static Boolean IsValidSyncFile(String file)`
- `public static String MakeSidecar(String fileName)`
- `protected abstract Void OnCompleted()`
- `protected virtual Boolean OnProgress(Int32 percent)`
- `protected abstract Void OnStart()`
- `public static Boolean PagesAreSame(ComicBook device, ComicBook library, optional Boolean withBookmarks)`
- `public virtual Boolean Progress(Int32 progress)`
- `protected abstract Stream ReadFile(String file)`
- `protected Boolean ReadMarkerFile(String deviceKey)`
- `public virtual Void Remove(ComicBook book)`
- `public virtual Void SetLists(IEnumerable<ComicIdListItem> lists)`
- `public virtual Void Start()`
- `public virtual Void ValidateDevice(DeviceInfo device)`
- `public virtual Void WaitForWritesCompleted()`
- `protected abstract Void WriteFile(String file, Stream data)`

<a id="t-syncinformation"></a>
### `SyncProviderBase.SyncInformation` - class

- `public new SyncProviderBase.SyncInformation()`
- `public List<SyncProviderBase.SyncReadingList> Lists` (get)
- `public String Name` (get/set)
- `public Int32 Version` (get/set)

<a id="t-syncreadinglist"></a>
### `SyncProviderBase.SyncReadingList` - class

- `public new SyncProviderBase.SyncReadingList()`
- `public new SyncProviderBase.SyncReadingList(ComicIdListItem list, optional Func<Guid, Boolean> validate)`
- `public List<Guid> Books` (get)
- `public String Description` (get/set)
- `public String Name` (get/set)

<a id="t-wirelesssyncprovider"></a>
### `WirelessSyncProvider` - class : SyncProviderBase (implements ISyncProvider)

- `public new WirelessSyncProvider(IPAddress address, optional String deviceKey)`
- `public static String PreferredInterfaceId` (get/set)
- `public Void Communicate(Action<Socket> action, optional Int32 retry)`
- `public static Void Communicate(IPAddress address, Action<Socket> action, optional Int32 retry)`
- `protected virtual Void DeleteFile(String file)`
- `protected virtual Boolean FileExists(String file)`
- `public static List<WirelessSyncProvider.NetworkInterfaceOption> GetAutomaticInterfaces()`
- `public virtual IEnumerable<ComicBook> GetBooks()`
- `protected virtual IEnumerable<String> GetFileList()`
- `protected virtual Int64 GetFreeSpace()`
- `public static List<WirelessSyncProvider.NetworkInterfaceOption> GetSelectableInterfaces()`
- `public static IEnumerable<IPAddress> GetWirelessDevices()`
- `protected virtual Void OnCompleted()`
- `protected virtual Boolean OnProgress(Int32 percent)`
- `protected virtual Void OnStart()`
- `public static Void ReadBlocking(Socket socket, Byte[] data)`
- `public static Void ReadBlocking(Socket socket, Byte[] data, Int32 offset, Int32 length)`
- `public static Boolean ReadBool(Socket socket)`
- `public static Byte[] ReadBytes(Socket socket)`
- `protected virtual Stream ReadFile(String file)`
- `public static Int32 ReadInteger(Socket socket)`
- `public static Int64 ReadLong(Socket socket)`
- `public static Byte[] ReadSocketData(Socket socket)`
- `public static String ReadString(Socket socket)`
- `public static Void RestartListen(optional Int32 delay)`
- `public static Void SendByte(Socket socket, Byte data)`
- `public static Void SendInteger(Socket socket, Int32 data)`
- `public static Void SendLong(Socket socket, Int64 data)`
- `public static Void SendString(Socket socket, String text)`
- `public static Void StartListen()`
- `protected virtual Void WriteFile(String file, Stream data)`

<a id="t-clientsyncrequestargs"></a>
### `WirelessSyncProvider.ClientSyncRequestArgs` - class : EventArgs

- `public new WirelessSyncProvider.ClientSyncRequestArgs(String key)`
- `public Boolean IsPaired` (get/set)
- `public String Key` (get)

<a id="t-networkinterfaceoption"></a>
### `WirelessSyncProvider.NetworkInterfaceOption` - class

- `public new WirelessSyncProvider.NetworkInterfaceOption(String id, String name)`
- `public String Id` (get)
- `public String Name` (get)

---

[Back to the menu](../README.md)
