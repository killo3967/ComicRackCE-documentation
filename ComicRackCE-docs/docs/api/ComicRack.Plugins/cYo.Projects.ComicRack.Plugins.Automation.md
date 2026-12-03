[API menu](../README.md) | `ComicRack.Plugins`

# `cYo.Projects.ComicRack.Plugins.Automation`

- Types: 3 of 3 in the namespace

<a id="t-iapplication"></a>
### `IApplication` - interface

- `public String ProductVersion` (get)
- `public abstract ComicBook AddNewBook(Boolean showDialog)`
- `public abstract Int32 AskQuestion(String question, String buttonText, String optionText)`
- `public abstract ComicBook GetBook(String file)`
- `public abstract Bitmap GetComicAgeRatingIcon(ComicBook cb)`
- `public abstract IDictionary<String, String> GetComicFields()`
- `public abstract Bitmap GetComicFormatIcon(ComicBook cb)`
- `public abstract Bitmap GetComicImprintIcon(ComicBook cb)`
- `public abstract Bitmap GetComicPage(ComicBook cb, Int32 page)`
- `public abstract Bitmap GetComicPublisherIcon(ComicBook cb)`
- `public abstract Bitmap GetComicThumbnail(ComicBook cb, Int32 page)`
- `public abstract IEnumerable<ComicBook> GetLibraryBooks()`
- `public abstract IEnumerable<ComicBook> ReadDatabaseBooks(String file)`
- `public abstract String ReadInternet(String url)`
- `public abstract Boolean RemoveBook(ComicBook cb)`
- `public abstract Void Restart()`
- `public abstract Void ScanFolders()`
- `public abstract Boolean SetCustomBookThumbnail(ComicBook cb, Bitmap bitmap)`
- `public abstract Void ShowComicInfo(IEnumerable<ComicBook> books)`
- `public abstract Void SynchronizeDevices()`

<a id="t-ibrowser"></a>
### `IBrowser` - interface

- `public abstract Boolean OpenNextComic()`
- `public abstract Boolean OpenPrevComic()`
- `public abstract Boolean OpenRandomComic()`
- `public abstract Void SelectComics(IEnumerable<ComicBook> books)`

<a id="t-iopenbooksmanager"></a>
### `IOpenBooksManager` - interface

- `public abstract Boolean IsOpen(ComicBook cb)`
- `public abstract Boolean Open(ComicBook cb, Boolean inNewSlot, Int32 page)`
- `public abstract Boolean OpenFile(String file, Boolean inNewSlot, Int32 page)`

---

[Back to the menu](../README.md)
