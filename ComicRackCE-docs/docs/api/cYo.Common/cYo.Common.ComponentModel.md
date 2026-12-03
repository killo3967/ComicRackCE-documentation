[API menu](../README.md) | `cYo.Common`

# `cYo.Common.ComponentModel`

- Types: 39 of 39 in the namespace

<a id="t-arrayconverter1"></a>
### `ArrayConverter<T>` - class : TypeConverter

- `public new ArrayConverter<T>()`
- `public virtual Boolean CanConvertFrom(ITypeDescriptorContext context, Type sourceType)`
- `public virtual Boolean CanConvertTo(ITypeDescriptorContext context, Type destinationType)`
- `public virtual Object ConvertFrom(ITypeDescriptorContext context, CultureInfo culture, Object value)`
- `public virtual Object ConvertTo(ITypeDescriptorContext context, CultureInfo culture, Object value, Type destinationType)`

<a id="t-chainedcomparer1"></a>
### `ChainedComparer<T>` - class : Comparer<T>

- `public new ChainedComparer<T>(IEnumerable<IComparer<T>> comparers)`
- `public new ChainedComparer<T>(IComparer<T>[] comparers)`
- `public virtual Int32 Compare(T x, T y)`

<a id="t-comparerextension"></a>
### `ComparerExtension` - static class

- `public static IComparer<T> Cast(IComparer comparer)`
- `public static IComparer<T> Chain(IEnumerable<IComparer<T>> comparerList)`
- `public static IComparer<T> Chain(IComparer<T> comparer, IComparer<T>[] comparers)`
- `public static Int32 Compare(IEnumerable<IComparer<T>> comparerList, T a, T b)`
- `public static Int32 Compare(T a, T b, Comparison<T>[] comparers)`
- `public static IComparer<T> Reverse(IComparer<T> comparer)`
- `public static IComparer<T> Wrap(IComparer comparer)`

<a id="t-componentextensions"></a>
### `ComponentExtensions` - static class

- `public static T GetData(WeakReference<T> obj)`
- `public static Boolean IsAlive(WeakReference<T> obj)`
- `public static Void SafeDispose(IDisposable obj)`

<a id="t-compoundsinglegrouper1"></a>
### `CompoundSingleGrouper<T>` - class (implements IGrouper<T>)

- `public new CompoundSingleGrouper<T>(IGrouper<T>[] groupers)`
- `public IGrouper<T>[] Groupers` (get)
- `public Boolean IsMultiGroup` (get)
- `public virtual IGroupInfo GetGroup(T item)`
- `public virtual IEnumerable<IGroupInfo> GetGroups(T item)`

<a id="t-disposableobject"></a>
### `DisposableObject` - abstract class

- `public new DisposableObject()`
- `public Boolean IsDisposed` (get)
- `protected virtual Void CheckDisposed()`
- `public virtual Void Dispose()`
- `protected virtual Void Dispose(Boolean disposing)`
- `protected virtual Void Finalize()`
- `public Void FinalizerIsOk()`

<a id="t-disposer"></a>
### `Disposer` - class : DisposableObject

- `public new Disposer(Action method, optional Boolean eatErrors)`
- `protected virtual Void Dispose(Boolean disposing)`

<a id="t-dummymatcher1"></a>
### `DummyMatcher<T>` - class (implements IMatcher<T>)

- `public new DummyMatcher<T>()`
- `public virtual IEnumerable<T> Match(IEnumerable<T> items)`

<a id="t-groupcontainer1"></a>
### `GroupContainer<T>` - class (implements IGroupContainer<T>, IGroupInfo)

- `public new GroupContainer<T>()`
- `public String Caption` (get)
- `public Int32 Index` (get)
- `public IGroupInfo Info` (get/set)
- `public List<T> Items` (get)
- `public Object Key` (get)
- `public virtual Int32 CompareTo(IGroupInfo other)`

<a id="t-grouperextensions"></a>
### `GrouperExtensions` - static class

- `public static IGrouper<T> Append(IGrouper<T> itemGrouper, IGrouper<T> grouper, Int32 max, optional Boolean removeIfContained)`
- `public static Boolean Contains(IGrouper<T> itemGrouper, IGrouper<T> grouper)`
- `public static IGrouper<T> First(IGrouper<T> itemGrouper)`
- `public static IEnumerable<IGrouper<T>> GetGroupers(IGrouper<T> itemGrouper)`

<a id="t-groupinfo"></a>
### `GroupInfo` - class (implements IGroupInfo)

- `public new GroupInfo(Object key, String caption, optional Int32 index)`
- `public new GroupInfo(String caption, Int32 index)`
- `public new GroupInfo(String caption)`
- `public String Caption` (get/set)
- `public Int32 Index` (get/set)
- `public Object Key` (get/set)
- `public static TR TRGroup` readonly (field)
- `public static String Unspecified` readonly (field)
- `public static Int32 Compare(IGroupInfo x, IGroupInfo y)`
- `public virtual Int32 CompareTo(IGroupInfo other)`
- `public static String CompressedName(String text)`
- `public static IGroupInfo GetAlphabetGroup(String text, Boolean articleAware)`
- `public static IGroupInfo GetCompressedNameGroup(String text)`
- `public static IEnumerable<IGroupInfo> GetCompressedNameGroups(String text)`
- `public static IGroupInfo GetDateGroup(DateTime date, optional String unknown)`
- `public static IGroupInfo GetFileSizeGroup(Int64 size)`

<a id="t-groupmanager1"></a>
### `GroupManager<T>` - class : GroupManager<T, GroupContainer<T>>

- `public new GroupManager<T>(IGrouper<T> grouper, IEnumerable<T> items)`
- `public new GroupManager<T>(IGrouper<T> grouper)`
- `public new GroupManager<T>()`

<a id="t-groupmanager2"></a>
### `GroupManager<T, G>` - class

- `public new GroupManager<T, G>(optional IGrouper<T> grouper, optional IEnumerable<T> items)`
- `public IGrouper<T> Grouper` (get/set)
- `public Void Add(T item)`
- `public Void AddRange(IEnumerable<T> items)`
- `public IEnumerable<G> GetGroups()`
- `public Void Reset()`

<a id="t-icompoundgroupinfo"></a>
### `ICompoundGroupInfo` - interface (implements IGroupInfo)

- `public IGroupInfo[] Infos` (get)

<a id="t-idatasize"></a>
### `IDataSize` - interface

- `public Int32 DataSize` (get)

<a id="t-idcomponent"></a>
### `IdComponent` - class : LiteComponent (implements ILiteComponent)

- `public new IdComponent()`
- `public Guid Id` (get/set)

<a id="t-idescription"></a>
### `IDescription` - interface

- `public String Description` (get)

<a id="t-iextendeddisposable"></a>
### `IExtendedDisposable` - interface

- `public Boolean IsDisposed` (get)

<a id="t-igroupable"></a>
### `IGroupable` - interface

- `public Boolean IsMultiGroup` (get)
- `public abstract IGroupInfo GetGroup()`
- `public abstract IEnumerable<IGroupInfo> GetGroups()`

<a id="t-igroupcontainer1"></a>
### `IGroupContainer<T>` - interface (implements IGroupInfo)

- `public IGroupInfo Info` (get/set)
- `public List<T> Items` (get)

<a id="t-igrouper1"></a>
### `IGrouper<T>` - interface

- `public Boolean IsMultiGroup` (get)
- `public abstract IGroupInfo GetGroup(T item)`
- `public abstract IEnumerable<IGroupInfo> GetGroups(T item)`

<a id="t-igroupinfo"></a>
### `IGroupInfo` - interface

- `public String Caption` (get)
- `public Int32 Index` (get)
- `public Object Key` (get)

<a id="t-iidentity"></a>
### `IIdentity` - interface

- `public Guid Id` (get)

<a id="t-iitemlock1"></a>
### `IItemLock<T>` - interface

- `public T Item` (get/set)
- `public Object LockObject` (get)
- `public Object Tag` (get/set)

<a id="t-ilitecomponent"></a>
### `ILiteComponent` - interface

- `public abstract T QueryService()`

<a id="t-imatcher1"></a>
### `IMatcher<T>` - interface

- `public abstract IEnumerable<T> Match(IEnumerable<T> items)`

<a id="t-inamed"></a>
### `INamed` - interface

- `public String Name` (get/set)

<a id="t-ioverride"></a>
### `IOverride` - interface

- `public Boolean Override` (get)

<a id="t-ipath"></a>
### `IPath` - interface

- `public String Arguments` (get/set)
- `public String FullPath` (get)
- `public String Path` (get/set)

<a id="t-itemlock1"></a>
### `ItemLock<T>` - class : DisposableObject (implements IItemLock<T>)

- `public new ItemLock<T>(T data, Object lockObject)`
- `public new ItemLock<T>(T data, Boolean synchronized)`
- `public new ItemLock<T>(T data)`
- `public T Item` (get/set)
- `public Object LockObject` (get/set)
- `public Object Tag` (get/set)
- `protected virtual Void Dispose(Boolean disposing)`

<a id="t-ivaluestore1"></a>
### `IValueStore<T>` - interface

- `public abstract T GetValue()`
- `public abstract Void SetValue(T value)`

<a id="t-litecomponent"></a>
### `LiteComponent` - class : DisposableObject (implements ILiteComponent)

- `public new LiteComponent()`
- `protected virtual Void OnServiceRequest(ServiceRequestEventArgs e)`
- `public virtual T QueryService()`

<a id="t-matchermode"></a>
### `MatcherMode` - enum

**Values** (2):

- And, Or

<a id="t-matcherset1"></a>
### `MatcherSet<T>` - class (implements IMatcher<T>)

- `public new MatcherSet<T>()`
- `public List<MatcherSetItem<T>> Matchers` (get)
- `public Void Add(IMatcher<T> matcher, MatcherMode mode, Boolean not)`
- `public Void And(IEnumerable<IMatcher<T>> em, Boolean not)`
- `public Void And(IEnumerable<IMatcher<T>> em)`
- `public Void And(IMatcher<T> matcher, optional Boolean not)`
- `public Void AndNot(IMatcher<T> matcher)`
- `public Void AndNot(IEnumerable<IMatcher<T>> em)`
- `public virtual IEnumerable<T> Match(IEnumerable<T> items)`
- `public static IEnumerable<T> Match(IEnumerable<MatcherSetItem<T>> matchers, IEnumerable<T> items)`
- `public Void Or(IMatcher<T> matcher, optional Boolean not)`
- `public Void Or(IEnumerable<IMatcher<T>> em, optional Boolean not)`
- `public Void OrNot(IEnumerable<IMatcher<T>> em)`
- `public Void OrNot(IMatcher<T> matcher)`

<a id="t-matchersetitem1"></a>
### `MatcherSetItem<T>` - class

- `public new MatcherSetItem<T>(MatcherMode mode, Boolean not, IMatcher<T> matcher)`
- `public IMatcher<T> Matcher` (get/set)
- `public MatcherMode Mode` (get/set)
- `public Boolean Not` (get/set)

<a id="t-namedidcomponent"></a>
### `NamedIdComponent` - class : IdComponent (implements ILiteComponent)

- `public new NamedIdComponent()`
- `public String Name` (get/set)
- `protected virtual Void OnNameChanged()`

<a id="t-reversecomparer1"></a>
### `ReverseComparer<T>` - class : Comparer<T>

- `public new ReverseComparer<T>(IComparer<T> comparer)`
- `public virtual Int32 Compare(T x, T y)`

<a id="t-servicerequesteventargs"></a>
### `ServiceRequestEventArgs` - class : EventArgs

- `public new ServiceRequestEventArgs(Type serviceType, Object service)`
- `public Object Service` (get/set)
- `public Type ServiceType` (get)

<a id="t-valuestore1"></a>
### `ValueStore<T>` - class (implements IValueStore<T>)

- `public new ValueStore<T>(Action<T> setCall, Func<T> getCall)`
- `public virtual T GetValue()`
- `public virtual Void SetValue(T value)`

---

[Back to the menu](../README.md)
