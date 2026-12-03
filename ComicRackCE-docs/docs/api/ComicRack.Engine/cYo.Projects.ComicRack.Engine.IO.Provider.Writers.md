[API menu](../README.md) | `ComicRack.Engine`

# `cYo.Projects.ComicRack.Engine.IO.Provider.Writers`

- Types: 7 of 7 in the namespace

<a id="t-cb7storageprovider"></a>
### `Cb7StorageProvider` - class : PackedStorageProvider (implements IStorageProvider)

- `public new Cb7StorageProvider()`
- `protected virtual Void AddEntry(String name, Byte[] data)`
- `protected virtual Void OnCloseFile()`
- `protected virtual Void OnCreateFile(String target, StorageSetting setting)`

<a id="t-cbtstorageprovider"></a>
### `CbtStorageProvider` - class : PackedStorageProvider (implements IStorageProvider)

- `public new CbtStorageProvider()`
- `protected virtual Void AddEntry(String name, Byte[] data)`
- `protected virtual Void OnCloseFile()`
- `protected virtual Void OnCreateFile(String target, StorageSetting setting)`

<a id="t-cbzstorageprovider"></a>
### `CbzStorageProvider` - class : PackedStorageProvider (implements IStorageProvider)

- `public new CbzStorageProvider()`
- `protected virtual Void AddEntry(String name, Byte[] data)`
- `protected virtual Void OnCloseFile()`
- `protected virtual Void OnCreateFile(String target, StorageSetting setting)`

<a id="t-djvustorageprovider"></a>
### `DjVuStorageProvider` - class : StorageProvider (implements IStorageProvider, IValidateProvider)

- `public new DjVuStorageProvider()`
- `public Boolean IsValid` (get)
- `protected virtual ComicInfo OnStore(IImageProvider provider, ComicInfo info, String target, StorageSetting setting)`

<a id="t-folderstorageprovider"></a>
### `FolderStorageProvider` - class : PackedStorageProvider (implements IStorageProvider)

- `public new FolderStorageProvider()`
- `protected virtual Void AddEntry(String name, Byte[] data)`
- `protected virtual Void OnCloseFile()`
- `protected virtual Void OnCreateFile(String target, StorageSetting setting)`

<a id="t-packedstorageprovider"></a>
### `PackedStorageProvider` - abstract class : StorageProvider (implements IStorageProvider)

- `protected new PackedStorageProvider()`
- `protected virtual Void AddBook(ComicBook comicBook)`
- `protected abstract Void AddEntry(String name, Byte[] data)`
- `protected virtual Void AddInfo(ComicInfo comicInfo)`
- `protected abstract Void OnCloseFile()`
- `protected abstract Void OnCreateFile(String target, StorageSetting setting)`
- `protected virtual ComicInfo OnStore(IImageProvider provider, ComicInfo info, String target, StorageSetting setting)`

<a id="t-pdfstorageprovider"></a>
### `PdfStorageProvider` - class : StorageProvider (implements IStorageProvider)

- `public new PdfStorageProvider()`
- `protected virtual ComicInfo OnStore(IImageProvider provider, ComicInfo info, String target, StorageSetting setting)`

---

[Back to the menu](../README.md)
