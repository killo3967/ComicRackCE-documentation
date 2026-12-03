[API menu](../README.md) | `ComicRack.Engine`

# `cYo.Projects.ComicRack.Engine.IO.Provider.Readers.Pdf`

- Types: 3 of 3 in the namespace

<a id="t-pdfghostscript"></a>
### `PdfGhostScript` - class (implements IComicAccessor)

- `public new PdfGhostScript()`
- `public virtual IEnumerable<ProviderImageInfo> GetEntryList(String source)`
- `public Boolean IsAvailable()`
- `public virtual Boolean IsFormat(String source)`
- `public virtual Byte[] ReadByteImage(String source, ProviderImageInfo info)`
- `public virtual T ReadInfo(String source)`
- `public virtual Boolean WriteInfo(String source, ComicInfo info)`

<a id="t-pdfiumreaderengine"></a>
### `PdfiumReaderEngine` - class (implements IComicAccessor)

- `public new PdfiumReaderEngine()`
- `public virtual IEnumerable<ProviderImageInfo> GetEntryList(String source)`
- `public virtual Boolean IsFormat(String source)`
- `public virtual Byte[] ReadByteImage(String source, ProviderImageInfo info)`
- `public virtual T ReadInfo(String source)`
- `public virtual Boolean WriteInfo(String source, ComicInfo info)`

<a id="t-pdfnative"></a>
### `PdfNative` - class (implements IComicAccessor)

- `public new PdfNative()`
- `public virtual IEnumerable<ProviderImageInfo> GetEntryList(String source)`
- `public virtual Boolean IsFormat(String source)`
- `public virtual Byte[] ReadByteImage(String source, ProviderImageInfo info)`
- `public virtual T ReadInfo(String source)`
- `public virtual Boolean WriteInfo(String source, ComicInfo info)`

---

[Back to the menu](../README.md)
