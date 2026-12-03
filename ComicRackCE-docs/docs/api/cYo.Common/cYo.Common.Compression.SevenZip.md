[API menu](../README.md) | `cYo.Common`

# `cYo.Common.Compression.SevenZip`

- Types: 36 of 36 in the namespace

<a id="t-archivepropid"></a>
### `ArchivePropId` - enum

**Values** (9):

- kName, kClassID, kExtension, kAddExtension, kUpdate, kKeepName, kStartSignature,
  kFinishSignature, kAssociate

<a id="t-askmode"></a>
### `AskMode` - enum

**Values** (3):

- kExtract, kTest, kSkip

<a id="t-createobjectdelegate"></a>
### `CreateObjectDelegate` - class : MulticastDelegate

- `public new CreateObjectDelegate(Object object, IntPtr method)`
- `public virtual IAsyncResult BeginInvoke(ref Guid& classID, ref Guid& interfaceID, out Object& outObject, AsyncCallback callback, Object object)`
- `public virtual Int32 EndInvoke(ref Guid& classID, ref Guid& interfaceID, out Object& outObject, IAsyncResult result)`
- `public virtual Int32 Invoke(ref Guid& classID, ref Guid& interfaceID, out Object& outObject)`

<a id="t-extracttostreamcallback"></a>
### `ExtractToStreamCallback` - class (implements IProgress, IArchiveExtractCallback)

- `public new ExtractToStreamCallback(Int32 fileNumber, Stream ms)`
- `public virtual Int32 GetStream(Int32 index, out ISequentialOutStream& outStream, AskMode askExtractMode)`
- `public virtual Void PrepareOperation(AskMode askExtractMode)`
- `public virtual Void SetCompleted(ref Int64& completeValue)`
- `public virtual Void SetOperationResult(OperationResult resultEOperationResult)`
- `public virtual Void SetTotal(Int64 total)`

<a id="t-filetimetype"></a>
### `FileTimeType` - enum

**Values** (3):

- kWindows, kUnix, kDOS

<a id="t-gethandlerproperty2delegate"></a>
### `GetHandlerProperty2Delegate` - class : MulticastDelegate

- `public new GetHandlerProperty2Delegate(Object object, IntPtr method)`
- `public virtual IAsyncResult BeginInvoke(Int32 formatIndex, ArchivePropId propID, ref PropVariant& value, AsyncCallback callback, Object object)`
- `public virtual Int32 EndInvoke(ref PropVariant& value, IAsyncResult result)`
- `public virtual Int32 Invoke(Int32 formatIndex, ArchivePropId propID, ref PropVariant& value)`

<a id="t-gethandlerpropertydelegate"></a>
### `GetHandlerPropertyDelegate` - class : MulticastDelegate

- `public new GetHandlerPropertyDelegate(Object object, IntPtr method)`
- `public virtual IAsyncResult BeginInvoke(ArchivePropId propID, ref PropVariant& value, AsyncCallback callback, Object object)`
- `public virtual Int32 EndInvoke(ref PropVariant& value, IAsyncResult result)`
- `public virtual Int32 Invoke(ArchivePropId propID, ref PropVariant& value)`

<a id="t-getnumberofformatsdelegate"></a>
### `GetNumberOfFormatsDelegate` - class : MulticastDelegate

- `public new GetNumberOfFormatsDelegate(Object object, IntPtr method)`
- `public virtual IAsyncResult BeginInvoke(out Int32& numFormats, AsyncCallback callback, Object object)`
- `public virtual Int32 EndInvoke(out Int32& numFormats, IAsyncResult result)`
- `public virtual Int32 Invoke(out Int32& numFormats)`

<a id="t-iarchiveextractcallback"></a>
### `IArchiveExtractCallback` - interface

- `public abstract Int32 GetStream(Int32 index, out ISequentialOutStream& outStream, AskMode askExtractMode)`
- `public abstract Void PrepareOperation(AskMode askExtractMode)`
- `public abstract Void SetCompleted(ref Int64& completeValue)`
- `public abstract Void SetOperationResult(OperationResult resultEOperationResult)`
- `public abstract Void SetTotal(Int64 total)`

<a id="t-iarchiveopencallback"></a>
### `IArchiveOpenCallback` - interface

- `public abstract Void SetCompleted(IntPtr files, IntPtr bytes)`
- `public abstract Void SetTotal(IntPtr files, IntPtr bytes)`

<a id="t-iarchiveopenvolumecallback"></a>
### `IArchiveOpenVolumeCallback` - interface

- `public abstract Void GetProperty(ItemPropId propID, IntPtr value)`
- `public abstract Int32 GetStream(String name, out IInStream& inStream)`

<a id="t-iarchiveupdatecallback"></a>
### `IArchiveUpdateCallback` - interface

- `public abstract Void GetProperty(Int32 index, ItemPropId propID, IntPtr value)`
- `public abstract Void GetStream(Int32 index, out ISequentialInStream& inStream)`
- `public abstract Void GetUpdateItemInfo(Int32 index, out Int32& newData, out Int32& newProperties, out Int32& indexInArchive)`
- `public abstract Void SetCompleted(ref Int64& completeValue)`
- `public abstract Void SetOperationResult(Int32 operationResult)`
- `public abstract Void SetTotal(Int64 total)`

<a id="t-iarchiveupdatecallback2"></a>
### `IArchiveUpdateCallback2` - interface

- `public abstract Void GetProperty(Int32 index, ItemPropId propID, IntPtr value)`
- `public abstract Void GetStream(Int32 index, out ISequentialInStream& inStream)`
- `public abstract Void GetUpdateItemInfo(Int32 index, out Int32& newData, out Int32& newProperties, out Int32& indexInArchive)`
- `public abstract Void GetVolumeSize(Int32 index, out Int64& size)`
- `public abstract Void GetVolumeStream(Int32 index, out ISequentialOutStream& volumeStream)`
- `public abstract Void SetCompleted(ref Int64& completeValue)`
- `public abstract Void SetOperationResult(Int32 operationResult)`
- `public abstract Void SetTotal(Int64 total)`

<a id="t-icryptogettextpassword"></a>
### `ICryptoGetTextPassword` - interface

- `public abstract Int32 CryptoGetTextPassword(out String& password)`

<a id="t-icryptogettextpassword2"></a>
### `ICryptoGetTextPassword2` - interface

- `public abstract Void CryptoGetTextPassword2(out Boolean& passwordIsDefined, out String& password)`

<a id="t-iinarchive"></a>
### `IInArchive` - interface

- `public abstract Int32 Close()`
- `public abstract Int32 Extract(Int32[] indices, Int32 numItems, Int32 testMode, IArchiveExtractCallback extractCallback)`
- `public abstract Void GetArchiveProperty(Int32 propID, ref PropVariant& value)`
- `public abstract Void GetArchivePropertyInfo(Int32 index, String name, ref Int32& propID, ref Int16& varType)`
- `public abstract Int32 GetNumberOfArchiveProperties()`
- `public abstract Int32 GetNumberOfItems()`
- `public abstract Int32 GetNumberOfProperties()`
- `public abstract Void GetProperty(Int32 index, ItemPropId propID, ref PropVariant& value)`
- `public abstract Void GetPropertyInfo(Int32 index, out String& name, out ItemPropId& propID, out Int16& varType)`
- `public abstract Int32 Open(IInStream stream, ref Int64& maxCheckStartPosition, IArchiveOpenCallback openArchiveCallback)`

<a id="t-iinarchivegetstream"></a>
### `IInArchiveGetStream` - interface

- `public abstract ISequentialInStream GetStream(Int32 index)`

<a id="t-iinstream"></a>
### `IInStream` - interface

- `public abstract Int32 Read(out Byte[] data, Int32 size)`
- `public abstract Void Seek(Int64 offset, Int32 seekOrigin, IntPtr newPosition)`

<a id="t-instreamtimedwrapper"></a>
### `InStreamTimedWrapper` - class : StreamWrapper (implements ISequentialInStream, IInStream)

- `public new InStreamTimedWrapper(Stream baseStream)`
- `public String BaseStreamFileName` (get)
- `protected virtual Void Dispose(Boolean disposing)`
- `public Void Flush()`
- `public virtual Int32 Read(Byte[] data, Int32 size)`
- `public virtual Void Seek(Int64 offset, Int32 seekOrigin, IntPtr newPosition)`

<a id="t-instreamwrapper"></a>
### `InStreamWrapper` - class : StreamWrapper (implements ISequentialInStream, IInStream)

- `public new InStreamWrapper(Stream baseStream)`
- `public Int64 GetSize()`
- `public virtual Int32 Read(Byte[] data, Int32 size)`

<a id="t-ioutarchive"></a>
### `IOutArchive` - interface

- `public abstract FileTimeType GetFileTimeType()`
- `public abstract Void UpdateItems(ISequentialOutStream outStream, Int32 numItems, IArchiveUpdateCallback updateCallback)`

<a id="t-ioutstream"></a>
### `IOutStream` - interface

- `public abstract Void Seek(Int64 offset, Int32 seekOrigin, IntPtr newPosition)`
- `public abstract Int32 SetSize(Int64 newSize)`
- `public abstract Int32 Write(Byte[] data, Int32 size, IntPtr processedSize)`

<a id="t-ioutstreamflush"></a>
### `IOutStreamFlush` - interface

- `public abstract Void Flush()`

<a id="t-iprogress"></a>
### `IProgress` - interface

- `public abstract Void SetCompleted(ref Int64& completeValue)`
- `public abstract Void SetTotal(Int64 total)`

<a id="t-isequentialinstream"></a>
### `ISequentialInStream` - interface

- `public abstract Int32 Read(out Byte[] data, Int32 size)`

<a id="t-isequentialoutstream"></a>
### `ISequentialOutStream` - interface

- `public abstract Int32 Write(Byte[] data, Int32 size, IntPtr processedSize)`

<a id="t-isetproperties"></a>
### `ISetProperties` - interface

- `public abstract Void SetProperties(String[] names, IntPtr values, Int32 numProperties)`

<a id="t-istreamgetsize"></a>
### `IStreamGetSize` - interface

- `public abstract Int64 GetSize()`

<a id="t-itempropid"></a>
### `ItemPropId` - enum

**Values** (55):

- kpidNoProperty, kpidHandlerItemIndex, kpidPath, kpidName, kpidExtension, kpidIsFolder,
  kpidSize, kpidPackedSize, kpidAttributes, kpidCreationTime, kpidLastAccessTime,
  kpidLastWriteTime, kpidSolid, kpidCommented, kpidEncrypted, kpidSplitBefore, kpidSplitAfter,
  kpidDictionarySize, kpidCRC, kpidType, kpidIsAnti, kpidMethod, kpidHostOS, kpidFileSystem,
  kpidUser, kpidGroup, kpidBlock, kpidComment, kpidPosition, kpidPrefix, kpidNumSubFolders,
  kpidNumSubFiles, kpidUnpackVer, kpidVolume, kpidIsVolume, kpidOffset, kpidLinks,
  kpidNumBlocks, kpidNumVolumes, kpidTimeType, kpidBit64, kpidBigEndian, kpidCpu, kpidPhySize,
  kpidHeadersSize, kpidChecksum, kpidCharacts, kpidVa, kpidTotalSize, kpidFreeSpace,
  kpidClusterSize, kpidVolumeName, kpidLocalName, kpidProvider, kpidUserDefined

<a id="t-knownsevenzipformat"></a>
### `KnownSevenZipFormat` - enum

**Values** (21):

- SevenZip, Arj, BZip2, Cab, Chm, Compound, Cpio, Deb, GZip, Iso, Lzh, Lzma, Nsis, Rar, Rpm,
  Split, Tar, Wim, Z, Zip, Rar5

<a id="t-operationresult"></a>
### `OperationResult` - enum

**Values** (4):

- kOK, kUnSupportedMethod, kDataError, kCRCError

<a id="t-outstreamwrapper"></a>
### `OutStreamWrapper` - class : StreamWrapper (implements ISequentialOutStream, IOutStream)

- `public new OutStreamWrapper(Stream baseStream)`
- `public virtual Int32 SetSize(Int64 newSize)`
- `public virtual Int32 Write(Byte[] data, Int32 size, IntPtr processedSize)`

<a id="t-propvariant"></a>
### `PropVariant` - struct : ValueType

- `public VarEnum VarType` (get)
- `public Byte byteValue` (field)
- `public Double doubleValue` (field)
- `public FILETIME filetime` (field)
- `public Single floatValue` (field)
- `public Int32 intValue` (field)
- `public Int64 longValue` (field)
- `public IntPtr pointerValue` (field)
- `public Int16 shortValue` (field)
- `public Int16 vt` (field)
- `public Void Clear()`
- `public Object GetObject()`
- `public Void SetObject(Object value)`

<a id="t-sevenzipfactory"></a>
### `SevenZipFactory` - class : DisposableObject

- `public new SevenZipFactory(String sevenZipLibPath)`
- `public IInArchive CreateInArchive(KnownSevenZipFormat format)`
- `public IOutArchive CreateOutArchive(KnownSevenZipFormat format)`
- `protected virtual Void Dispose(Boolean disposing)`

<a id="t-streamwrapper"></a>
### `StreamWrapper` - class : DisposableObject

- `protected new StreamWrapper(Stream baseStream)`
- `public Stream BaseStream` (get/set)
- `protected virtual Void Dispose(Boolean disposing)`
- `public virtual Void Seek(Int64 offset, Int32 seekOrigin, IntPtr newPosition)`

<a id="t-stubopencallback"></a>
### `StubOpenCallback` - class (implements IArchiveOpenCallback)

- `public new StubOpenCallback()`
- `public virtual Void SetCompleted(IntPtr files, IntPtr bytes)`
- `public virtual Void SetTotal(IntPtr files, IntPtr bytes)`

---

[Back to the menu](../README.md)
