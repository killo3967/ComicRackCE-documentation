[API menu](../README.md) | `ComicRack.Engine`

# `cYo.Projects.ComicRack.Engine.IO.Network`

- Types: 26 of 26 in the namespace

<a id="t-broadcastdata"></a>
### `BroadcastData` - class

- `public new BroadcastData()`
- `public new BroadcastData(BroadcastType broadcastType, optional String serverName, optional Int32 serverPort)`
- `public BroadcastType BroadcastType` (get/set)
- `public String ServerName` (get/set)
- `public Int32 ServerPort` (get/set)

<a id="t-broadcasttype"></a>
### `BroadcastType` - enum

**Values** (4):

- ClientStarted, ClientStopped, ServerStarted, ServerStopped

<a id="t-comiclibraryclient"></a>
### `ComicLibraryClient` - class : DisposableObject

- `public String Password` (get/set)
- `public IRemoteComicLibrary RemoteLibrary` (get/set)
- `public ShareInformation ShareInformation` (get)
- `public static ComicLibraryClient Connect(String address, ShareInformation information)`
- `public static ComicLibraryClient Connect(ShareInformation info)`
- `public static ComicLibraryClient Connect(String address)`
- `public Boolean Connect()`
- `protected virtual Void Dispose(Boolean disposing)`
- `public ComicLibrary GetRemoteLibrary()`
- `public static String GetServerId(String address)`
- `public static ShareInformation GetServerInfo(String address)`

<a id="t-comiclibraryserver"></a>
### `ComicLibraryServer` - class (implements IRemoteComicLibrary, IRemoteServerInfo)

- `public new ComicLibraryServer(ComicLibraryServerConfig config, Func<ComicLibrary> getComicLibrary, IPagePool pagePool, IThumbnailPool thumbPool, IBroadcast<BroadcastData> broadcaster)`
- `public IBroadcast<BroadcastData> Broadcaster` (get)
- `public static X509Certificate2 Certificate` (get)
- `public ComicLibrary ComicLibrary` (get)
- `public ComicLibraryServerConfig Config` (get)
- `public String Id` (get)
- `public Boolean IsAnnounced` (get)
- `public Boolean IsRunning` (get)
- `public Boolean IsValid` (get)
- `public IPagePool PagePool` (get/set)
- `public Boolean PingEnabled` (get/set)
- `public ServerStatistics Statistics` (get)
- `public IThumbnailPool ThumbPool` (get/set)
- `public static String ExternalServerAddress` (field)
- `public static String InfoPoint` (field)
- `public static String LibraryPoint` (field)
- `public static Int32 ServerAnnounceTime` (field)
- `public static Int32 ServerPingTime` (field)
- `public Void AddStats(ServerStatistics.StatisticType type, optional Int32 size)`
- `public Void AnnouncedServerRefresh()`
- `public Void AnnouncedServerRemove()`
- `public Void AnnounceServer()`
- `public Void CheckPrivateNetwork()`
- `public static Binding CreateChannel(Boolean secure)`
- `public virtual Void Dispose()`
- `public String GetAnnouncementUri()`
- `public static IPAddress GetClientIp()`
- `public static String GetExternalServiceAddress()`
- `public static IEnumerable<ShareInformation> GetPublicServers(ServerOptions optionsMask, String password)`
- `public Boolean Start()`
- `public static IEnumerable<ComicLibraryServer> Start(IEnumerable<ComicLibraryServerConfig> servers, Int32 port, Func<ComicLibrary> getComicLibrary, IPagePool pagePool, IThumbnailPool thumbPool, IBroadcast<BroadcastData> broadcaster)`
- `public Void Stop()`

<a id="t-comiclibraryserverconfig"></a>
### `ComicLibraryServerConfig` - class

- `public new ComicLibraryServerConfig()`
- `public String Description` (get/set)
- `public Boolean IsEditable` (get/set)
- `public Boolean IsExportable` (get/set)
- `public Boolean IsInternet` (get/set)
- `public Boolean IsPrivate` (get/set)
- `public Boolean IsProtected` (get/set)
- `public Boolean IsValidShare` (get)
- `public LibraryShareMode LibraryShareMode` (get/set)
- `public String Name` (get/set)
- `public Boolean OnlyPrivateConnections` (get/set)
- `public ServerOptions Options` (get/set)
- `public Int32 PageQuality` (get/set)
- `public String Password` (get/set)
- `public String PrivateListPassword` (get/set)
- `public String ProtectionPassword` (get)
- `public String ServiceName` (get/set)
- `public Int32 ServicePort` (get/set)
- `public SmartList<Guid> SharedItems` (get)
- `public Int32 ThumbnailQuality` (get/set)
- `public static Int32 DefaultPrivateServicePort` (field)
- `public static Int32 DefaultPublicServicePort` (field)
- `public static String DefaultServiceName` (field)

<a id="t-equalitycomparer"></a>
### `ComicLibraryServerConfig.EqualityComparer` - class

- `public new ComicLibraryServerConfig.EqualityComparer()`
- `public virtual Boolean Equals(ComicLibraryServerConfig x, ComicLibraryServerConfig y)`
- `public virtual Int32 GetHashCode(ComicLibraryServerConfig obj)`

<a id="t-getlistcompletedeventargs"></a>
### `GetListCompletedEventArgs` - class : AsyncCompletedEventArgs

- `public ServerInfo[] Result` (get)

<a id="t-getlistcompletedeventhandler"></a>
### `GetListCompletedEventHandler` - class : MulticastDelegate

- `public new GetListCompletedEventHandler(Object object, IntPtr method)`
- `public virtual IAsyncResult BeginInvoke(Object sender, GetListCompletedEventArgs e, AsyncCallback callback, Object object)`
- `public virtual Void EndInvoke(IAsyncResult result)`
- `public virtual Void Invoke(Object sender, GetListCompletedEventArgs e)`

<a id="t-iremotecomiclibrary"></a>
### `IRemoteComicLibrary` - interface

- `public Boolean IsValid` (get)
- `public abstract Byte[] GetImage(Guid comicGuid, Int32 index)`
- `public abstract Int32 GetImageCount(Guid comicGuid)`
- `public abstract Byte[] GetLibraryData()`
- `public abstract Byte[] GetThumbnailImage(Guid comicGuid, Int32 index)`
- `public abstract Void UpdateComic(Guid comicGuid, String propertyName, Object value)`

<a id="t-iremoteserverinfo"></a>
### `IRemoteServerInfo` - interface

- `public String Description` (get)
- `public String Id` (get)
- `public String Name` (get)
- `public ServerOptions Options` (get)

<a id="t-leancomicrackserver"></a>
### `LeanComicRackServer` - class

- `public new LeanComicRackServer()`

<a id="t-librarysharemode"></a>
### `LibraryShareMode` - enum

**Values** (3):

- None, All, Selected

<a id="t-refreshcompletedeventargs"></a>
### `RefreshCompletedEventArgs` - class : AsyncCompletedEventArgs

- `public Boolean Result` (get)

<a id="t-refreshcompletedeventhandler"></a>
### `RefreshCompletedEventHandler` - class : MulticastDelegate

- `public new RefreshCompletedEventHandler(Object object, IntPtr method)`
- `public virtual IAsyncResult BeginInvoke(Object sender, RefreshCompletedEventArgs e, AsyncCallback callback, Object object)`
- `public virtual Void EndInvoke(IAsyncResult result)`
- `public virtual Void Invoke(Object sender, RefreshCompletedEventArgs e)`

<a id="t-registercompletedeventargs"></a>
### `RegisterCompletedEventArgs` - class : AsyncCompletedEventArgs

- `public Boolean Result` (get)

<a id="t-registercompletedeventhandler"></a>
### `RegisterCompletedEventHandler` - class : MulticastDelegate

- `public new RegisterCompletedEventHandler(Object object, IntPtr method)`
- `public virtual IAsyncResult BeginInvoke(Object sender, RegisterCompletedEventArgs e, AsyncCallback callback, Object object)`
- `public virtual Void EndInvoke(IAsyncResult result)`
- `public virtual Void Invoke(Object sender, RegisterCompletedEventArgs e)`

<a id="t-remotecomicbookprovider"></a>
### `RemoteComicBookProvider` - class : ImageProvider (implements IImageProvider)

- `public new RemoteComicBookProvider(Guid comicId, ComicLibraryClient client)`
- `public ImageProviderCapabilities Capabilities` (get)
- `public Int32 FormatId` (get)
- `public virtual String CreateHash()`
- `protected virtual Void OnCheckSource()`
- `protected virtual Void OnParse()`
- `protected virtual Byte[] OnRetrieveSourceByteImage(Int32 index)`
- `protected virtual ThumbnailImage OnRetrieveThumbnailImage(Int32 index)`

<a id="t-serverinfo"></a>
### `ServerInfo` - class

- `public new ServerInfo()`
- `public String Comment` (get/set)
- `public String Name` (get/set)
- `public Int32 Options` (get/set)
- `public String Uri` (get/set)

<a id="t-serveroptions"></a>
### `ServerOptions` - enum

**Values** (5):

- None, ShareNeedsPassword, ShareIsEditable, ShareIsExportable, All

<a id="t-serverstatistics"></a>
### `ServerStatistics` - class

- `public new ServerStatistics()`
- `public IEnumerable<ServerStatistics.StatisticItem> Items` (get)
- `public Void Add(String client, ServerStatistics.StatisticType type, optional Int32 size)`
- `public ServerStatistics.StatisticResult GetResult(optional Int32 seconds)`
- `public ServerStatistics.StatisticResult GetResult(TimeSpan timeSpan)`
- `public Boolean WasActive(TimeSpan timeSpan)`
- `public Boolean WasActive(optional Int32 seconds)`

<a id="t-statisticitem"></a>
### `ServerStatistics.StatisticItem` - class

- `public new ServerStatistics.StatisticItem(String client, ServerStatistics.StatisticType type, optional Int32 size)`
- `public String Client` (get/set)
- `public Int32 Size` (get/set)
- `public DateTime TimeStamp` (get)
- `public ServerStatistics.StatisticType Type` (get/set)

<a id="t-statisticresult"></a>
### `ServerStatistics.StatisticResult` - class

- `public new ServerStatistics.StatisticResult()`
- `public new ServerStatistics.StatisticResult(IEnumerable<ServerStatistics.StatisticItem> items, TimeSpan timeSpan)`
- `public Int32 ClientCount` (get)
- `public Int32 FailedAuthenticationCount` (get)
- `public Int32 InfoRequestCount` (get)
- `public Int32 LibraryRequestCount` (get)
- `public Int64 LibraryRequestSize` (get)
- `public Int32 PageRequestCount` (get)
- `public Int64 PageRequestSize` (get)
- `public Int32 ThumbnailRequestCount` (get)
- `public Int64 ThumbnailRequestSize` (get)
- `public Int64 TotalRequestSize` (get)
- `public Void Add(ServerStatistics.StatisticResult sr)`

<a id="t-statistictype"></a>
### `ServerStatistics.StatisticType` - enum

**Values** (5):

- InfoRequest, LibraryRequest, PageRequest, ThumbnailRequest, FailedAuthentication

<a id="t-shareinformation"></a>
### `ShareInformation` - class

- `public new ShareInformation()`
- `public String Comment` (get/set)
- `public String Id` (get/set)
- `public Boolean IsEditable` (get)
- `public Boolean IsExportable` (get)
- `public Boolean IsLocal` (get/set)
- `public Boolean IsProtected` (get)
- `public String Name` (get/set)
- `public ServerOptions Options` (get/set)
- `public String Uri` (get/set)

<a id="t-unregistercompletedeventargs"></a>
### `UnregisterCompletedEventArgs` - class : AsyncCompletedEventArgs

- `public Boolean Result` (get)

<a id="t-unregistercompletedeventhandler"></a>
### `UnregisterCompletedEventHandler` - class : MulticastDelegate

- `public new UnregisterCompletedEventHandler(Object object, IntPtr method)`
- `public virtual IAsyncResult BeginInvoke(Object sender, UnregisterCompletedEventArgs e, AsyncCallback callback, Object object)`
- `public virtual Void EndInvoke(IAsyncResult result)`
- `public virtual Void Invoke(Object sender, UnregisterCompletedEventArgs e)`

---

[Back to the menu](../README.md)
