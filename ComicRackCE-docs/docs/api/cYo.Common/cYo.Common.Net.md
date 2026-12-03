[API menu](../README.md) | `cYo.Common`

# `cYo.Common.Net`

- Types: 13 of 13 in the namespace

<a id="t-broadcaster1"></a>
### `Broadcaster<T>` - class : DisposableObject (implements IBroadcast<T>)

- `public new Broadcaster<T>()`
- `public new Broadcaster<T>(Int32 port)`
- `public Boolean Listen` (get/set)
- `public IEnumerable<IPEndPoint> LocalEndpoints` (get)
- `public Int32 Port` (get/set)
- `public virtual Boolean Broadcast(T data)`
- `protected virtual Void Dispose(Boolean disposing)`
- `protected virtual Void OnReceivedData(IAsyncResult ar)`
- `protected virtual Void OnRecieved(BroadcastEventArgs<T> bea)`

<a id="t-broadcasteventargs1"></a>
### `BroadcastEventArgs<T>` - class : EventArgs

- `public new BroadcastEventArgs<T>(T data, IPAddress address)`
- `public IPAddress Address` (get)
- `public T Data` (get)

<a id="t-commit"></a>
### `Commit` - class

- `public new Commit()`
- `public CommitDetail commit` (get/set)
- `public String html_url` (get/set)
- `public String sha` (get/set)

<a id="t-commitdetail"></a>
### `CommitDetail` - class

- `public new CommitDetail()`
- `public String message` (get/set)

<a id="t-githubapi"></a>
### `GithubAPI` - class

- `public new GithubAPI(optional String sha1, optional String headTag)`
- `public String Commit` (get)
- `public Boolean IsUpdateAvailable` (get)
- `public String UpdateMessage` (get)
- `public Task ExecuteAsync()`
- `public static String LoadText(String url)`

<a id="t-githubcompareapi"></a>
### `GithubCompareAPI` - class

- `public new GithubCompareAPI()`
- `public Int32 ahead_by` (get/set)
- `public Int32 behind_by` (get/set)
- `public Commit[] commits` (get/set)
- `public String status` (get/set)
- `public Int32 total_commits` (get/set)

<a id="t-httpaccess"></a>
### `HttpAccess` - class

- `public new HttpAccess()`
- `public Boolean AskProxyCredentials` (get/set)
- `public Boolean AskSecureCredentials` (get/set)
- `public NetworkCredential ProxyCredentials` (get/set)
- `public NetworkCredential SecureCredentials` (get/set)
- `public String UserAgent` (get/set)
- `public static String DefaultUserAgent` (field)
- `public T GetResponse(Action create, Action<ICredentials> setProxyCredentials, Action<ICredentials> setSecureCredentials, Func<Uri> getProxyUri, Func<Uri> getConnectionUri, Func<T> connect)`
- `public Stream GetStream(Uri uri)`
- `public static Byte[] ReadBinary(String uri)`
- `public static String ReadText(String uri)`

<a id="t-ibroadcast1"></a>
### `IBroadcast<T>` - interface

- `public abstract Boolean Broadcast(T data)`

<a id="t-ipaddressextension"></a>
### `IPAddressExtension` - static class

- `public static Boolean IsPrivate(IPAddress address)`

<a id="t-ipaddressv4"></a>
### `IPAddressV4` - struct : ValueType

- `public new IPAddressV4(Int32 a, Int32 b, Int32 c, Int32 d)`
- `public new IPAddressV4(Byte[] bytes)`
- `public new IPAddressV4(String address)`
- `public Byte A` (get)
- `public Byte B` (get)
- `public Byte C` (get)
- `public Byte D` (get)
- `public static IPAddressV4 Empty` readonly (field)
- `public static IPAddressV4 Loopback` readonly (field)
- `public static IPAddressV4 PrivateEndA` readonly (field)
- `public static IPAddressV4 PrivateEndB` readonly (field)
- `public static IPAddressV4 PrivateEndC` readonly (field)
- `public static IPAddressV4 PrivateEndD` readonly (field)
- `public static IPAddressV4 PrivateStartA` readonly (field)
- `public static IPAddressV4 PrivateStartB` readonly (field)
- `public static IPAddressV4 PrivateStartC` readonly (field)
- `public static IPAddressV4 PrivateStartD` readonly (field)
- `public virtual Int32 CompareTo(IPAddressV4 other)`
- `public virtual Boolean Equals(Object obj)`
- `public Int32 GetAddress()`
- `public Byte[] GetAddressBytes()`
- `public virtual Int32 GetHashCode()`
- `public Int64 GetLongAddress()`
- `public Boolean InRange(IPAddressV4 a, IPAddressV4 b)`
- `public Boolean IsPrivate()`
- `public virtual String ToString()`
- `public static Boolean TryParse(String text, out IPAddressV4& address)`

<a id="t-serviceaddress"></a>
### `ServiceAddress` - class

- `public new ServiceAddress(IPAddress address)`
- `public new ServiceAddress(String host, String port, String path)`
- `public new ServiceAddress(String serviceAddress)`
- `public String Host` (get/set)
- `public Boolean IsValid` (get)
- `public String Port` (get/set)
- `public String Service` (get/set)
- `public static String Append(IPAddress address, String newPort, String newPath)`
- `public static String CompletePortAndPath(String host, String newPort, String newPath)`
- `public virtual Int32 GetHashCode()`
- `public static String GetWanAddress(Boolean refresh)`
- `public static String GetWanAddress()`
- `public static Boolean IsPrivate(String address)`
- `public virtual String ToString()`
- `public static Boolean TryParse(String address, out String& host, out String& port, out String& path)`

<a id="t-webimage"></a>
### `WebImage` - class : Component

- `public new WebImage()`
- `public new WebImage(IContainer container)`
- `public String CacheLocation` (get/set)
- `public TimeSpan CheckIntervall` (get/set)
- `public Image DefaultImage` (get/set)
- `public Bitmap Image` (get/set)
- `public String Name` (get/set)
- `public Uri Uri` (get/set)
- `public static String DefaultCacheLocation` (field)
- `protected virtual Void Dispose(Boolean disposing)`
- `public Void LoadImage()`
- `public Void LoadImage(String uri)`
- `protected virtual Void OnImageLoaded()`

<a id="t-webutility"></a>
### `WebUtility` - static class

- `public static String UrlEncode(String text)`

---

[Back to the menu](../README.md)
