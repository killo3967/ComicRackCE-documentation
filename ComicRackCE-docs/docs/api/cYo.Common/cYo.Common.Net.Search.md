[API menu](../README.md) | `cYo.Common`

# `cYo.Common.Net.Search`

- Types: 5 of 5 in the namespace

<a id="t-cachedsearch"></a>
### `CachedSearch` - abstract class (implements INetSearch)

- `protected new CachedSearch()`
- `public Image Image` (get)
- `public String Name` (get)
- `public virtual String GenericSearchLink(String hint, String text)`
- `protected abstract String OnGenericSearchLink(String hint, String text)`
- `protected abstract IEnumerable<SearchResult> OnSearch(String hint, String text, Int32 limit)`
- `public virtual IEnumerable<SearchResult> Search(String hint, String text, Int32 limit)`

<a id="t-cachekey"></a>
### `CachedSearch.CacheKey` - struct : ValueType

- `public String Hint` (field)
- `public Int32 Limit` (field)
- `public String Text` (field)
- `public virtual Boolean Equals(Object obj)`
- `public virtual Int32 GetHashCode()`

<a id="t-inetsearch"></a>
### `INetSearch` - interface

- `public Image Image` (get)
- `public String Name` (get)
- `public abstract String GenericSearchLink(String hint, String text)`
- `public abstract IEnumerable<SearchResult> Search(String hint, String text, Int32 limit)`

<a id="t-searchresult"></a>
### `SearchResult` - class

- `public new SearchResult()`
- `public String Name` (get/set)
- `public String Result` (get/set)

<a id="t-wikisearch"></a>
### `WikiSearch` - class : CachedSearch (implements INetSearch)

- `public new WikiSearch()`
- `public Image Image` (get)
- `public String Name` (get)
- `protected virtual String OnGenericSearchLink(String hint, String text)`
- `protected virtual IEnumerable<SearchResult> OnSearch(String hint, String text, Int32 limit)`

---

[Back to the menu](../README.md)
