[API menu](../README.md) | `cYo.Common`

# `cYo.Common.Win32.PortableDevices`

- Types: 6 of 6 in the namespace

<a id="t-device"></a>
### `Device` - class

- `public new Device(String id)`
- `public String Id` (get)
- `public Boolean IsConnected` (get)
- `public String Key` (get)
- `public String Manufacturer` (get)
- `public String Model` (get)
- `public String Name` (get)
- `public DeviceFolder Root` (get)
- `public String SerialNumber` (get)
- `public static String RootNode` (field)
- `public Void Connect()`
- `public DeviceFolder CreateFolder(String path)`
- `public DeviceFolder CreateFolder(DeviceFolder parent, String folderName)`
- `public Void Delete(IEnumerable<DeviceItem> portableDeviceItems)`
- `public Void Delete(DeviceItem[] items)`
- `public Void DeleteFile(String path)`
- `public Void DeleteFolder(String path)`
- `public Void Disconnect()`
- `public IEnumerable<DeviceItem> EnumerateItems(DeviceFolder parent)`
- `public Boolean FileExists(String path)`
- `public DeviceItem Find(String regex, optional Int32 maxLevel)`
- `public Boolean FolderExists(String path)`
- `public DeviceFile GetFile(String path)`
- `public DeviceFolder GetFolder(String path)`
- `public Int64 GetFreeSpace(DeviceFolder folder)`
- `public Stream ReadFile(DeviceFile file)`
- `public DeviceFile WriteFile(DeviceFolder folder, String fileName, Stream dataStream, optional Int32 size)`
- `public DeviceFile WriteFile(String path, Stream dataStream, optional Int32 size, optional Boolean autoCreateFolders)`

<a id="t-devicefactory"></a>
### `DeviceFactory` - static class

- `public static Device GetDevice(String deviceKey)`
- `public static IEnumerable<Device> GetDevices()`

<a id="t-devicefile"></a>
### `DeviceFile` - class : DeviceItem

- `public new DeviceFile(DeviceFolder parent, String id, String name, Int64 size)`
- `public Int64 Size` (get/set)
- `public Stream ReadFile()`

<a id="t-devicefolder"></a>
### `DeviceFolder` - class : DeviceItem

- `public new DeviceFolder(DeviceFolder parent, String id, String name)`
- `public new DeviceFolder(Device device)`
- `public Int64 FreeSpace` (get)
- `public Boolean IsRoot` (get)
- `public IEnumerable<DeviceItem> Items` (get)
- `public DeviceStorageFolder StorageParent` (get)
- `public String CombinePath(String relativePath)`
- `public static String CombinePath(String pathAbsolute, String pathRelative)`
- `public DeviceFolder CreateFolder(String folderName)`
- `public Boolean FileExists(String relativePath)`
- `public DeviceItem Find(String regEx, optional Int32 maxLevel)`
- `public DeviceFile GetFile(String relativePath)`
- `public DeviceFolder GetFolder(String relativePath)`
- `public DeviceFile WriteFile(String fileName, Stream inStream)`

<a id="t-deviceitem"></a>
### `DeviceItem` - abstract class

- `protected new DeviceItem(DeviceFolder parent, String id, String name)`
- `public Device Device` (get/set)
- `public String Id` (get)
- `public String ItemPath` (get)
- `public String Name` (get)
- `public DeviceFolder Parent` (get)
- `public Void Delete()`
- `public virtual String ToString()`

<a id="t-devicestoragefolder"></a>
### `DeviceStorageFolder` - class : DeviceFolder

- `public new DeviceStorageFolder(DeviceFolder parent, String id, String name, String fileSystem)`
- `public String FileSystem` (get)

---

[Back to the menu](../README.md)
