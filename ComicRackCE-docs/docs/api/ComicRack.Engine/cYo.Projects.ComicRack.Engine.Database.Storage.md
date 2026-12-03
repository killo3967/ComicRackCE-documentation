[API menu](../README.md) | `ComicRack.Engine`

# `cYo.Projects.ComicRack.Engine.Database.Storage`

- Types: 5 of 5 in the namespace

<a id="t-comicstorage"></a>
### `ComicStorage` - class : DisposableObject

- `public Boolean IsConnected` (get)
- `public String LastConnectionError` (get)
- `public static ComicStorage Create(ComicBookContainer books, String connection, Action<Int32> progress)`
- `protected virtual Void Dispose(Boolean disposing)`

<a id="t-comicstoragebasesql"></a>
### `ComicStorageBaseSql` - abstract class (implements IComicStorage)

- `protected new ComicStorageBaseSql()`
- `public Boolean IsConnected` (get)
- `public static Int32 DbVersion` (field)
- `public static Guid StorageGuid` readonly (field)
- `public virtual Void BeginTransaction()`
- `public virtual Void Close()`
- `public virtual Void CommitTransaction()`
- `protected abstract DbConnection CreateConnection(String connection)`
- `protected abstract Boolean CreateTables()`
- `public virtual Void Delete(ComicBook book)`
- `protected Int32 ExecuteCommand(String command, Object[] data)`
- `public virtual IEnumerable<ComicBook> Load()`
- `public virtual Boolean Open(String connection)`
- `public virtual Boolean Refresh(ComicBookContainer bookContainer)`
- `public virtual Void RollbackTransaction()`
- `public virtual Boolean Write(ComicBook book)`

<a id="t-comicstoragemssql"></a>
### `ComicStorageMsSql` - class : ComicStorageBaseSql (implements IComicStorage)

- `public new ComicStorageMsSql()`
- `protected virtual DbConnection CreateConnection(String connection)`
- `protected virtual Boolean CreateTables()`

<a id="t-comicstoragemysql"></a>
### `ComicStorageMySql` - class : ComicStorageBaseSql (implements IComicStorage)

- `public new ComicStorageMySql()`
- `protected virtual DbConnection CreateConnection(String connection)`
- `protected virtual Boolean CreateTables()`

<a id="t-icomicstorage"></a>
### `IComicStorage` - interface

- `public Boolean IsConnected` (get)
- `public abstract Void BeginTransaction()`
- `public abstract Void Close()`
- `public abstract Void CommitTransaction()`
- `public abstract Void Delete(ComicBook book)`
- `public abstract IEnumerable<ComicBook> Load()`
- `public abstract Boolean Open(String connection)`
- `public abstract Boolean Refresh(ComicBookContainer books)`
- `public abstract Void RollbackTransaction()`
- `public abstract Boolean Write(ComicBook book)`

---

[Back to the menu](../README.md)
