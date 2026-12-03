[API menu](../README.md) | `cYo.Common`

# `cYo.Common.Collections`

- Types: 15 of 15 in the namespace

<a id="t-cache2"></a>
### `Cache<K, T>` - class : DisposableObject

- `public new Cache<K, T>(Int32 itemCapacity, Int32 sizeCapacity)`
- `public new Cache<K, T>(Int32 itemCapacity)`
- `public Int32 Count` (get)
- `public Int32 ItemCapacity` (get/set)
- `public Int32 MinimalTimeInCache` (get/set)
- `public Int64 Size` (get)
- `public Int64 SizeCapacity` (get/set)
- `public Void Clear(Boolean evenLocked)`
- `protected virtual Void Dispose(Boolean disposing)`
- `public K[] GetKeys()`
- `public Boolean IsCached(K key)`
- `public Boolean IsCaching(K key)`
- `public Boolean IsLocked(K key)`
- `public IItemLock<T> LockItem(K key, Func<K, T> create, Boolean dontUpdateAccess)`
- `public IItemLock<T> LockItem(K key, Boolean dontUpdateAccess)`
- `public IItemLock<T> LockItem(K key, T data)`
- `public IItemLock<T> LockItem(K key, Func<K, T> create)`
- `protected virtual Void OnItemAdded(CacheItemEventArgs<K, T> cacheItemEventArgs)`
- `protected virtual Void OnItemRemoved(CacheItemEventArgs<K, T> cacheItemEventArgs)`
- `protected virtual Void OnSizeChanged()`
- `public Void RemoveItem(K key, Boolean evenWhenLocked)`
- `public Void RemoveItem(K key)`
- `public Void RemoveKeys(Func<K, Boolean> select)`
- `public Void Trim()`
- `public Void UpdateKeys(Func<K, Boolean> select, Action<K> update)`

<a id="t-cacheitemeventargs2"></a>
### `CacheItemEventArgs<K, T>` - class : EventArgs

- `public new CacheItemEventArgs<K, T>(K key, T item)`
- `public T Item` (get)
- `public K Key` (get)

<a id="t-cursorlist1"></a>
### `CursorList<T>` - class : LinkedList<T>

- `public new CursorList<T>(Int32 maxSize)`
- `public new CursorList<T>()`
- `public Boolean CanMoveCursorNext` (get)
- `public Boolean CanMoveCursorPrevious` (get)
- `public LinkedListNode<T> CursorNode` (get)
- `public T CursorValue` (get)
- `public Int32 MaxSize` (get/set)
- `public static Int32 DefaultMaxSize` (field)
- `public Void AddAtCursor(LinkedListNode<T> node)`
- `public Void AddAtCursor(T value)`
- `public LinkedListNode<T> MoveCursorEnd()`
- `public LinkedListNode<T> MoveCursorNext()`
- `public LinkedListNode<T> MoveCursorPrevious()`
- `public LinkedListNode<T> MoveCursorStart()`

<a id="t-equality1"></a>
### `Equality<T>` - class : EqualityComparer<T>

- `public new Equality<T>(Func<T, T, Boolean> comparer, Func<T, Int32> hashCode)`
- `public static Equality<T> TypeEquality` (get)
- `public virtual Boolean Equals(T x, T y)`
- `public virtual Int32 GetHashCode(T x)`

<a id="t-imoveable"></a>
### `IMoveable` - interface

- `public abstract Void Move(Int32 oldIndex, Int32 newIndex)`

<a id="t-listextensions"></a>
### `ListExtensions` - static class

- `public static Boolean ParallelEnabled` (field)
- `public static IEnumerable<T> AddFirst(IEnumerable<T> list, T item)`
- `public static IEnumerable<T> AddLast(IEnumerable<T> list, T item)`
- `public static Void AddRange(ICollection<T> list, IEnumerable<T> items)`
- `public static Void AddRange(IDictionary<T, K> dict, IDictionary<T, K> values)`
- `public static IEnumerable<T> AsEnumerable(T[] data)`
- `public static ParallelQuery<T> AsParallelSafe(IEnumerable<T> list)`
- `public static IEnumerable<T> CatchExceptions(IEnumerable<T> src, optional Action<Exception> action)`
- `public static T[] CreateCopy(T[] data)`
- `public static Void Dispose(IEnumerable list)`
- `public static Int32 FindIndex(IEnumerable<T> list, Predicate<T> predicate)`
- `public static T FirstOrValue(IEnumerable<T> list, T value)`
- `public static Void ForEach(IEnumerable<T> list, Action<T> action)`
- `public static Void ForFirst(IEnumerable<T> list, Action<T> action)`
- `public static Int32 GetChildLevel(IEnumerable list, T item, Func<Object, IList> getItems, Int32 level)`
- `public static Int32 IndexOfReference(IEnumerable list, Object value)`
- `public static Boolean IsEmpty(IEnumerable<T> list)`
- `public static IEnumerable<T> Lock(IEnumerable<T> list, optional Boolean useSyncRoot)`
- `public static T Max(IEnumerable<T> items, Comparison<T> comparision)`
- `public static Void Move(IList list, Int32 oldIndex, Int32 newIndex)`
- `public static Void ParallelForEach(IEnumerable<T> items, Action<T> action)`
- `public static Void ParallelSort(IList<T> array, IComparer<T> comparer, optional Boolean forceSequential)`
- `public static Void ParallelSort(IList<T> array, Comparison<T> comparer, optional Boolean forceSequential)`
- `public static IList<T> Randomize(IList<T> list, optional Int32 seed)`
- `public static IEnumerable<T> Recurse(IEnumerable list, Func<Object, IEnumerable> getItems, optional Boolean bottomUp, optional Int32 maxLevel)`
- `public static Void RemoveAll(IList collection, Predicate<T> filter)`
- `public static Void RemoveAll(ICollection<T> collection, Predicate<T> filter)`
- `public static Void RemoveRange(ICollection<T> list, IEnumerable<T> items)`
- `public static Void RemoveReference(IList list, Object value)`
- `public static List<T> SafeAdd(List<T> list, T item)`
- `public static Void SafeForEach(IEnumerable<T> list, Action<T> action)`
- `public static T[] Sort(T[] array)`
- `public static Void Trim(IList list, Int32 length)`

<a id="t-mrulist1"></a>
### `MruList<T>` - class : SmartList<T> (implements IMoveable)

- `public new MruList<T>(Int32 maxCount)`
- `public new MruList<T>()`
- `public Int32 MaxCount` (get/set)
- `public Void UpdateMostRecent(T item)`

<a id="t-priorityqueue1"></a>
### `PriorityQueue<T>` - class

- `public new PriorityQueue<T>(optional IEqualityComparer<T> equality)`
- `public PriorityQueueAddMode AddMode` (get/set)
- `public Int32 Capacity` (get/set)
- `public Int32 Count` (get)
- `public Boolean IsSynchronized` (get)
- `public Object SyncRoot` (get)
- `public Boolean Add(T item)`
- `public Void Clear()`
- `public virtual Void CopyTo(T[] array, Int32 index)`
- `public virtual Void CopyTo(Array array, Int32 index)`
- `public Void Dispose()`
- `public virtual IEnumerator<T> GetEnumerator()`
- `public Boolean Remove(T item)`
- `public virtual T[] ToArray()`
- `public Void Trim(Int32 capacity)`
- `public virtual Boolean TryAdd(T item)`
- `public virtual Boolean TryTake(out T& item)`

<a id="t-priorityqueueaddmode"></a>
### `PriorityQueueAddMode` - enum

**Values** (2):

- AddToBottom, AddToTop

<a id="t-reverseindex2"></a>
### `ReverseIndex<T, K>` - class

- `public new ReverseIndex<T, K>()`
- `public IEnumerable<K> Keys` (get)
- `public Int32 Size` (get)
- `public Void Add(T item, IEnumerable<K> keys)`
- `public Void Add(T item, K key)`
- `public Void AddRange(IEnumerable<T> items, Func<T, IEnumerable<K>> predicate)`
- `public Void AddRange(IEnumerable<T> items, Func<T, K> predicate)`
- `public IEnumerable<T> Match(K key)`
- `public Void Remove(T item)`
- `public IEnumerable<T> Where(Func<K, Boolean> predicate)`

<a id="t-simplecache2"></a>
### `SimpleCache<K, T>` - class

- `public new SimpleCache<K, T>()`
- `public T Get(K key, Func<K, T> create)`

<a id="t-smartlist1"></a>
### `SmartList<T>` - class (implements IMoveable)

- `public new SmartList<T>(SmartListOptions flags)`
- `public new SmartList<T>()`
- `public new SmartList<T>(IEnumerable<T> list)`
- `public new SmartList<T>(SmartList<T> list)`
- `public Int32 Count` (get)
- `public T First` (get)
- `public SmartListOptions Flags` (get/set)
- `public Boolean IsReadOnly` (get)
- `public Boolean IsSynchronized` (get)
- `public T Item` (get/set)
- `public T Last` (get)
- `public Object SyncRoot` (get)
- `public static SmartList<T> Adapter(List<T> list, SmartListOptions flags)`
- `public static SmartList<T> Adapter(List<T> list)`
- `public virtual Void Add(T item)`
- `public Void AddRange(IEnumerable<T> list)`
- `public virtual Void Clear()`
- `public virtual Object Clone()`
- `public virtual Boolean Contains(T item)`
- `public SmartList<U> ConvertAll(Converter<T, U> converter)`
- `public virtual Void CopyTo(T[] array, Int32 arrayIndex)`
- `public Boolean Exists(Predicate<T> predicate)`
- `public T Find(Predicate<T> predicate)`
- `public SmartList<T> FindAll(Predicate<T> predicate)`
- `public Void ForEach(Action<T> action, optional Boolean copy)`
- `public virtual IEnumerator<T> GetEnumerator()`
- `public T GetItemOrDefault(Int32 i)`
- `protected IDisposable GetLock(Boolean write)`
- `public virtual Int32 IndexOf(T item)`
- `public virtual Void Insert(Int32 index, T item)`
- `public Boolean IsAtEnd(T item)`
- `public Boolean IsAtStart(T item)`
- `protected IEnumerable<T> LockedEnumerable()`
- `public Void Move(T item, Int32 newIndex)`
- `public virtual Void Move(Int32 oldIndex, Int32 newIndex)`
- `public Void MoveRelative(Int32 n, Int32 delta)`
- `public Void MoveRelative(T item, Int32 delta)`
- `public Void MoveToBeginning(T item)`
- `public Void MoveToEnd(T item)`
- `protected virtual Void OnClear()`
- `protected virtual Void OnClearCompleted()`
- `protected virtual Void OnInsert(Int32 index, T item)`
- `protected virtual Void OnInsertCompleted(Int32 index, T item)`
- `protected virtual Void OnRefreshCompleted()`
- `protected virtual Void OnRemove(Int32 index, T item)`
- `protected virtual Void OnRemoveCompleted(Int32 index, T item)`
- `protected virtual Void OnSet(Int32 index, T newItem, T oldItem)`
- `protected virtual Void OnSetCompleted(Int32 index, T item, T oldItem)`
- `protected virtual Void OnValidate(T item)`
- `public virtual Boolean Remove(T item)`
- `public virtual Void RemoveAt(Int32 index)`
- `public Void RemoveRange(IEnumerable<T> list)`
- `public Void Sort()`
- `public Void Sort(Comparison<T> comparison)`
- `public Void Sort(IComparer<T> comparer)`
- `public T[] ToArray()`
- `public List<T> ToList()`
- `public Void Trim(Int32 count)`
- `public Void TrimExcess()`
- `public Boolean TrueForAll(Predicate<T> predicate)`

<a id="t-smartlistaction"></a>
### `SmartListAction` - enum

**Values** (6):

- Insert, Remove, Set, Clear, Move, Refresh

<a id="t-smartlistchangedeventargs1"></a>
### `SmartListChangedEventArgs<T>` - class : EventArgs

- `public new SmartListChangedEventArgs<T>(SmartListAction action, Int32 index, T item, T oldItem)`
- `public SmartListAction Action` (get)
- `public Int32 Index` (get)
- `public T Item` (get)
- `public T OldItem` (get)

<a id="t-smartlistoptions"></a>
### `SmartListOptions` - enum

**Values** (12):

- None, Synchronized, DisableOnSet, DisableOnInsert, DisableOnRemove, DisableOnClear,
  DisableOnRefresh, ClearWithRemove, DisposeOnRemove, DisableCollectionChangedEvent,
  CheckedSet, Default

---

[Back to the menu](../README.md)
