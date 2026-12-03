[API menu](../README.md) | `cYo.Common`

# `cYo.Common.Threading`

- Types: 14 of 14 in the namespace

<a id="t-backgroundrunner"></a>
### `BackgroundRunner` - class : Component

- `public new BackgroundRunner()`
- `public Boolean Enabled` (get/set)
- `public Int32 Interval` (get/set)
- `public ISynchronizeInvoke Synchronize` (get/set)
- `protected virtual Void Dispose(Boolean disposing)`
- `protected virtual Void OnTick()`
- `public Void Start()`
- `public Void Stop()`

<a id="t-iasyncprocessingitem1"></a>
### `IAsyncProcessingItem<T>` - interface (implements IProcessingItem<T>, IProgressState)

_No declared members._

<a id="t-iprocessingitem1"></a>
### `IProcessingItem<T>` - interface (implements IProgressState)

- `public T Item` (get)

<a id="t-iprogressstate"></a>
### `IProgressState` - interface

- `public Boolean Abort` (get/set)
- `public Boolean ProgressAvailable` (get/set)
- `public String ProgressMessage` (get/set)
- `public Int32 ProgressPercentage` (get/set)
- `public ProgressState State` (get)

<a id="t-itemmonitor"></a>
### `ItemMonitor` - struct : ValueType

- `public Object LockItem` (get)
- `public static Boolean CatchThreadInterruptException` (field)
- `public virtual Void Dispose()`
- `public virtual Boolean Equals(Object obj)`
- `public virtual Int32 GetHashCode()`
- `public static IDisposable Lock(Object o)`

<a id="t-processingqueue1"></a>
### `ProcessingQueue<K>` - class : DisposableObject

- `public new ProcessingQueue<K>(Int32 threadCount, String name, ThreadPriority priority, Int32 size)`
- `public new ProcessingQueue<K>(String name, ThreadPriority priority, Int32 size)`
- `public new ProcessingQueue<K>(String name, optional ThreadPriority priority)`
- `public Int32 Count` (get)
- `public CultureInfo CurrentUICulture` (get/set)
- `public ProcessingQueueAddMode DefaultProcessingQueueAddMode` (get/set)
- `public Boolean IsActive` (get)
- `public IEnumerable<IProcessingItem<K>> PendingItemInfos` (get)
- `public IEnumerable<K> PendingItems` (get)
- `public ThreadPriority Priority` (get/set)
- `public Int32 Size` (get/set)
- `public IAsyncResult AddItem(K item, AsyncCallback processCallback)`
- `public IAsyncProcessingItem<K> AddItem(K item, Object callbackKey, AsyncCallback processCallback, ProcessingQueueAddMode mode)`
- `public IAsyncProcessingItem<K> AddItem(K item, Object callbackKey, AsyncCallback processCallback)`
- `public Void Clear()`
- `protected virtual Void Dispose(Boolean disposing)`
- `public Void RemoveItem(K item, optional Boolean dispose)`
- `public Void RemoveItems(Predicate<TK> predicate)`
- `public Void Stop(Boolean abort, Int32 timeOut)`
- `public Void Trim(Int32 size)`

<a id="t-processingqueueaddmode"></a>
### `ProcessingQueueAddMode` - enum

**Values** (2):

- AddToBottom, AddToTop

<a id="t-processrunner"></a>
### `ProcessRunner` - class : DisposableObject

- `public new ProcessRunner()`
- `public Boolean IsRunning` (get)
- `public ProcessPriorityClass Priority` (get/set)
- `public TimeSpan RunningTime` (get)
- `public DateTime StartTime` (get)
- `protected virtual Void Dispose(Boolean disposing)`
- `protected virtual Void OnParseOutput(ProcessRunnerOutputEventArgs poea)`
- `protected virtual Void OnStopped()`
- `public Void Run(String path, String arguments, Boolean waitForExit)`
- `public Void Run(String path, String arguments)`
- `public static Int32 RunElevated(String file, String arguments)`
- `public Void Stop()`

<a id="t-processrunneroutputeventargs"></a>
### `ProcessRunnerOutputEventArgs` - class : CancelEventArgs

- `public new ProcessRunnerOutputEventArgs(String text)`
- `public String Text` (get)

<a id="t-progressstate"></a>
### `ProgressState` - enum

**Values** (3):

- Waiting, Running, Completed

<a id="t-readwritelockextensions"></a>
### `ReadWriteLockExtensions` - static class

- `public static Boolean IgnoreUnlockErrors` readonly (field)
- `public static IEnumerable<T> ReadLock(IEnumerable<T> list, ReaderWriterLockSlim rwLock)`
- `public static IDisposable ReadLock(ReaderWriterLockSlim rwLock)`
- `public static IDisposable UpgradeableReadLock(ReaderWriterLockSlim rwLock)`
- `public static IDisposable WriteLock(ReaderWriterLockSlim rwLock)`

<a id="t-taskqueue1"></a>
### `TaskQueue<K>` - class : DisposableObject

- `public new TaskQueue<K>(IProducerConsumerCollection<TaskQueue<K>.ProcessingItem<K>> queue, optional Int32 workerCount)`
- `public new TaskQueue<K>(Int32 capacity, optional Int32 workerCount)`
- `public Void AddWorkers(Int32 count)`
- `protected virtual Void Dispose(Boolean disposing)`
- `public Boolean Enqeue(K key, Action<IProcessingItem<K>> action, optional Action<IProcessingItem<K>> completed)`

<a id="t-processingitem"></a>
### `TaskQueue<K>.ProcessingItem<K>` - class (implements IProcessingItem<K>, IProgressState)

- `public new TaskQueue<K>.ProcessingItem<K>(K key, Action<IProcessingItem<K>> action)`
- `public Boolean Abort` (get/set)
- `public Action<IProcessingItem<K>> Action` (get)
- `public K Item` (get)
- `public Boolean ProgressAvailable` (get/set)
- `public String ProgressMessage` (get/set)
- `public Int32 ProgressPercentage` (get/set)
- `public ProgressState State` (get)
- `public virtual Boolean Equals(Object x)`
- `public Void Execute()`
- `public virtual Int32 GetHashCode()`

<a id="t-threadutility"></a>
### `ThreadUtility` - static class

- `public static IEnumerable<Thread> ActiveThreads` (get)
- `public static Thread ForgroundThread` (get)
- `public static Boolean IsForegroundLocked` (get)
- `public static String StacksDump` (get)
- `public static Void Abort(Thread thread, Int32 timeOut)`
- `public static Void AddActiveThread(Thread t)`
- `public static Int32 Animate(Int32 time, Action<Single> animate)`
- `public static Int32 Animate(Int32 startTime, Int32 endTime, Action<Single> animate)`
- `public static Void Block(Action method)`
- `public static Void BreakForegroundLock()`
- `public static Thread CreateWorkerThread(String name, ThreadStart threadStart, ThreadPriority priority)`
- `public static Void DumpStacks(TextWriter tw)`
- `public static Void KeepAlive(optional Boolean withDisplay)`
- `public static Void RemoveActiveThread(Thread t)`
- `public static Thread RunInBackground(String name, ThreadStart method, optional ThreadPriority priority)`
- `public static IAsyncResult RunInThreadPool(Action method)`
- `public static IAsyncResult RunInThreadQueue(Action method)`

---

[Back to the menu](../README.md)
