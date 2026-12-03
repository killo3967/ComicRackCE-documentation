[API menu](../README.md) | `ComicRack.Engine`

# `cYo.Projects.ComicRack.Engine.IO.Provider.XmlInfo`

- Types: 11 of 11 in the namespace

<a id="t-comicbookprovider"></a>
### `ComicBookProvider` - class : XmlInfoProvider<ComicBook, ComicBook>

- `public new ComicBookProvider()`
- `public virtual ComicBook ToXml(ComicBook xmlInfo)`

<a id="t-comicinfoprovider"></a>
### `ComicInfoProvider` - class : XmlInfoProvider<ComicInfo, ComicInfo>

- `public new ComicInfoProvider()`
- `public virtual ComicInfo ToXml(ComicInfo xmlInfo)`

<a id="t-metroninfoprovider"></a>
### `MetronInfoProvider` - class : XmlInfoProvider<MetronInfo, ComicInfo>

- `public new MetronInfoProvider()`
- `public virtual ComicInfo ToXml(MetronInfo metronInfo)`

<a id="t-xmlinfofile"></a>
### `XmlInfoFile` - class

- `public new XmlInfoFile(String FileName, Int32 Order)`
- `protected new XmlInfoFile(XmlInfoFile original)`
- `protected Type EqualityContract` (get)
- `public String FileName` (get/set)
- `public Int32 Order` (get/set)
- `public virtual XmlInfoFile <Clone>$()`
- `public Void Deconstruct(out String& FileName, out Int32& Order)`
- `public virtual Boolean Equals(XmlInfoFile other)`
- `public virtual Boolean Equals(Object obj)`
- `public virtual Int32 GetHashCode()`
- `protected virtual Boolean PrintMembers(StringBuilder builder)`
- `public virtual String ToString()`

<a id="t-xmlinfofileattribute"></a>
### `XmlInfoFileAttribute` - class : Attribute

- `public new XmlInfoFileAttribute(String xmlInfoFile, Int32 order)`
- `public Int32 Order` (get/set)
- `public String XmlInfoFile` (get/set)

<a id="t-xmlinfoprovider"></a>
### `XmlInfoProvider` - abstract class

- `protected new XmlInfoProvider()`

<a id="t-xmlinfoprovider1"></a>
### `XmlInfoProvider<TXmlInfoResult>` - abstract class : XmlInfoProvider

- `protected new XmlInfoProvider<TXmlInfoResult>()`
- `public abstract TXmlInfoResult Deserialize(Func<String, Stream> getDataDelegate, String filename)`

<a id="t-xmlinfoprovider2"></a>
### `XmlInfoProvider<TSourceProvider, TXmlInfoResult>` - abstract class : XmlInfoProvider<TXmlInfoResult>

- `protected new XmlInfoProvider<TSourceProvider, TXmlInfoResult>()`
- `public virtual TXmlInfoResult Deserialize(Func<String, Stream> getDataDelegate, String filename)`
- `public abstract TXmlInfoResult ToXml(TSourceProvider xmlInfo)`

<a id="t-xmlinfoproviderfactory"></a>
### `XmlInfoProviderFactory` - class : ProviderFactoryBase<XmlInfoProvider>

- `public new XmlInfoProviderFactory()`
- `public IEnumerable<XmlInfoProvider> CreateProviders()`
- `public T DeserializeAll(Func<String, Stream> getDataDelegate)`
- `public IEnumerable<XmlInfoProviderInfo> GetProviderInfos()`
- `public IEnumerable<XmlInfoProviderInfo> GetProviderInfos(Type type)`
- `public IEnumerable<XmlInfoFile> GetXmlInfoFiles()`
- `public Void RegisterProvider(Type pt, IEnumerable<XmlInfoFile> xmlInfoFile, optional Boolean withLocking)`
- `public virtual Void RegisterProvider(Type pt, optional Boolean withLocking)`

<a id="t-xmlinfoproviderinfo"></a>
### `XmlInfoProviderInfo` - class (implements IProviderInfo)

- `public new XmlInfoProviderInfo(Type providerType, XmlInfoFile xmlInfofile)`
- `public Type ProviderType` (get)
- `public XmlInfoFile XmlInfoFile` (get)

<a id="t-xmlinfoproviders"></a>
### `XmlInfoProviders` - static class

- `public static XmlInfoProviderFactory Readers` (get)

---

[Back to the menu](../README.md)
