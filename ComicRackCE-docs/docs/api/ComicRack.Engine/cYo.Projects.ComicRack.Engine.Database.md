[API menu](../README.md) | `ComicRack.Engine`

# `cYo.Projects.ComicRack.Engine.Database`

- Types: 56 of 56 in the namespace

<a id="t-comicdatabase"></a>
### `ComicDatabase` - class : ComicLibrary (implements ILiteComponent, IEditableComicBookListProvider, IComicBookListProvider, IIdentity, IComicBookList, IBlackList)

- `public new ComicDatabase(Boolean enableWatchfolders)`
- `public new ComicDatabase()`
- `public HashSet<String> BlackList` (get)
- `public ComicStorage ComicStorage` (get/set)
- `public ComicBookContainerUndo Undo` (get/set)
- `public WatchFolderCollection WatchFolders` (get)
- `public static Int32 BackupCount` (field)
- `public virtual Void AddToBlackList(String path)`
- `public static ComicDatabase Attach(ComicDatabase copy, Boolean withBooks)`
- `public static Void Backup(String backupFile, String databaseFile, String customThumbnailsFolder)`
- `public Void ClearBlackList()`
- `public Void ConsolidateCustomThumbnails(String customThumbnailsPath)`
- `public Void CreateDummyEntries(String baseName, Int32 count, Int32 pages)`
- `public static ComicDatabase CreateNew()`
- `protected virtual Void Dispose(Boolean disposing)`
- `public Void FinalizeLoading()`
- `public String GetLastFile()`
- `public IEnumerable<String> GetRecentFiles(Int32 count)`
- `public Boolean IsBlacklisted(String path)`
- `public static ComicDatabase LoadXml(String file, Func<Stream, ComicDatabase> deserializer, optional Action<Int32> progress)`
- `public static ComicDatabase LoadXml(String file, optional Action<Int32> progress)`
- `public static Void RestoreBackup(String backupFile, String databaseFile, String customThumbnailsFolder)`
- `public Void Save(String file, Action<Stream> serializer, optional Boolean commitCache)`
- `public Void SaveXml(String file, optional Boolean commitCache)`

<a id="t-comicfoldercombinemode"></a>
### `ComicFolderCombineMode` - enum

**Values** (3):

- Or, And, Empty

<a id="t-comicidlistitem"></a>
### `ComicIdListItem` - class : ShareableComicListItem (implements ILiteComponent, IComicBookListProvider, IIdentity, IComicBookList, IDisplayListConfig, IComicLibraryItem, IComicBookStatsProvider, ICachedComicBookList, IEditableComicBookListProvider)

- `public new ComicIdListItem(String name)`
- `public new ComicIdListItem()`
- `public new ComicIdListItem(ComicListItem item, optional Func<ComicBook, Boolean> predicate)`
- `public SmartList<Guid> BookIds` (get)
- `public Boolean CustomCacheStorage` (get)
- `public Boolean IsLibrary` (get)
- `public virtual Int32 Add(ComicBook comicBook)`
- `public Void AddRange(IEnumerable<ComicBook> books)`
- `public virtual Object Clone()`
- `public static ComicIdListItem CreateFromReadingList(ComicBookCollection library, IEnumerable<ComicReadingListItem> readingItems, optional IList<ComicBook> booksToAdd, optional Func<Int32, Boolean> progress)`
- `public virtual Int32 Insert(Int32 index, ComicBook comicBook)`
- `protected virtual IEnumerable<ComicBook> OnCacheMatch(IEnumerable<ComicBook> cbl)`
- `protected virtual IEnumerable<ComicBook> OnGetBooks()`
- `protected virtual Boolean OnRetrieveCustomCache(HashSet<ComicBook> books)`
- `public virtual Boolean Remove(ComicBook comicBook)`

<a id="t-comiclibrary"></a>
### `ComicLibrary` - class : ComicBookContainer (implements ILiteComponent, IEditableComicBookListProvider, IComicBookListProvider, IIdentity, IComicBookList)

- `public new ComicLibrary()`
- `public static Boolean BackgroundQueryCacheUpdate` (get/set)
- `public ComicListItemCollection ComicLists` (get)
- `public Boolean ComicListsLocked` (get/set)
- `public IEnumerable<String> CustomValues` (get)
- `public Boolean IsDirty` (get/set)
- `public Boolean IsLibrary` (get)
- `public Boolean IsLoaded` (get/set)
- `public static Boolean IsQueryCacheEnabled` (get)
- `public static Boolean IsQueryCacheInstantUpdate` (get)
- `public static QueryCacheMode QueryCacheMode` (get/set)
- `public ComicListItemFolder TemporaryFolder` (get)
- `public static ComicLibrary Attach(ComicLibrary library)`
- `protected Void AttachComicLists(ComicListItemCollection comicLists)`
- `public Void CommitComicListCacheChanges(optional Func<ComicListItem, Boolean> updatePredicate)`
- `public static ShareableComicListItem DefaultReadingList(optional ComicLibrary lib)`
- `public static ShareableComicListItem DefaultRecentlyAddedList(optional ComicLibrary lib)`
- `public static ShareableComicListItem DefaultRecentlyReadList(optional ComicLibrary lib)`
- `protected virtual Void Dispose(Boolean disposing)`
- `public static ComicLibrary FromByteArray(Byte[] data)`
- `public static IEnumerable<String> GetCustomFields(IEnumerable<ComicBook> comicBooks, Boolean showAll)`
- `public static Type[] GetExtraXmlSerializationTypes()`
- `public ComicBookSeriesStatistics GetSeriesStats(ComicBook book)`
- `public Void InitializeDefaultLists()`
- `protected Void InvalidateComicListCaches(ComicBook cb, ComicListItem.PendingCacheAction pendingCacheAction, optional String propertyHint)`
- `public Void NotifyComicListCacheReset(ComicListItem listItem)`
- `public Void NotifyComicListCacheUpdate(ComicListItem listItem, ComicBook cb, ComicListItem.PendingCacheAction pendingCacheAction)`
- `public Void NotifyComicListChanged(ComicListItem item, ComicListItemChange changeType)`
- `public Void NotifyDependingComicList(ComicListItem listItem, Action<ComicListItem> action)`
- `protected virtual Void OnBookAdded(ComicBook book)`
- `protected virtual Void OnBookChanged(ContainerBookChangedEventArgs e)`
- `protected virtual Void OnBookRemoved(ComicBook book)`
- `protected virtual Void OnComicListChanged(ComicListItemChangedEventArgs e)`
- `public Void ResetDisplayConfigs(DisplayListConfig cfg)`
- `public Byte[] ToByteArray()`
- `protected Void UpdateQueryCacheListIndex(ComicListItemChangedEventArgs e)`

<a id="t-comiclibrarylistitem"></a>
### `ComicLibraryListItem` - class : ComicListItem (implements ILiteComponent, IComicBookListProvider, IIdentity, IComicBookList, IDisplayListConfig, IComicLibraryItem, IComicBookStatsProvider, ICachedComicBookList, IEditableComicBookListProvider)

- `public new ComicLibraryListItem(String name)`
- `public new ComicLibraryListItem()`
- `public Boolean CustomCacheStorage` (get)
- `public String ImageKey` (get)
- `public Boolean IsLibrary` (get)
- `public virtual Int32 Add(ComicBook comicBook)`
- `public virtual Int32 Insert(Int32 index, ComicBook comicBook)`
- `protected virtual IEnumerable<ComicBook> OnCacheMatch(IEnumerable<ComicBook> cbl)`
- `protected virtual IEnumerable<ComicBook> OnGetBooks()`
- `protected virtual Boolean OnRetrieveCustomCache(HashSet<ComicBook> books)`
- `public virtual Boolean Remove(ComicBook comicBook)`

<a id="t-comiclistchangedeventhandler"></a>
### `ComicListChangedEventHandler` - class : MulticastDelegate

- `public new ComicListChangedEventHandler(Object object, IntPtr method)`
- `public virtual IAsyncResult BeginInvoke(Object sender, ComicListItemChangedEventArgs e, AsyncCallback callback, Object object)`
- `public virtual Void EndInvoke(IAsyncResult result)`
- `public virtual Void Invoke(Object sender, ComicListItemChangedEventArgs e)`

<a id="t-comiclistitem"></a>
### `ComicListItem` - abstract class : NamedIdComponent (implements ILiteComponent, IComicBookListProvider, IIdentity, IComicBookList, IDisplayListConfig, IComicLibraryItem, IComicBookStatsProvider, ICachedComicBookList)

- `protected new ComicListItem()`
- `public Int32 BookCount` (get/set)
- `public Boolean CacheEnabled` (get)
- `public String CacheStorage` (get/set)
- `public Boolean CustomCacheStorage` (get)
- `public String Description` (get/set)
- `public DisplayListConfig Display` (get/set)
- `public Boolean Favorite` (get/set)
- `public String ImageKey` (get)
- `public ComicLibrary Library` (get/set)
- `public Int32 NewBookCount` (get/set)
- `public DateTime NewBookCountDate` (get/set)
- `public Boolean OptimizedCacheUpdateDisabled` (get)
- `public ComicListItemFolder Parent` (get/set)
- `public Boolean PendingCacheRetrieval` (get)
- `public Boolean PendingCacheUpdate` (get)
- `public Int32 UnreadBookCount` (get/set)
- `public virtual Void CommitCache(Boolean block)`
- `protected virtual Void Dispose(Boolean disposing)`
- `public virtual Boolean Filter(String filter)`
- `public virtual IEnumerable<ComicBook> GetBooks()`
- `public virtual ISet<ComicBook> GetCache()`
- `public virtual IEnumerable<String> GetDependentProperties()`
- `public virtual ComicBookSeriesStatistics GetSeriesStats(ComicBook book)`
- `public Boolean InvalidateCache(ComicBook cb, ComicListItem.PendingCacheAction action, optional String propertyHint)`
- `protected IEnumerable<ComicBook> InvokeGetBooks()`
- `public virtual Boolean IsUpdateNeeded(String propertyHint)`
- `public Void Notify(Action<ComicListItem> action)`
- `public Void NotifyCacheRetrieval()`
- `protected virtual Void OnBookListChanged()`
- `protected virtual Void OnBookListRefreshed()`
- `protected abstract IEnumerable<ComicBook> OnCacheMatch(IEnumerable<ComicBook> cbl)`
- `protected virtual Void OnChanged(ComicListItemChangedEventArgs e)`
- `protected Void OnChanged(ComicListItemChange changeType, optional ComicListItem item)`
- `protected abstract IEnumerable<ComicBook> OnGetBooks()`
- `protected virtual Void OnLibraryChanged()`
- `protected virtual Void OnNameChanged()`
- `protected virtual Boolean OnRetrieveCustomCache(HashSet<ComicBook> books)`
- `public Boolean RecursionTest(ComicListItem test)`
- `public Boolean RecursionTest()`
- `public Boolean RecursionTest(Guid listId, optional Boolean ignoreSelfTest)`
- `public virtual Void Refresh()`
- `public Boolean ResetCache(optional Boolean rebuildNow)`
- `public Void ResetCacheWithStatistics(optional Boolean rebuildNow)`
- `public Void RetrieveCache()`
- `public Void StoreCache()`
- `public virtual String ToString()`

<a id="t-pendingcacheaction"></a>
### `ComicListItem.PendingCacheAction` - enum

**Values** (3):

- Add, Remove, Update

<a id="t-comiclistitemchange"></a>
### `ComicListItemChange` - enum

**Values** (5):

- Added, Removed, Edited, Statistic, Other

<a id="t-comiclistitemchangedeventargs"></a>
### `ComicListItemChangedEventArgs` - class : EventArgs

- `public new ComicListItemChangedEventArgs(ComicListItem changedItem, ComicListItemChange changeType)`
- `public ComicListItemChange Change` (get)
- `public ComicListItem Item` (get)

<a id="t-comiclistitemcollection"></a>
### `ComicListItemCollection` - class : SmartList<ComicListItem> (implements IMoveable)

- `public new ComicListItemCollection()`
- `public ComicListItem FindItem(Guid id)`
- `public Int32 GetChildLevel(T cli)`
- `public IEnumerable<T> GetItems(optional Boolean bottomUp)`

<a id="t-comiclistitemextension"></a>
### `ComicListItemExtension` - static class

- `public static String GetFullName(ComicListItem item, optional String separator)`
- `public static ComicListItemFolder GetItemParent(ComicListItem item)`
- `public static IEnumerable<ComicListItem> GetItemPath(ComicListItem item)`
- `public static Int32 GetLevel(ComicListItem item)`

<a id="t-comiclistitemfolder"></a>
### `ComicListItemFolder` - class : ShareableComicListItem (implements ILiteComponent, IComicBookListProvider, IIdentity, IComicBookList, IDisplayListConfig, IComicLibraryItem, IComicBookStatsProvider, ICachedComicBookList)

- `public new ComicListItemFolder()`
- `public new ComicListItemFolder(String name)`
- `public new ComicListItemFolder(ComicListItemFolder item)`
- `public Boolean Collapsed` (get/set)
- `public ComicFolderCombineMode CombineMode` (get/set)
- `public String ImageKey` (get)
- `public ComicListItemCollection Items` (get)
- `public ComicLibrary Library` (get/set)
- `public Boolean Temporary` (get/set)
- `public virtual Object Clone()`
- `public virtual Boolean Filter(String filter)`
- `public virtual Boolean IsUpdateNeeded(String propertyHint)`
- `protected virtual IEnumerable<ComicBook> OnCacheMatch(IEnumerable<ComicBook> cbl)`
- `protected virtual IEnumerable<ComicBook> OnGetBooks()`

<a id="t-comicreadinglist"></a>
### `ComicReadingList` - class : SmartList<ComicReadingListItem> (implements IMoveable)

- `public new ComicReadingList()`

<a id="t-comicreadinglistcontainer"></a>
### `ComicReadingListContainer` - class

- `public new ComicReadingListContainer()`
- `public new ComicReadingListContainer(ComicListItem list, Boolean withFilenames, optional Boolean alwaysList, optional Func<String, IComparer<ComicBook>> sortHandler)`
- `public ComicReadingList Items` (get)
- `public MatcherMode MatcherMode` (get/set)
- `public ComicBookMatcherCollection Matchers` (get)
- `public String Name` (get/set)
- `public static ComicReadingListContainer Deserialize(String file)`
- `public static ComicReadingListContainer Deserialize(Stream inStream)`
- `public static Type[] GetExtraXmlSerializationTypes()`
- `public Void Serialize(Stream outStream)`
- `public Void Serialize(String file)`

<a id="t-comicreadinglistitem"></a>
### `ComicReadingListItem` - class

- `public new ComicReadingListItem()`
- `public new ComicReadingListItem(ComicBook cb, Boolean withFilename)`
- `public String FileName` (get/set)
- `public String Format` (get/set)
- `public Guid Id` (get/set)
- `public String Number` (get/set)
- `public String Series` (get/set)
- `public Int32 Volume` (get/set)
- `public Int32 Year` (get/set)
- `public Void SetFileNameInfo()`
- `public Void SetInfo(ComicNameInfo cni, optional Boolean onlyEmpty)`
- `public virtual String ToString()`

<a id="t-comicsmartlistitem"></a>
### `ComicSmartListItem` - class : ShareableComicListItem (implements ILiteComponent, IComicBookListProvider, IIdentity, IComicBookList, IDisplayListConfig, IComicLibraryItem, IComicBookStatsProvider, ICachedComicBookList, IMatcher<ComicBook>, IComicBookGroupMatcher, IFilteredComicBookList)

- `public new ComicSmartListItem()`
- `public new ComicSmartListItem(String name, optional String matchAll)`
- `public new ComicSmartListItem(String name, MatcherMode mode, IEnumerable<ComicBookMatcher> matchers)`
- `public new ComicSmartListItem(ComicSmartListItem comicSmartListItem)`
- `public new ComicSmartListItem(String name, String query, optional ComicLibrary library)`
- `public Guid BaseListId` (get/set)
- `public Boolean BaseListIdSpecified` (get)
- `public Boolean CustomCacheStorage` (get)
- `public HashSet<Guid> FilteredIds` (get)
- `public String ImageKey` (get)
- `public Boolean Limit` (get/set)
- `public Int32 LimitRandomSeed` (get/set)
- `public ComicSmartListLimitSelectionType LimitSelectionType` (get/set)
- `public ComicSmartListLimitType LimitType` (get/set)
- `public Int32 LimitValue` (get/set)
- `public MatcherMode MatcherMode` (get/set)
- `public ComicBookMatcherCollection Matchers` (get)
- `public Boolean NotInBaseList` (get/set)
- `public Boolean OptimizedCacheUpdateDisabled` (get)
- `public Boolean ShowFiltered` (get/set)
- `public virtual Void ClearFiltered()`
- `public virtual Object Clone()`
- `public Void CopyExtraValues(ComicSmartListItem item)`
- `public ComicListItem GetBaseList(optional Boolean withTest)`
- `public virtual IEnumerable<String> GetDependentProperties()`
- `public Boolean HasSameFilteredIds(ComicSmartListItem cli)`
- `public virtual Boolean IsFiltered(ComicBook ci)`
- `public Boolean IsSame(ComicSmartListItem comicSmartListItem)`
- `public virtual Boolean IsUpdateNeeded(String propertyHint)`
- `public virtual IEnumerable<ComicBook> Match(IEnumerable<ComicBook> items)`
- `protected virtual IEnumerable<ComicBook> OnCacheMatch(IEnumerable<ComicBook> cbl)`
- `protected virtual IEnumerable<ComicBook> OnGetBooks()`
- `protected virtual Boolean OnRetrieveCustomCache(HashSet<ComicBook> books)`
- `public virtual Void Refresh()`
- `public virtual Void SetFiltered(ComicBook ci, Boolean filtered)`
- `public Boolean SetList(ComicSmartListItem item)`
- `public Boolean ShouldSerializeFilteredIds()`
- `public static Tokenizer TokenizeQuery(String query)`
- `public virtual String ToString()`

<a id="t-comicsmartlistlimitselectiontype"></a>
### `ComicSmartListLimitSelectionType` - enum

**Values** (4):

- Position, SortedBySeries, Random, Default

<a id="t-comicsmartlistlimittype"></a>
### `ComicSmartListLimitType` - enum

**Values** (3):

- Count, MB, GB

<a id="t-displaylistconfig"></a>
### `DisplayListConfig` - class

- `public new DisplayListConfig()`
- `public new DisplayListConfig(ItemViewConfig view, ThumbnailConfig thumbnail, TileConfig tile, StacksConfig stackConfig, String background)`
- `public String BackgroundImageSource` (get/set)
- `public Guid FocusedComicId` (get/set)
- `public String QuickSearch` (get/set)
- `public ComicBookAllPropertiesMatcher.MatcherOption QuickSearchType` (get/set)
- `public Point ScrollPosition` (get/set)
- `public ComicBookAllPropertiesMatcher.ShowComicType ShowComicType` (get/set)
- `public Boolean ShowGroupHeaders` (get/set)
- `public Int32 ShowGroupHeadersWidth` (get/set)
- `public Boolean ShowOnlyDuplicates` (get/set)
- `public ComicBookAllPropertiesMatcher.ShowOptionType ShowOptionType` (get/set)
- `public StacksConfig StackConfig` (get/set)
- `public Guid StackedComicId` (get/set)
- `public Guid StackFocusedComicId` (get/set)
- `public Point StackScrollPosition` (get/set)
- `public ThumbnailConfig Thumbnail` (get/set)
- `public TileConfig Tile` (get/set)
- `public ItemViewConfig View` (get/set)

<a id="t-iblacklist"></a>
### `IBlackList` - interface

- `public abstract Void AddToBlackList(String path)`

<a id="t-icachedcomicbooklist"></a>
### `ICachedComicBookList` - interface

- `public abstract Void CommitCache(Boolean block)`
- `public abstract ISet<ComicBook> GetCache()`

<a id="t-idisplaylistconfig"></a>
### `IDisplayListConfig` - interface

- `public DisplayListConfig Display` (get/set)

<a id="t-querycachemode"></a>
### `QueryCacheMode` - enum

**Values** (3):

- Disabled, InstantUpdate, DelayedUpdate

<a id="t-recursioncache"></a>
### `RecursionCache` - class : Dictionary<Guid, RecursionCacheItem>

- `public static RecursionCache Items` (get)
- `public RecursionCacheItem GetValue(Guid guid)`
- `public Void RemoveReference(Guid guid)`

<a id="t-recursioncacheitem"></a>
### `RecursionCacheItem` - class : Dictionary<Guid, Boolean>

- `public static RecursionCacheItem Empty()`

<a id="t-shareablecomiclistitem"></a>
### `ShareableComicListItem` - abstract class : ComicListItem (implements ILiteComponent, IComicBookListProvider, IIdentity, IComicBookList, IDisplayListConfig, IComicLibraryItem, IComicBookStatsProvider, ICachedComicBookList)

- `protected new ShareableComicListItem()`
- `public Boolean QuickOpen` (get/set)
- `public static String ClipboardFormat` (field)
- `public abstract Object Clone()`

<a id="t-smartlistseriesallcompletematcher"></a>
### `SmartListSeriesAllCompleteMatcher` - class : ComicBookYesNoMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new SmartListSeriesAllCompleteMatcher()`
- `protected virtual YesNo GetValue(ComicBook comicBook)`

<a id="t-smartlistseriesaveragecommunityratingmatcher"></a>
### `SmartListSeriesAverageCommunityRatingMatcher` - class : ComicBookNumericMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new SmartListSeriesAverageCommunityRatingMatcher()`
- `protected virtual Single GetValue(ComicBook comicBook)`

<a id="t-smartlistseriesaverageratingmatcher"></a>
### `SmartListSeriesAverageRatingMatcher` - class : ComicBookNumericMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new SmartListSeriesAverageRatingMatcher()`
- `protected virtual Single GetValue(ComicBook comicBook)`

<a id="t-smartlistseriescountmatcher"></a>
### `SmartListSeriesCountMatcher` - class : ComicBookNumericMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new SmartListSeriesCountMatcher()`
- `protected virtual Single GetValue(ComicBook comicBook)`

<a id="t-smartlistseriesendofgapmatcher"></a>
### `SmartListSeriesEndOfGapMatcher` - class : ComicBookYesNoMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new SmartListSeriesEndOfGapMatcher()`
- `protected virtual YesNo GetValue(ComicBook comicBook)`

<a id="t-smartlistseriesfirstnumbermatcher"></a>
### `SmartListSeriesFirstNumberMatcher` - class : ComicBookNumericMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new SmartListSeriesFirstNumberMatcher()`
- `protected virtual Single GetValue(ComicBook comicBook)`

<a id="t-smartlistseriesgapsmatcher"></a>
### `SmartListSeriesGapsMatcher` - class : ComicBookNumericMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new SmartListSeriesGapsMatcher()`
- `protected virtual Single GetValue(ComicBook comicBook)`

<a id="t-smartlistserieslastaddedtimematcher"></a>
### `SmartListSeriesLastAddedTimeMatcher` - class : ComicBookDateMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new SmartListSeriesLastAddedTimeMatcher()`
- `protected virtual DateTime GetValue(ComicBook comicBook)`

<a id="t-smartlistserieslastnumbermatcher"></a>
### `SmartListSeriesLastNumberMatcher` - class : ComicBookNumericMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new SmartListSeriesLastNumberMatcher()`
- `protected virtual Single GetValue(ComicBook comicBook)`

<a id="t-smartlistserieslastopenedtimematcher"></a>
### `SmartListSeriesLastOpenedTimeMatcher` - class : ComicBookDateMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new SmartListSeriesLastOpenedTimeMatcher()`
- `protected virtual DateTime GetValue(ComicBook comicBook)`

<a id="t-smartlistserieslastpublishedtimematcher"></a>
### `SmartListSeriesLastPublishedTimeMatcher` - class : ComicBookDateMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new SmartListSeriesLastPublishedTimeMatcher()`
- `protected virtual DateTime GetValue(ComicBook comicBook)`

<a id="t-smartlistserieslastreleasedtimematcher"></a>
### `SmartListSeriesLastReleasedTimeMatcher` - class : ComicBookDateMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new SmartListSeriesLastReleasedTimeMatcher()`
- `protected virtual DateTime GetValue(ComicBook comicBook)`

<a id="t-smartlistseriesmaxcountmatcher"></a>
### `SmartListSeriesMaxCountMatcher` - class : ComicBookNumericMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new SmartListSeriesMaxCountMatcher()`
- `protected virtual Single GetValue(ComicBook comicBook)`

<a id="t-smartlistseriesmaxgapsizematcher"></a>
### `SmartListSeriesMaxGapSizeMatcher` - class : ComicBookNumericMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new SmartListSeriesMaxGapSizeMatcher()`
- `protected virtual Single GetValue(ComicBook comicBook)`

<a id="t-smartlistseriesmaxyearmatcher"></a>
### `SmartListSeriesMaxYearMatcher` - class : ComicBookNumericMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new SmartListSeriesMaxYearMatcher()`
- `protected virtual Single GetValue(ComicBook comicBook)`

<a id="t-smartlistseriesmincountmatcher"></a>
### `SmartListSeriesMinCountMatcher` - class : ComicBookNumericMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new SmartListSeriesMinCountMatcher()`
- `protected virtual Single GetValue(ComicBook comicBook)`

<a id="t-smartlistseriesminyearmatcher"></a>
### `SmartListSeriesMinYearMatcher` - class : ComicBookNumericMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new SmartListSeriesMinYearMatcher()`
- `protected virtual Single GetValue(ComicBook comicBook)`

<a id="t-smartlistseriespagecountmatcher"></a>
### `SmartListSeriesPageCountMatcher` - class : ComicBookNumericMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new SmartListSeriesPageCountMatcher()`
- `protected virtual Single GetValue(ComicBook comicBook)`

<a id="t-smartlistseriespagesreadmatcher"></a>
### `SmartListSeriesPagesReadMatcher` - class : ComicBookNumericMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new SmartListSeriesPagesReadMatcher()`
- `protected virtual Single GetValue(ComicBook comicBook)`

<a id="t-smartlistseriespercentreadmatcher"></a>
### `SmartListSeriesPercentReadMatcher` - class : ComicBookNumericMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new SmartListSeriesPercentReadMatcher()`
- `protected virtual Single GetValue(ComicBook comicBook)`

<a id="t-smartlistseriesrunningtimeyearsmatcher"></a>
### `SmartListSeriesRunningTimeYearsMatcher` - class : ComicBookNumericMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new SmartListSeriesRunningTimeYearsMatcher()`
- `protected virtual Single GetValue(ComicBook comicBook)`

<a id="t-smartlistseriesstartofgapmatcher"></a>
### `SmartListSeriesStartOfGapMatcher` - class : ComicBookYesNoMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new SmartListSeriesStartOfGapMatcher()`
- `protected virtual YesNo GetValue(ComicBook comicBook)`

<a id="t-stacksconfig"></a>
### `StacksConfig` - class

- `public new StacksConfig()`
- `public StacksConfig.StackConfigItemCollection Configs` (get)
- `public StacksConfig.StackConfigItem FindItem(String stack)`
- `public String GetStackCustomThumbnail(String stack)`
- `public Guid GetStackTopId(String stack)`
- `public ItemViewConfig GetStackViewConfig(String stack)`
- `public Boolean IsTop(String stack, ComicBook cb)`
- `public Void ResetStackTop(String stack)`
- `public Void SetStackThumbnailKey(String stack, String key)`
- `public Void SetStackTop(String stack, ComicBook cb)`
- `public Void SetStackViewConfig(String stack, ItemViewConfig config)`

<a id="t-stackconfigitem"></a>
### `StacksConfig.StackConfigItem` - class

- `public new StacksConfig.StackConfigItem()`
- `public new StacksConfig.StackConfigItem(String stack, Guid id, ItemViewConfig config)`
- `public new StacksConfig.StackConfigItem(String stack, String thumbnailKey, ItemViewConfig config)`
- `public ItemViewConfig Config` (get/set)
- `public String Stack` (get/set)
- `public String ThumbnailKey` (get/set)
- `public Guid TopId` (get/set)
- `public Boolean TopIdSpecified` (get)

<a id="t-stackconfigitemcollection"></a>
### `StacksConfig.StackConfigItemCollection` - class : SmartList<StacksConfig.StackConfigItem> (implements IMoveable)

- `public new StacksConfig.StackConfigItemCollection()`

<a id="t-thumbnailconfig"></a>
### `ThumbnailConfig` - class

- `public new ThumbnailConfig()`
- `public new ThumbnailConfig(ThumbnailConfig cfg)`
- `public List<Int32> CaptionIds` (get)
- `public Boolean HideCaptions` (get/set)
- `public ComicTextElements TextElements` (get/set)
- `public virtual Object Clone()`

<a id="t-tileconfig"></a>
### `TileConfig` - class

- `public new TileConfig()`

<a id="t-watchfolder"></a>
### `WatchFolder` - class : DisposableObject

- `public new WatchFolder()`
- `public new WatchFolder(String path, Boolean watch)`
- `public FileSystemWatcher FileSystemWatcher` (get)
- `public String Folder` (get/set)
- `public Boolean Watch` (get/set)
- `protected virtual Void Dispose(Boolean disposing)`

<a id="t-watchfoldercollection"></a>
### `WatchFolderCollection` - class : SmartList<WatchFolder> (implements IMoveable)

- `public new WatchFolderCollection()`
- `public IEnumerable<String> Folders` (get)

---

[Back to the menu](../README.md)
