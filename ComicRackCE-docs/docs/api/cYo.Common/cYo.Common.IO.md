[API menu](../README.md) | `cYo.Common`

# `cYo.Common.IO`

- Types: 17 of 17 in the namespace

<a id="t-autodeletefilestream"></a>
### `AutoDeleteFileStream` - class : FileStream

- `public new AutoDeleteFileStream(String file)`
- `public String File` (get)
- `public virtual Void Close()`
- `protected virtual Void Dispose(Boolean disposing)`

<a id="t-binaryreaderextension"></a>
### `BinaryReaderExtension` - static class

- `public static Int32 ReadUInt16BigEndian(BinaryReader br)`

<a id="t-diskcache2"></a>
### `DiskCache<K, T>` - abstract class : DisposableObject (implements IDiskCache<K, T>)

- `protected new DiskCache<K, T>(String cacheFolder, Int32 cacheSizeMB, optional Int32 saveIndex)`
- `public String CacheFolder` (get)
- `public Boolean CacheIndexDirty` (get/set)
- `public Int32 CacheSizeMB` (get/set)
- `public Int32 Count` (get)
- `public Boolean Enabled` (get/set)
- `public Int64 Size` (get)
- `public virtual Boolean AddItem(K key, T item)`
- `public Void CleanUp(Int64 checkSize)`
- `public virtual Void CleanUp()`
- `public virtual Void Clear()`
- `protected virtual String CreateCacheFileName()`
- `protected virtual Void Dispose(Boolean disposing)`
- `public virtual T GetItem(K key)`
- `public virtual K[] GetKeys()`
- `public virtual Boolean IsAvailable(K key)`
- `protected abstract T LoadItem(String file)`
- `protected virtual Void OnSizeChanged()`
- `public virtual Void RemoveItem(K key)`
- `public virtual Void RemoveKeys(Func<K, Boolean> select)`
- `public Void SaveCacheIndex(String cacheIndexFile)`
- `public Void SaveCacheIndexBinary(String cacheIndexFile)`
- `public Void SaveCacheIndexXml(String cacheIndexFile)`
- `protected abstract Void StoreItem(String file, T item)`
- `public virtual Void UpdateKeys(Func<K, Boolean> select, Action<K> update)`

<a id="t-cacheitem"></a>
### `DiskCache<K, T>.CacheItem<K, T>` - class

- `public new DiskCache<K, T>.CacheItem<K, T>()`
- `public new DiskCache<K, T>.CacheItem<K, T>(K key, String file, Int64 length)`
- `public String File` (get/set)
- `public String FileName` (get)
- `public K Key` (get/set)
- `public Int64 Length` (get/set)

<a id="t-drivechecker"></a>
### `DriveChecker` - class

- `public new DriveChecker()`
- `public Boolean IsConnected(String path)`

<a id="t-filekey"></a>
### `FileKey` - class

- `public new FileKey(String file)`
- `public virtual Boolean Equals(Object obj)`
- `public virtual Int32 GetHashCode()`

<a id="t-fileutility"></a>
### `FileUtility` - static class

- `public static Boolean CreateEmpty(String path)`
- `public static Boolean ForeachFile(IEnumerable<String> paths, SearchOption searchOption, Predicate<String> action)`
- `public static Boolean ForeachFile(String path, SearchOption searchOption, Predicate<String> action)`
- `public static DriveInfo GetDriveInfo(String path)`
- `public static DriveType GetDriveType(String path)`
- `public static IEnumerable<String> GetFiles(String path, SearchOption searchOption, optional Func<String, Boolean, FileUtility.FileFolderAction> validator, String[] extensions)`
- `public static IEnumerable<String> GetFiles(String path, SearchOption searchOption, String[] extensions)`
- `public static IEnumerable<String> GetFiles(IEnumerable<String> paths, SearchOption searchOption, String[] extensions)`
- `public static IEnumerable<String> GetFolders(String path, Int32 levels)`
- `public static String GetSafeFileName(String file)`
- `public static Int64 GetSize(String temp)`
- `public static String MakeValidFilename(String name, optional Char safe)`
- `public static Byte[] ReadAllBytes(Stream s)`
- `public static IEnumerable<String> ReadLines(TextReader tr)`
- `public static IEnumerable<String> ReadLines(Stream s)`
- `public static IEnumerable<String> ReadLines(String file)`
- `public static Boolean SafeDelete(String path)`
- `public static Boolean SafeDirectoryDelete(String path, optional Boolean recursive)`
- `public static Boolean SafeDirectoryExists(String path)`
- `public static Boolean SafeFileExists(String path)`
- `public static IEnumerable<String> SafeGetFiles(String folder, optional String searchPattern, optional SearchOption searchOption)`
- `public static Void WriteStream(String file, Stream data)`

<a id="t-filefolderaction"></a>
### `FileUtility.FileFolderAction` - enum

**Values** (4):

- Default, IgnoreFile, IgnoreFolder, IgnoreSubFolders

<a id="t-idiskcache2"></a>
### `IDiskCache<K, T>` - interface

- `public Int32 CacheSizeMB` (get/set)
- `public Int32 Count` (get)
- `public Boolean Enabled` (get/set)
- `public Int64 Size` (get)
- `public abstract Boolean AddItem(K key, T item)`
- `public abstract Void CleanUp()`
- `public abstract Void Clear()`
- `public abstract T GetItem(K key)`
- `public abstract K[] GetKeys()`
- `public abstract Boolean IsAvailable(K key)`
- `public abstract Void RemoveItem(K key)`
- `public abstract Void RemoveKeys(Func<K, Boolean> select)`
- `public abstract Void UpdateKeys(Func<K, Boolean> select, Action<K> update)`

<a id="t-ivirtualfolder"></a>
### `IVirtualFolder` - interface

- `public abstract Stream Create(String path)`
- `public abstract Boolean CreateFolder(String path)`
- `public abstract Boolean FileExists(String path)`
- `public abstract IEnumerable<String> GetFiles(String path)`
- `public abstract Stream OpenRead(String path)`

<a id="t-lockfile"></a>
### `LockFile` - class : DisposableObject

- `public new LockFile(String file)`
- `public Boolean WasLocked` (get)
- `protected virtual Void Dispose(Boolean disposing)`

<a id="t-partialstream"></a>
### `PartialStream` - class : Stream

- `public new PartialStream(Stream baseStream, Int64 start, Int64 length)`
- `public new PartialStream(String file, Int64 start, Int64 length)`
- `public Boolean CanRead` (get)
- `public Boolean CanSeek` (get)
- `public Boolean CanWrite` (get)
- `public Int64 Length` (get)
- `public Int64 Position` (get/set)
- `public virtual Void Close()`
- `protected virtual Void Dispose(Boolean disposing)`
- `public virtual Void Flush()`
- `public virtual Int32 Read(Byte[] buffer, Int32 offset, Int32 count)`
- `public virtual Int64 Seek(Int64 offset, SeekOrigin origin)`
- `public virtual Void SetLength(Int64 value)`
- `public virtual Void Write(Byte[] buffer, Int32 offset, Int32 count)`

<a id="t-progressstream"></a>
### `ProgressStream` - class : Stream

- `public new ProgressStream(Stream baseStream, optional Boolean baseStreamOwned)`
- `public Stream BaseStream` (get)
- `public Boolean BaseStreamOwned` (get/set)
- `public Boolean CanRead` (get)
- `public Boolean CanSeek` (get)
- `public Boolean CanWrite` (get)
- `public Int64 Length` (get)
- `public Int64 Position` (get/set)
- `protected virtual Void Dispose(Boolean disposing)`
- `public virtual Void Flush()`
- `protected virtual Void OnDataRead(Int32 count)`
- `public virtual Int32 Read(Byte[] buffer, Int32 offset, Int32 count)`
- `public virtual Int64 Seek(Int64 offset, SeekOrigin origin)`
- `public virtual Void SetLength(Int64 value)`
- `public virtual Void Write(Byte[] buffer, Int32 offset, Int32 count)`

<a id="t-progressstreamreadeventargs"></a>
### `ProgressStreamReadEventArgs` - class : EventArgs

- `public new ProgressStreamReadEventArgs(Int32 count)`
- `public Int32 Count` (get)

<a id="t-streamex"></a>
### `StreamEx` - class : Stream

- `public new StreamEx(Stream baseStream)`
- `public Boolean CanRead` (get)
- `public Boolean CanSeek` (get)
- `public Boolean CanWrite` (get)
- `public Int64 Length` (get)
- `public Int64 Position` (get/set)
- `public virtual Void Close()`
- `public virtual Void Flush()`
- `protected virtual Void OnClosed()`
- `public virtual Int32 Read(Byte[] buffer, Int32 offset, Int32 count)`
- `public virtual Int64 Seek(Int64 offset, SeekOrigin origin)`
- `public virtual Void SetLength(Int64 value)`
- `public virtual Void Write(Byte[] buffer, Int32 offset, Int32 count)`

<a id="t-virtualfilefolder"></a>
### `VirtualFileFolder` - class (implements IVirtualFolder)

- `public new VirtualFileFolder(String basePath)`
- `public new VirtualFileFolder()`
- `public String BasePath` (get)
- `public virtual Stream Create(String path)`
- `public virtual Boolean CreateFolder(String path)`
- `public virtual Boolean FileExists(String path)`
- `public virtual IEnumerable<String> GetFiles(String path)`
- `public virtual Stream OpenRead(String path)`

<a id="t-xorstream"></a>
### `XorStream` - class : Stream

- `public new XorStream(Stream stream, Int32 mask)`
- `public Boolean CanRead` (get)
- `public Boolean CanSeek` (get)
- `public Boolean CanWrite` (get)
- `public Int64 Length` (get)
- `public Int64 Position` (get/set)
- `public virtual Void Close()`
- `protected virtual Void Dispose(Boolean disposing)`
- `public virtual Void Flush()`
- `public virtual Int32 Read(Byte[] buffer, Int32 offset, Int32 count)`
- `public virtual Int64 Seek(Int64 offset, SeekOrigin origin)`
- `public virtual Void SetLength(Int64 value)`
- `public virtual Void Write(Byte[] buffer, Int32 offset, Int32 count)`

---

[Back to the menu](../README.md)
