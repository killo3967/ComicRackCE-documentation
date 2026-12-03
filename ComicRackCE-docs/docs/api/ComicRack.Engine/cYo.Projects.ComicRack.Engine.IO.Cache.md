[API menu](../README.md) | `ComicRack.Engine`

# `cYo.Projects.ComicRack.Engine.IO.Cache`

- Types: 11 of 11 in the namespace

<a id="t-filecache"></a>
### `FileCache` - class : DiskCache<String, Byte[]> (implements IDiskCache<String, Byte[]>)

- `public new FileCache(String path, Int32 sizeMB)`
- `public static FileCache Default` (get/set)
- `public Boolean AddText(String file, String text)`
- `public String GetText(String file)`
- `protected virtual Byte[] LoadItem(String file)`
- `protected virtual Void StoreItem(String file, Byte[] item)`

<a id="t-icustomthumbnail"></a>
### `ICustomThumbnail` - interface

- `public abstract String AddCustomThumbnail(Bitmap bmp)`
- `public abstract Boolean CustomThumbnailExists(String key)`
- `public abstract ThumbnailImage GetCustomThumbnail(String key)`
- `public abstract IEnumerable<String> GetCustomThumbnailKeys()`
- `public abstract Boolean RemoveCustomThumbnail(String key)`

<a id="t-imagediskcache1"></a>
### `ImageDiskCache<K>` - class : DiskCache<K, PageImage> (implements IDiskCache<K, PageImage>)

- `public new ImageDiskCache<K>(String cacheFolder, Int32 cacheSizeMB)`
- `protected virtual PageImage LoadItem(String file)`
- `protected virtual Void StoreItem(String file, PageImage item)`

<a id="t-imagemanager"></a>
### `ImageManager` - class : ImageManagerBase<PageImage>

- `public new ImageManager(Int32 size)`
- `protected virtual PageImage CreateNewFromProvider(ImageKey key, IImageProvider provider)`

<a id="t-imagemanagerbase1"></a>
### `ImageManagerBase<T>` - abstract class : DisposableObject

- `protected new ImageManagerBase<T>()`
- `protected new ImageManagerBase<T>(Int32 itemCapacity, Int64 sizeCapacity)`
- `protected new ImageManagerBase<T>(Int32 itemCapacity)`
- `public IDiskCache<ImageKey, T> DiskCache` (get/set)
- `public Cache<ImageKey, T> MemoryCache` (get)
- `public IItemLock<T> AddImage(ImageKey key, Func<ImageKey, T> getImage)`
- `public IItemLock<T> AddImage(ImageKey key, IImageProvider imageProvider)`
- `protected abstract T CreateNewFromProvider(ImageKey key, IImageProvider provider)`
- `protected virtual Void Dispose(Boolean disposing)`
- `public virtual IItemLock<T> GetImage(ImageKey key, optional Boolean memoryOnly, optional Boolean dontUpdateAccess)`
- `public Boolean IsAvailable(ImageKey key)`
- `public Boolean IsAvailable(ImageKey key, Boolean memoryOnly)`
- `public Void RefreshImage(ImageKey key)`
- `public Void RefreshLastImage(String source)`
- `public Void RemoveKeys(Func<ImageKey, Boolean> select)`
- `public Void UpdateKeys(Func<ImageKey, Boolean> select, Action<ImageKey> update)`

<a id="t-imagepool"></a>
### `ImagePool` - class : DisposableObject (implements IPagePool, IThumbnailPool, ICustomThumbnail)

- `public new ImagePool()`
- `public new ImagePool(Int32 thumbCount, Int64 thumbSize, Int32 pageCount)`
- `public Boolean CacheThumbnailPages` (get/set)
- `public String CustomThumbnailFolder` (get/set)
- `public ProcessingQueue<ImageKey> FastPageQueue` (get)
- `public ProcessingQueue<ImageKey> FastThumbnailQueue` (get)
- `public Boolean IsWorking` (get)
- `public Int32 MaximumMemoryItems` (get)
- `public ImageManager Pages` (get)
- `public ProcessingQueue<ImageKey> SlowPageQueue` (get)
- `public ProcessingQueue<ImageKey> SlowThumbnailQueue` (get)
- `public ProcessingQueue<ImageKey> SlowThumbnailQueueUnlimited` (get)
- `public ThumbnailManager Thumbs` (get)
- `public virtual String AddCustomThumbnail(Bitmap bmp)`
- `public Void AddPageToQueue(PageKey key, Object callbackKey, AsyncCallback asyncCallback, Boolean bottom)`
- `public Void AddThumbToQueue(ThumbnailKey key, Object callbackKey, AsyncCallback asyncCallback)`
- `public Boolean AreImagesPending(String filePath)`
- `public virtual Void CachePage(PageKey key, Boolean checkMemoryOnly, IImageProvider provider, Boolean bottom)`
- `public virtual Void CacheThumbnail(ThumbnailKey key, Boolean checkMemoryOnly, IImageProvider provider)`
- `public virtual Bitmap CreateErrorPage()`
- `public virtual Bitmap CreateErrorThumbnail(Int32 height)`
- `public virtual Boolean CustomThumbnailExists(String key)`
- `protected virtual Void Dispose(Boolean disposing)`
- `public Void GenerateFrontCoverThumbnail(ComicBook cb)`
- `public virtual ThumbnailImage GetCustomThumbnail(String key)`
- `public virtual IEnumerable<String> GetCustomThumbnailKeys()`
- `public IItemLock<PageImage> GetPage(PageKey key, ComicBook book)`
- `public virtual IItemLock<PageImage> GetPage(PageKey key, IImageProvider provider, optional Boolean onErrorThrowException)`
- `public virtual IItemLock<PageImage> GetPage(PageKey key, Boolean onlyMemory)`
- `protected virtual ThumbnailImage GetResourceThumbnail(ThumbnailKey key)`
- `public IItemLock<ThumbnailImage> GetThumbnail(ComicBook comic)`
- `public virtual IItemLock<ThumbnailImage> GetThumbnail(ThumbnailKey key, Boolean onlyMemory)`
- `public virtual IItemLock<ThumbnailImage> GetThumbnail(ThumbnailKey key, IImageProvider provider, Boolean onErrorThrowException)`
- `public IItemLock<ThumbnailImage> GetThumbnail(ThumbnailKey key, ComicBook comic)`
- `public IItemLock<ThumbnailImage> GetThumbnail(ThumbnailKey key, IImageProvider provider, ComicBook comic)`
- `protected virtual Void OnPageCached(CacheItemEventArgs<ImageKey, PageImage> e)`
- `protected virtual Void OnRequestResourceThumbnail(ResourceThumbnailEventArgs e)`
- `protected virtual Void OnThumbnailCached(CacheItemEventArgs<ImageKey, ThumbnailImage> e)`
- `public virtual Void RefreshLastImage(String source)`
- `public virtual Void RefreshPage(PageKey key)`
- `public virtual Boolean RemoveCustomThumbnail(String key)`
- `public virtual Void RemoveImages(String source, optional Int32 imageIndex)`

<a id="t-ipagepool"></a>
### `IPagePool` - interface

- `public Boolean IsWorking` (get)
- `public Int32 MaximumMemoryItems` (get)
- `public abstract Void CachePage(PageKey key, Boolean fastMem, IImageProvider provider, Boolean bottom)`
- `public abstract IItemLock<PageImage> GetPage(PageKey key, Boolean onlyMemory)`
- `public abstract IItemLock<PageImage> GetPage(PageKey key, IImageProvider provider, Boolean onErrorThrowException)`
- `public abstract Void RefreshLastImage(String p)`
- `public abstract Void RefreshPage(PageKey key)`
- `public abstract Void RemoveImages(String source, optional Int32 index)`

<a id="t-ithumbnailpool"></a>
### `IThumbnailPool` - interface

- `public abstract Void CacheThumbnail(ThumbnailKey key, Boolean checkMemoryOnly, IImageProvider provider)`
- `public abstract IItemLock<ThumbnailImage> GetThumbnail(ThumbnailKey key, IImageProvider provider, Boolean onErrorThrowException)`
- `public abstract IItemLock<ThumbnailImage> GetThumbnail(ThumbnailKey key, Boolean onlyMemory)`

<a id="t-resourcethumbnaileventargs"></a>
### `ResourceThumbnailEventArgs` - class : EventArgs

- `public new ResourceThumbnailEventArgs(ThumbnailKey key)`
- `public ThumbnailImage Image` (get/set)
- `public ThumbnailKey Key` (get)

<a id="t-thumbnaildiskcache1"></a>
### `ThumbnailDiskCache<K>` - class : DiskCache<K, ThumbnailImage> (implements IDiskCache<K, ThumbnailImage>)

- `public new ThumbnailDiskCache<K>(String cacheFolder, Int32 cacheSizeMB)`
- `protected virtual ThumbnailImage LoadItem(String file)`
- `protected virtual Void StoreItem(String file, ThumbnailImage item)`

<a id="t-thumbnailmanager"></a>
### `ThumbnailManager` - class : ImageManagerBase<ThumbnailImage>

- `public new ThumbnailManager(Int32 itemCapacity, Int64 sizeCapacity)`
- `protected virtual ThumbnailImage CreateNewFromProvider(ImageKey key, IImageProvider provider)`

---

[Back to the menu](../README.md)
