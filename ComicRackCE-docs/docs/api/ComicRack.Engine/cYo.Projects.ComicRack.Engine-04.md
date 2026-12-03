[API menu](../README.md) | `ComicRack.Engine`

# `cYo.Projects.ComicRack.Engine (4/4: InformationSource - YesNo)`

- Types: 48 of 408 in the namespace
- Previous: [cYo.Projects.ComicRack.Engine-03.md](cYo.Projects.ComicRack.Engine-03.md)

<a id="t-informationsource"></a>
### `InformationSource` - enum

**Values** (10):

- AniList, ComicVine, GrandComicsDatabase, Kitsu, MangaDex, MangaUpdates, Marvel, Metron,
  MyAnimeList, LeagueOfComicGeeks

<a id="t-irefreshdisplay"></a>
### `IRefreshDisplay` - interface

- `public abstract Void RefreshDisplay()`

<a id="t-isettingschanged"></a>
### `ISettingsChanged` - interface

- `public abstract Void SettingsChanged()`

<a id="t-isharessettings"></a>
### `ISharesSettings` - interface

- `public String ExternalServerAddress` (get)
- `public Boolean LookForShared` (get/set)
- `public String PrivateListingPassword` (get)
- `public SmartList<ComicLibraryServerConfig> Shares` (get)

<a id="t-itemgroupcount"></a>
### `ItemGroupCount` - abstract class : SingleComicGrouper (implements IGrouper<ComicBook>)

- `protected new ItemGroupCount()`
- `public virtual IGroupInfo GetGroup(ComicBook item)`
- `protected abstract Int32 GetInt(ComicBook item)`
- `public static IGroupInfo GetNumberGroup(Int32 n)`

<a id="t-ivirtualtag"></a>
### `IVirtualTag` - interface

- `public String CaptionFormat` (get/set)
- `public String Description` (get/set)
- `public Int32 ID` (get)
- `public Boolean IsEnabled` (get/set)
- `public String Name` (get/set)
- `public String PropertyName` (get)

<a id="t-ivirtualtagsettings"></a>
### `IVirtualTagSettings` - interface

- `public List<VirtualTag> VirtualTags` (get)

<a id="t-locationstype"></a>
### `LocationsType` - class

- `public new LocationsType()`
- `public Collection<ResourceType> Location` (get)
- `public Boolean LocationSpecified` (get)

<a id="t-mangayesno"></a>
### `MangaYesNo` - enum

**Values** (4):

- No, Yes, YesAndRightToLeft, Unknown

<a id="t-metroninfo"></a>
### `MetronInfo` - class

- `public new MetronInfo()`
- `public AgeRatingType AgeRating` (get/set)
- `public Collection<ArcType> Arcs` (get)
- `public Boolean ArcsSpecified` (get)
- `public Collection<ResourceType> Characters` (get)
- `public Boolean CharactersSpecified` (get)
- `public String CollectionTitle` (get/set)
- `public DateTime CoverDate` (get/set)
- `public Boolean CoverDateSpecified` (get/set)
- `public Collection<CreditType> Credits` (get)
- `public Boolean CreditsSpecified` (get)
- `public Collection<GenreType> Genres` (get)
- `public Boolean GenresSpecified` (get)
- `public GtinType Gtin` (get/set)
- `public Collection<IdType> Ids` (get)
- `public Boolean IdsSpecified` (get)
- `public DateTime LastModified` (get/set)
- `public Boolean LastModifiedSpecified` (get/set)
- `public Collection<ResourceType> Locations` (get)
- `public Boolean LocationsSpecified` (get)
- `public String MangaVolume` (get/set)
- `public String Notes` (get/set)
- `public String Number` (get/set)
- `public Int32 PageCount` (get/set)
- `public Collection<PriceType> Prices` (get)
- `public Boolean PricesSpecified` (get)
- `public PublisherType Publisher` (get/set)
- `public Collection<ResourceType> Reprints` (get)
- `public Boolean ReprintsSpecified` (get)
- `public SeriesType Series` (get/set)
- `public DateTime StoreDate` (get/set)
- `public Boolean StoreDateSpecified` (get/set)
- `public Collection<ResourceType> Stories` (get)
- `public Boolean StoriesSpecified` (get)
- `public String Summary` (get/set)
- `public Collection<ResourceType> Tags` (get)
- `public Boolean TagsSpecified` (get)
- `public Collection<ResourceType> Teams` (get)
- `public Boolean TeamsSpecified` (get)
- `public Collection<UniverseType> Universes` (get)
- `public Boolean UniversesSpecified` (get)
- `public Collection<UrlType> UrLs` (get)
- `public Boolean UrLsSpecified` (get)

<a id="t-nametype"></a>
### `NameType` - class

- `public new NameType()`
- `public String Id` (get/set)
- `public String Lang` (get/set)
- `public String Value` (get/set)

<a id="t-networkmanager"></a>
### `NetworkManager` - class : DisposableObject

- `public new NetworkManager(DatabaseManager databaseManager, CacheManager cacheManager, ISharesSettings settings, Int32 privatePort, Int32 publicPort, Boolean disableBroadcast)`
- `public Broadcaster<BroadcastData> Broadcaster` (get)
- `public CacheManager CacheManager` (get)
- `public DatabaseManager DatabaseManager` (get)
- `public Boolean DisableBroadcast` (get/set)
- `public Dictionary<String, ShareInformation> LocalShares` (get)
- `public Int32 PrivatePort` (get/set)
- `public Int32 PublicPort` (get/set)
- `public SmartList<ComicLibraryServer> RunningServers` (get)
- `public ISharesSettings Settings` (get)
- `public static Int32 BroadcastPort` (field)
- `public Void BroadcastStart()`
- `public Void BroadcastStop()`
- `protected virtual Void Dispose(Boolean disposing)`
- `public Boolean HasActiveServers()`
- `public Boolean IsOwnServer(String serverAddress)`
- `public Boolean RecentServerActivity(optional Int32 seconds)`
- `public Void Start()`
- `public Void Stop()`

<a id="t-remoteserverstartedeventargs"></a>
### `NetworkManager.RemoteServerStartedEventArgs` - class : EventArgs

- `public new NetworkManager.RemoteServerStartedEventArgs(ShareInformation information)`
- `public ShareInformation Information` (get)

<a id="t-remoteserverstoppedeventargs"></a>
### `NetworkManager.RemoteServerStoppedEventArgs` - class : EventArgs

- `public new NetworkManager.RemoteServerStoppedEventArgs(String address)`
- `public String Address` (get)

<a id="t-packagemanager"></a>
### `PackageManager` - class

- `public new PackageManager(String path, String tempPath, Boolean commit)`
- `public Boolean IsValid` (get)
- `public String PackagePath` (get/set)
- `public String PendingPackagePath` (get/set)
- `public Void Commit()`
- `public IEnumerable<String> GetPackageNames()`
- `public IList<PackageManager.Package> GetPackages()`
- `public Boolean Install(String packageFile)`
- `public Boolean PackageExists(String name)`
- `public Boolean PackageFileExists(String file)`
- `public Void RemovePending()`
- `public Boolean Uninstall(PackageManager.Package package)`

<a id="t-package"></a>
### `PackageManager.Package` - class

- `public String Author` (get)
- `public String Description` (get)
- `public String HelpLink` (get)
- `public Image Image` (get)
- `public Boolean Installed` (get)
- `public String[] KeepFiles` (get)
- `public String Name` (get)
- `public String PackagePath` (get)
- `public PackageManager.PackageType PackageType` (get)
- `public String Version` (get)
- `public static PackageManager.Package CreateFromFile(String file)`
- `public static PackageManager.Package CreateFromPath(String name, String path, Boolean pending)`
- `public static PackageManager.Package CreateFromPath(String path, Boolean pending)`
- `public static String GetName(String file)`
- `public static Void UnzipFile(String packagePath, String targetPath)`

<a id="t-packagetype"></a>
### `PackageManager.PackageType` - enum

**Values** (4):

- None, Installed, PendingInstall, PendingRemove

<a id="t-packedlocalize"></a>
### `PackedLocalize` - class (implements IVirtualFolder)

- `public new PackedLocalize(IVirtualFolder loc)`
- `public virtual Stream Create(String path)`
- `public virtual Boolean CreateFolder(String path)`
- `public virtual Boolean FileExists(String path)`
- `public virtual IEnumerable<String> GetFiles(String path)`
- `public virtual Stream OpenRead(String path)`

<a id="t-pageseekorigin"></a>
### `PageSeekOrigin` - enum

**Values** (4):

- Beginning, End, Current, Absolute

<a id="t-pricestype"></a>
### `PricesType` - class

- `public new PricesType()`
- `public Collection<PriceType> Price` (get)
- `public Boolean PriceSpecified` (get)

<a id="t-pricetype"></a>
### `PriceType` - class

- `public new PriceType()`
- `public String Country` (get/set)
- `public Decimal Value` (get/set)

<a id="t-publishertype"></a>
### `PublisherType` - class

- `public new PublisherType()`
- `public String Id` (get/set)
- `public ResourceType Imprint` (get/set)
- `public String Name` (get/set)

<a id="t-queuemanager"></a>
### `QueueManager` - class : DisposableObject

- `public new QueueManager(DatabaseManager databaseManager, CacheManager cacheManager, IComicUpdateSettings settings, IEnumerable<DeviceSyncSettings> devices)`
- `public CacheManager CacheManager` (get)
- `public DatabaseManager DatabaseManager` (get)
- `public IEnumerable<DeviceSyncSettings> Devices` (get)
- `public SmartList<DeviceSyncError> DeviceSyncErrors` (get)
- `public ProcessingQueue<DeviceSyncSettings> DeviceSyncQueue` (get)
- `public ProcessingQueue<ComicBook> ExportComicsQueue` (get)
- `public SmartList<ComicExporter> ExportErrors` (get)
- `public Boolean IsActive` (get)
- `public Boolean IsInComicConversion` (get)
- `public Boolean IsInComicFileRefresh` (get)
- `public Boolean IsInComicFileUpdate` (get)
- `public Boolean IsInDeviceSync` (get)
- `public Int32 PendingComicConversions` (get)
- `public Int32 PendingDeviceSyncs` (get)
- `public ProcessingQueue<ComicBook> ReadComicBookInfoFileQueue` (get)
- `public ComicScanner Scanner` (get)
- `public IComicUpdateSettings Settings` (get)
- `public ProcessingQueue<ComicBook> UpdateComicBookDynamicQueue` (get)
- `public SmartList<ValueTuple<String, String>> UpdateErrors` (get)
- `public ProcessingQueue<ComicBook> WriteComicBookInfoFileQueue` (get)
- `public Void AddBookToDynamicUpdate(ComicBook cb, Boolean refresh)`
- `public Void AddBookToFileUpdate(ComicBook cb, Boolean alwaysWrite)`
- `public Void AddBookToFileUpdate(ComicBook cb)`
- `public Void AddBookToRefreshComicData(ComicBook cb)`
- `protected virtual Void Dispose(Boolean disposing)`
- `public Void ExportComic(ComicBook cb, ExportSetting setting, Int32 sequence)`
- `public Void ExportComic(IEnumerable<ComicBook> cbs, ExportSetting setting, Int32 sequence)`
- `public IEnumerable<QueueManager.IPendingTasks> GetQueues()`
- `public Void StartScan(Boolean all, Boolean removeMissing)`
- `public Void SynchronizeDevice(String key, IPAddress address)`
- `public Void SynchronizeDevice(DeviceSyncSettings dss, optional IPAddress address)`
- `public Boolean SynchronizeDevices()`
- `public Void WriteInfoToFileWithCacheUpdate(ComicBook cb)`

<a id="t-ipendingtasks"></a>
### `QueueManager.IPendingTasks` - interface

- `public Action Abort` (get)
- `public String AbortCommandText` (get)
- `public String Group` (get)
- `public String TasksImageKey` (get)
- `public abstract IList GetPendingItems()`

<a id="t-refreshinfooptions"></a>
### `RefreshInfoOptions` - enum

**Values** (5):

- None, DontReadInformation, ForceRefresh, GetFastPageCount, GetPageCount

<a id="t-reprintstype"></a>
### `ReprintsType` - class

- `public new ReprintsType()`
- `public Collection<ResourceType> Reprint` (get)
- `public Boolean ReprintSpecified` (get)

<a id="t-resourcetype"></a>
### `ResourceType` - class

- `public new ResourceType()`
- `public String Id` (get/set)
- `public String Value` (get/set)

<a id="t-rolestype"></a>
### `RolesType` - class

- `public new RolesType()`
- `public Collection<RoleType> Role` (get)
- `public Boolean RoleSpecified` (get)

<a id="t-roletype"></a>
### `RoleType` - class

- `public new RoleType()`
- `public String Id` (get/set)
- `public RoleValues Value` (get/set)

<a id="t-rolevalues"></a>
### `RoleValues` - enum

**Values** (42):

- Writer, Script, Story, Plot, Interviewer, Artist, Penciller, Breakdowns, Illustrator,
  Layouts, Inker, Embellisher, Finishes, InkAssists, Colorist, ColorSeparations, ColorAssists,
  ColorFlats, DigitalArtTechnician, GrayTone, Letterer, Cover, Editor, ConsultingEditor,
  AssistantEditor, AssociateEditor, GroupEditor, SeniorEditor, ManagingEditor,
  CollectionEditor, Production, Designer, LogoDesign, Translator, SupervisingEditor,
  ExecutiveEditor, EditorInChief, President, Publisher, ChiefCreativeOfficer,
  ExecutiveProducer, Other

<a id="t-scanitem"></a>
### `ScanItem` - abstract class

- `protected new ScanItem()`
- `public Boolean AutoRemove` (get/set)
- `public Boolean ForceRefreshInfo` (get/set)
- `public abstract IEnumerable<String> GetScanFiles()`

<a id="t-scanitemfileorfolder"></a>
### `ScanItemFileOrFolder` - class : ScanItem

- `public new ScanItemFileOrFolder(String fileOrFolder, Boolean all, Boolean removeMissing, optional Boolean forceRefreshInfo)`
- `public virtual IEnumerable<String> GetScanFiles()`
- `public virtual String ToString()`

<a id="t-searchableattribute"></a>
### `SearchableAttribute` - class : Attribute

- `public new SearchableAttribute(Boolean searchable)`
- `public new SearchableAttribute()`
- `public Boolean Searchable` (get)
- `public static Boolean IsSearchable(PropertyInfo pi)`

<a id="t-seriestype"></a>
### `SeriesType` - class

- `public new SeriesType()`
- `public Collection<NameType> AlternativeNames` (get)
- `public Boolean AlternativeNamesSpecified` (get)
- `public FormatType Format` (get/set)
- `public Boolean FormatSpecified` (get/set)
- `public String Id` (get/set)
- `public Int32 IssueCount` (get/set)
- `public Boolean IssueCountSpecified` (get/set)
- `public String Lang` (get/set)
- `public String Name` (get/set)
- `public String SortName` (get/set)
- `public String StartYear` (get/set)
- `public Int32 Volume` (get/set)
- `public Int32 VolumeCount` (get/set)
- `public Boolean VolumeCountSpecified` (get/set)
- `public Boolean VolumeSpecified` (get/set)

<a id="t-singlecomicgrouper"></a>
### `SingleComicGrouper` - abstract class : SingleGrouper<ComicBook> (implements IGrouper<ComicBook>)

- `protected new SingleComicGrouper()`
- `public virtual ComicBookMatcher CreateMatcher(IGroupInfo info)`
- `public static IGroupInfo GetNameGroup(String text)`

<a id="t-singlegrouper1"></a>
### `SingleGrouper<T>` - abstract class (implements IGrouper<T>)

- `protected new SingleGrouper<T>()`
- `public Boolean IsMultiGroup` (get)
- `public abstract IGroupInfo GetGroup(T item)`
- `public virtual IEnumerable<IGroupInfo> GetGroups(T item)`

<a id="t-storytype"></a>
### `StoryType` - class

- `public new StoryType()`
- `public Collection<ResourceType> Story` (get)
- `public Boolean StorySpecified` (get)

<a id="t-systempaths"></a>
### `SystemPaths` - class

- `public new SystemPaths(Boolean useLocal, String alternateConfig, String databasePath, String cachePath)`
- `public static String ApplicationPath` (get)
- `public String AlternateConfig` readonly (field)
- `public String ApplicationDataPath` readonly (field)
- `public static String CompanyName` readonly (field)
- `public String CustomThumbnailPath` readonly (field)
- `public String DatabasePath` readonly (field)
- `public String FileCachePath` readonly (field)
- `public String ImageCachePath` readonly (field)
- `public String LocalApplicationDataPath` readonly (field)
- `public String PendingScriptsPath` readonly (field)
- `public String PluginCachePath` readonly (field)
- `public static String ProductName` readonly (field)
- `public String ScriptPath` readonly (field)
- `public String ScriptPathSecondary` readonly (field)
- `public String ThumbnailCachePath` readonly (field)
- `public Boolean UseLocal` readonly (field)
- `public static String GetApplicationDataPath(Boolean useLocal, String alternateConfig)`
- `public static String GetLocalApplicationDataPath(Boolean useLocal, String alternateConfig)`

<a id="t-tagstype"></a>
### `TagsType` - class

- `public new TagsType()`
- `public Collection<ResourceType> Tag` (get)
- `public Boolean TagSpecified` (get)

<a id="t-teamstype"></a>
### `TeamsType` - class

- `public new TeamsType()`
- `public Collection<ResourceType> Team` (get)
- `public Boolean TeamSpecified` (get)

<a id="t-universestype"></a>
### `UniversesType` - class

- `public new UniversesType()`
- `public Collection<UniverseType> Universe` (get)
- `public Boolean UniverseSpecified` (get)

<a id="t-universetype"></a>
### `UniverseType` - class

- `public new UniverseType()`
- `public String Designation` (get/set)
- `public String Id` (get/set)
- `public String Name` (get/set)

<a id="t-urlstype"></a>
### `UrlsType` - class

- `public new UrlsType()`
- `public Collection<UrlType> Url` (get)
- `public Boolean UrlSpecified` (get)

<a id="t-urltype"></a>
### `UrlType` - class

- `public new UrlType()`
- `public Boolean Primary` (get/set)
- `public Boolean PrimarySpecified` (get/set)
- `public String Value` (get/set)

<a id="t-valuesstore"></a>
### `ValuesStore` - class

- `public new ValuesStore(String store)`
- `public ValuesStore Add(String key, String value)`
- `public ValuesStore Clear()`
- `public String Get(String key)`
- `public static String GetValue(String store, String key)`
- `public static IEnumerable<StringPair> GetValues(String store)`
- `public IEnumerable<StringPair> GetValues()`
- `public ValuesStore Remove(String key)`
- `public virtual String ToString()`

<a id="t-virtualtag"></a>
### `VirtualTag` - class (implements IVirtualTag)

- `public new VirtualTag()`
- `public new VirtualTag(Int32 id, String name, String description, String captionFormat, optional Boolean isEnabled, optional Boolean isDefault)`
- `public String CaptionFormat` (get/set)
- `public String Description` (get/set)
- `public String DisplayMember` (get)
- `public Int32 ID` (get/set)
- `public Boolean IsDefault` (get/set)
- `public Boolean IsEnabled` (get/set)
- `public String Name` (get/set)
- `public String PropertyName` (get)
- `public Boolean Equals(VirtualTag vtag)`
- `public virtual Boolean Equals(Object obj)`
- `public virtual Int32 GetHashCode()`

<a id="t-virtualtagscollection"></a>
### `VirtualTagsCollection` - class : Dictionary<Int32, IVirtualTag>

- `public static VirtualTagsCollection Tags` (get)
- `public IVirtualTag GetValue(Int32 i)`
- `public static Void RegisterSettings(IVirtualTagSettings settings)`

<a id="t-yesno"></a>
### `YesNo` - enum

**Values** (3):

- No, Yes, Unknown

---

[Back to the menu](../README.md)
