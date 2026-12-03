[API menu](../README.md) | `ComicRack.Engine`

# `cYo.Projects.ComicRack.Engine.Metadata.VirtualTags`

- Types: 2 of 2 in the namespace

<a id="t-comicbookvirtualtagcomparer"></a>
### `ComicBookVirtualTagComparer` - class : Comparer<ComicBook>

- `public new ComicBookVirtualTagComparer(String property)`
- `public virtual Int32 Compare(ComicBook x, ComicBook y)`

<a id="t-comicbookvirtualtaggrouper"></a>
### `ComicBookVirtualTagGrouper` - class : SingleComicGrouper (implements IGrouper<ComicBook>)

- `public new ComicBookVirtualTagGrouper(IVirtualTag vtag)`
- `public virtual ComicBookMatcher CreateMatcher(IGroupInfo info)`
- `public virtual IGroupInfo GetGroup(ComicBook item)`

---

[Back to the menu](../README.md)
