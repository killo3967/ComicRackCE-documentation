[API menu](../README.md) | `ComicRack.Engine`

# `cYo.Projects.ComicRack.Engine (2/4: ComicBookGroupInker - ComicBookSeriesStatsReadPercentageComparer)`

- Types: 120 of 408 in the namespace
- Previous: [cYo.Projects.ComicRack.Engine-01.md](cYo.Projects.ComicRack.Engine-01.md)
- Next: [cYo.Projects.ComicRack.Engine-03.md](cYo.Projects.ComicRack.Engine-03.md)

<a id="t-comicbookgroupinker"></a>
### `ComicBookGroupInker` - class : ComicBookStringGrouper<ComicBookInkerMatcher> (implements IGrouper<ComicBook>)

- `public new ComicBookGroupInker()`
- `public virtual IGroupInfo GetGroup(ComicBook item)`

<a id="t-comicbookgrouplanguage"></a>
### `ComicBookGroupLanguage` - class : SingleComicGrouper (implements IGrouper<ComicBook>)

- `public new ComicBookGroupLanguage()`
- `public virtual IGroupInfo GetGroup(ComicBook item)`

<a id="t-comicbookgroupletterer"></a>
### `ComicBookGroupLetterer` - class : ComicBookStringGrouper<ComicBookLettererMatcher> (implements IGrouper<ComicBook>)

- `public new ComicBookGroupLetterer()`
- `public virtual IGroupInfo GetGroup(ComicBook item)`

<a id="t-comicbookgrouplinked"></a>
### `ComicBookGroupLinked` - class : SingleComicGrouper (implements IGrouper<ComicBook>)

- `public new ComicBookGroupLinked()`
- `public virtual IGroupInfo GetGroup(ComicBook item)`

<a id="t-comicbookgrouplocations"></a>
### `ComicBookGroupLocations` - class : ComicBookStringGrouper<ComicBookLocationsMatcher> (implements IGrouper<ComicBook>)

- `public new ComicBookGroupLocations()`
- `public virtual IGroupInfo GetGroup(ComicBook item)`

<a id="t-comicbookgroupmaincharacterorteam"></a>
### `ComicBookGroupMainCharacterOrTeam` - class : ComicBookStringGrouper<ComicBookMainCharacterOrTeamMatcher> (implements IGrouper<ComicBook>)

- `public new ComicBookGroupMainCharacterOrTeam()`
- `public virtual IGroupInfo GetGroup(ComicBook item)`

<a id="t-comicbookgroupmanga"></a>
### `ComicBookGroupManga` - class : SingleComicGrouper (implements IGrouper<ComicBook>)

- `public new ComicBookGroupManga()`
- `public virtual IGroupInfo GetGroup(ComicBook item)`

<a id="t-comicbookgroupmatcher"></a>
### `ComicBookGroupMatcher` - class : ComicBookMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookGroupMatcher)

- `public new ComicBookGroupMatcher()`
- `public Boolean Collapsed` (get/set)
- `public MatcherMode MatcherMode` (get/set)
- `public ComicBookMatcherCollection Matchers` (get)
- `public Boolean TimeDependant` (get)
- `public virtual Object Clone()`
- `public static String ConvertParametersToQuery(IComicBookGroupMatcher gm, optional Boolean format)`
- `public static Void ConvertQueryToParamerters(IComicBookGroupMatcher gm, Tokenizer tokens)`
- `public static ComicBookMatcher CreateMatcherFromQuery(Tokenizer tokens)`
- `public virtual IEnumerable<String> GetDependentProperties()`
- `public virtual Boolean IsSame(ComicBookMatcher cbm)`
- `public virtual IEnumerable<ComicBook> Match(IEnumerable<ComicBook> items)`
- `public ComicBookMatcher Optimized()`
- `public virtual String ToString()`
- `public virtual Boolean UsesProperty(String propertyHint)`

<a id="t-comicbookgroupmodified"></a>
### `ComicBookGroupModified` - class : SingleComicGrouper (implements IGrouper<ComicBook>)

- `public new ComicBookGroupModified()`
- `public virtual IGroupInfo GetGroup(ComicBook item)`

<a id="t-comicbookgroupmonth"></a>
### `ComicBookGroupMonth` - class : SingleComicGrouper (implements IGrouper<ComicBook>)

- `public new ComicBookGroupMonth()`
- `public virtual IGroupInfo GetGroup(ComicBook item)`

<a id="t-comicbookgroupnumber"></a>
### `ComicBookGroupNumber` - class : SingleComicGrouper (implements IGrouper<ComicBook>)

- `public new ComicBookGroupNumber()`
- `public virtual IGroupInfo GetGroup(ComicBook item)`

<a id="t-comicbookgroupopencount"></a>
### `ComicBookGroupOpenCount` - class : ItemGroupCount (implements IGrouper<ComicBook>)

- `public new ComicBookGroupOpenCount()`
- `protected virtual Int32 GetInt(ComicBook item)`

<a id="t-comicbookgroupopened"></a>
### `ComicBookGroupOpened` - class : SingleComicGrouper (implements IGrouper<ComicBook>)

- `public new ComicBookGroupOpened()`
- `public virtual IGroupInfo GetGroup(ComicBook item)`

<a id="t-comicbookgrouppages"></a>
### `ComicBookGroupPages` - class : ItemGroupCount (implements IGrouper<ComicBook>)

- `public new ComicBookGroupPages()`
- `protected virtual Int32 GetInt(ComicBook item)`

<a id="t-comicbookgrouppenciller"></a>
### `ComicBookGroupPenciller` - class : ComicBookStringGrouper<ComicBookPencillerMatcher> (implements IGrouper<ComicBook>)

- `public new ComicBookGroupPenciller()`
- `public virtual IGroupInfo GetGroup(ComicBook item)`

<a id="t-comicbookgrouppublished"></a>
### `ComicBookGroupPublished` - class : SingleComicGrouper (implements IGrouper<ComicBook>)

- `public new ComicBookGroupPublished()`
- `public virtual IGroupInfo GetGroup(ComicBook item)`

<a id="t-comicbookgrouppublisher"></a>
### `ComicBookGroupPublisher` - class : ComicBookStringGrouper<ComicBookPublisherMatcher> (implements IGrouper<ComicBook>)

- `public new ComicBookGroupPublisher()`
- `public virtual IGroupInfo GetGroup(ComicBook item)`

<a id="t-comicbookgrouprating"></a>
### `ComicBookGroupRating` - class : ComicBookGroupRatingBase (implements IGrouper<ComicBook>)

- `public new ComicBookGroupRating()`
- `protected virtual Int32 GetRating(ComicBook item)`

<a id="t-comicbookgroupratingbase"></a>
### `ComicBookGroupRatingBase` - abstract class : SingleComicGrouper (implements IGrouper<ComicBook>)

- `protected new ComicBookGroupRatingBase()`
- `public virtual IGroupInfo GetGroup(ComicBook item)`
- `protected abstract Int32 GetRating(ComicBook item)`
- `public static IGroupInfo GetRatingGroup(Int32 rating)`

<a id="t-comicbookgroupreadpercentage"></a>
### `ComicBookGroupReadPercentage` - class : SingleComicGrouper (implements IGrouper<ComicBook>)

- `public new ComicBookGroupReadPercentage()`
- `public static IGroupInfo CreatePercentageGroup(Int32 p)`
- `public virtual IGroupInfo GetGroup(ComicBook item)`

<a id="t-comicbookgroupreleased"></a>
### `ComicBookGroupReleased` - class : SingleComicGrouper (implements IGrouper<ComicBook>)

- `public new ComicBookGroupReleased()`
- `public virtual IGroupInfo GetGroup(ComicBook item)`

<a id="t-comicbookgroupscaninformation"></a>
### `ComicBookGroupScanInformation` - class : ComicBookStringGrouper<ComicBookScanInformationMatcher> (implements IGrouper<ComicBook>)

- `public new ComicBookGroupScanInformation()`
- `public virtual IGroupInfo GetGroup(ComicBook item)`

<a id="t-comicbookgroupseries"></a>
### `ComicBookGroupSeries` - class : ComicBookStringGrouper<ComicBookSeriesMatcher> (implements IGrouper<ComicBook>)

- `public new ComicBookGroupSeries()`
- `public virtual IGroupInfo GetGroup(ComicBook item)`

<a id="t-comicbookgroupseriescomplete"></a>
### `ComicBookGroupSeriesComplete` - class : SingleComicGrouper (implements IGrouper<ComicBook>)

- `public new ComicBookGroupSeriesComplete()`
- `public virtual IGroupInfo GetGroup(ComicBook item)`

<a id="t-comicbookgroupseriesgroup"></a>
### `ComicBookGroupSeriesGroup` - class : ComicBookStringGrouper<ComicBookSeriesGroupMatcher> (implements IGrouper<ComicBook>)

- `public new ComicBookGroupSeriesGroup()`
- `public virtual IGroupInfo GetGroup(ComicBook item)`

<a id="t-comicbookgroupsize"></a>
### `ComicBookGroupSize` - class : SingleComicGrouper (implements IGrouper<ComicBook>)

- `public new ComicBookGroupSize()`
- `public virtual IGroupInfo GetGroup(ComicBook item)`

<a id="t-comicbookgroupstoryarc"></a>
### `ComicBookGroupStoryArc` - class : ComicBookStringGrouper<ComicBookStoryArcMatcher> (implements IGrouper<ComicBook>)

- `public new ComicBookGroupStoryArc()`
- `public virtual IGroupInfo GetGroup(ComicBook item)`

<a id="t-comicbookgroupteams"></a>
### `ComicBookGroupTeams` - class : ComicBookStringGrouper<ComicBookTeamsMatcher> (implements IGrouper<ComicBook>)

- `public new ComicBookGroupTeams()`
- `public virtual IGroupInfo GetGroup(ComicBook item)`

<a id="t-comicbookgrouptitle"></a>
### `ComicBookGroupTitle` - class : SingleComicGrouper (implements IGrouper<ComicBook>)

- `public new ComicBookGroupTitle()`
- `public virtual IGroupInfo GetGroup(ComicBook item)`

<a id="t-comicbookgrouptranslator"></a>
### `ComicBookGroupTranslator` - class : ComicBookStringGrouper<ComicBookEditorMatcher> (implements IGrouper<ComicBook>)

- `public new ComicBookGroupTranslator()`
- `public virtual IGroupInfo GetGroup(ComicBook item)`

<a id="t-comicbookgroupvolume"></a>
### `ComicBookGroupVolume` - class : SingleComicGrouper (implements IGrouper<ComicBook>)

- `public new ComicBookGroupVolume()`
- `public virtual ComicBookMatcher CreateMatcher(IGroupInfo info)`
- `public virtual IGroupInfo GetGroup(ComicBook item)`

<a id="t-comicbookgroupweb"></a>
### `ComicBookGroupWeb` - class : SingleComicGrouper (implements IGrouper<ComicBook>)

- `public new ComicBookGroupWeb()`
- `public virtual IGroupInfo GetGroup(ComicBook item)`

<a id="t-comicbookgroupweek"></a>
### `ComicBookGroupWeek` - class : SingleComicGrouper (implements IGrouper<ComicBook>)

- `public new ComicBookGroupWeek()`
- `public virtual IGroupInfo GetGroup(ComicBook item)`

<a id="t-comicbookgroupwriter"></a>
### `ComicBookGroupWriter` - class : ComicBookStringGrouper<ComicBookWriterMatcher> (implements IGrouper<ComicBook>)

- `public new ComicBookGroupWriter()`
- `public virtual IGroupInfo GetGroup(ComicBook item)`

<a id="t-comicbookgroupyear"></a>
### `ComicBookGroupYear` - class : SingleComicGrouper (implements IGrouper<ComicBook>)

- `public new ComicBookGroupYear()`
- `public virtual IGroupInfo GetGroup(ComicBook item)`

<a id="t-comicbookhasbeenreadcomparer"></a>
### `ComicBookHasBeenReadComparer` - class : Comparer<ComicBook>

- `public new ComicBookHasBeenReadComparer()`
- `public virtual Int32 Compare(ComicBook x, ComicBook y)`

<a id="t-comicbookhascustomvaluesmatcher"></a>
### `ComicBookHasCustomValuesMatcher` - class : ComicBookYesNoMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookHasCustomValuesMatcher()`
- `protected virtual YesNo GetValue(ComicBook comicBook)`

<a id="t-comicbookidcomparer"></a>
### `ComicBookIdComparer` - class : Comparer<ComicBook>

- `public new ComicBookIdComparer()`
- `public virtual Int32 Compare(ComicBook x, ComicBook y)`

<a id="t-comicbookimprintcomparer"></a>
### `ComicBookImprintComparer` - class : Comparer<ComicBook>

- `public new ComicBookImprintComparer()`
- `public virtual Int32 Compare(ComicBook x, ComicBook y)`

<a id="t-comicbookimprintmatcher"></a>
### `ComicBookImprintMatcher` - class : ComicBookStringMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookImprintMatcher()`
- `protected virtual String GetValue(ComicBook comicBook)`

<a id="t-comicbookinkercomparer"></a>
### `ComicBookInkerComparer` - class : Comparer<ComicBook>

- `public new ComicBookInkerComparer()`
- `public virtual Int32 Compare(ComicBook x, ComicBook y)`

<a id="t-comicbookinkermatcher"></a>
### `ComicBookInkerMatcher` - class : ComicBookStringMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookInkerMatcher()`
- `protected virtual String GetValue(ComicBook comicBook)`

<a id="t-comicbookisbncomparer"></a>
### `ComicBookISBNComparer` - class : Comparer<ComicBook>

- `public new ComicBookISBNComparer()`
- `public virtual Int32 Compare(ComicBook x, ComicBook y)`

<a id="t-comicbookisbnmatcher"></a>
### `ComicBookISBNMatcher` - class : ComicBookStringMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookISBNMatcher()`
- `protected virtual String GetValue(ComicBook comicBook)`

<a id="t-comicbookislinkedmatcher"></a>
### `ComicBookIsLinkedMatcher` - class : ComicBookYesNoMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookIsLinkedMatcher()`
- `protected virtual YesNo GetValue(ComicBook comicBook)`

<a id="t-comicbookismissingmatcher"></a>
### `ComicBookIsMissingMatcher` - class : ComicBookYesNoMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookIsMissingMatcher()`
- `protected virtual YesNo GetValue(ComicBook comicBook)`

<a id="t-comicbooklanguagecomparer"></a>
### `ComicBookLanguageComparer` - class : Comparer<ComicBook>

- `public new ComicBookLanguageComparer()`
- `public virtual Int32 Compare(ComicBook x, ComicBook y)`

<a id="t-comicbooklanguagematcher"></a>
### `ComicBookLanguageMatcher` - class : ComicBookStringMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookLanguageMatcher()`
- `protected virtual String GetMatchValue(ComicBook cb)`
- `protected virtual String GetValue(ComicBook comicBook)`

<a id="t-comicbookletterercomparer"></a>
### `ComicBookLettererComparer` - class : Comparer<ComicBook>

- `public new ComicBookLettererComparer()`
- `public virtual Int32 Compare(ComicBook x, ComicBook y)`

<a id="t-comicbookletterermatcher"></a>
### `ComicBookLettererMatcher` - class : ComicBookStringMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookLettererMatcher()`
- `protected virtual String GetValue(ComicBook comicBook)`

<a id="t-comicbooklinkedcomparer"></a>
### `ComicBookLinkedComparer` - class : Comparer<ComicBook>

- `public new ComicBookLinkedComparer()`
- `public virtual Int32 Compare(ComicBook x, ComicBook y)`

<a id="t-comicbooklocationscomparer"></a>
### `ComicBookLocationsComparer` - class : Comparer<ComicBook>

- `public new ComicBookLocationsComparer()`
- `public virtual Int32 Compare(ComicBook x, ComicBook y)`

<a id="t-comicbooklocationsmatcher"></a>
### `ComicBookLocationsMatcher` - class : ComicBookStringMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookLocationsMatcher()`
- `protected virtual String GetValue(ComicBook comicBook)`

<a id="t-comicbookmaincharacterorteamcomparer"></a>
### `ComicBookMainCharacterOrTeamComparer` - class : Comparer<ComicBook>

- `public new ComicBookMainCharacterOrTeamComparer()`
- `public virtual Int32 Compare(ComicBook x, ComicBook y)`

<a id="t-comicbookmaincharacterorteammatcher"></a>
### `ComicBookMainCharacterOrTeamMatcher` - class : ComicBookStringMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookMainCharacterOrTeamMatcher()`
- `protected virtual String GetValue(ComicBook comicBook)`

<a id="t-comicbookmangacomparer"></a>
### `ComicBookMangaComparer` - class : Comparer<ComicBook>

- `public new ComicBookMangaComparer()`
- `public virtual Int32 Compare(ComicBook x, ComicBook y)`

<a id="t-comicbookmangamatcher"></a>
### `ComicBookMangaMatcher` - class : ComicBookValueMatcher<MangaYesNo> (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookMangaMatcher()`
- `public Int32 ArgumentCount` (get)
- `public String[] OperatorsList` (get)
- `public String[] OperatorsListNeutral` (get)
- `protected virtual MangaYesNo GetValue(ComicBook comicBook)`
- `protected virtual Boolean MatchBook(ComicBook comicBook, MangaYesNo yesNo)`

<a id="t-comicbookmatcher"></a>
### `ComicBookMatcher` - abstract class (implements IComicBookMatcher, IMatcher<ComicBook>)

- `protected new ComicBookMatcher()`
- `public Boolean IsOptimizedCacheUpdateDisabled` (get)
- `public Boolean Not` (get/set)
- `public IComicBookStatsProvider StatsProvider` (get/set)
- `public Boolean TimeDependant` (get)
- `public static TR TRMatcher` (get)
- `public static String ClipboardFormat` (field)
- `public static String[] ComicProperties` readonly (field)
- `public static String[] SeriesStatsProperties` readonly (field)
- `public static String SeriesStatsPropertyPrefix` (field)
- `public abstract Object Clone()`
- `public static String ConvertToString(IComicBookMatcher matcher)`
- `public virtual IEnumerable<String> GetDependentProperties()`
- `public static Boolean IsComicProperty(String prop)`
- `public virtual Boolean IsSame(ComicBookMatcher cbm)`
- `public static Boolean IsSeriesStatsProperty(String prop)`
- `public abstract IEnumerable<ComicBook> Match(IEnumerable<ComicBook> items)`
- `public static String ParseSeriesProperty(String prop)`
- `public virtual String ToString()`
- `public virtual Boolean UsesProperty(String propertyHint)`

<a id="t-comicbookmatchercollection"></a>
### `ComicBookMatcherCollection` - class : SmartList<ComicBookMatcher> (implements IMoveable)

- `public new ComicBookMatcherCollection()`
- `public Void Add(Type matchType, Int32 matchOperator, String matchValue1, String matchValue2)`

<a id="t-comicbookmatcherhintattribute"></a>
### `ComicBookMatcherHintAttribute` - class : Attribute

- `public new ComicBookMatcherHintAttribute(Boolean disable)`
- `public new ComicBookMatcherHintAttribute(String name)`
- `public new ComicBookMatcherHintAttribute(String name1, String name2)`
- `public new ComicBookMatcherHintAttribute(String name1, String name2, String name3)`
- `public new ComicBookMatcherHintAttribute(String name1, String name2, String name3, String name4)`
- `public new ComicBookMatcherHintAttribute(String name1, String name2, String name3, String name4, String name5)`
- `public new ComicBookMatcherHintAttribute(String name1, String name2, String name3, String name4, String name5, String name6)`
- `public new ComicBookMatcherHintAttribute(String name1, String name2, String name3, String name4, String name5, String name6, String name7)`
- `public Boolean DisableOptimizedUpdate` (get/set)
- `public ISet<String> Properties` (get)

<a id="t-comicbookmetadata"></a>
### `ComicBookMetadata` - class

- `public new ComicBookMetadata(Int32 id, String name, optional IComparer<IViewableItem> comparer, optional IGrouper<IViewableItem> grouper)`
- `public Int32 Id` (get)
- `public String Name` (get)
- `public IComparer<T> GetComparer()`
- `public IGrouper<T> GetGrouper()`

<a id="t-comicbookmetadatacollection"></a>
### `ComicBookMetadataCollection` - class : SmartList<ComicBookMetadata> (implements IMoveable)

- `public new ComicBookMetadataCollection()`
- `public ComicBookMetadata FindByGrouper(IGrouper<ComicBook> comp)`
- `public ComicBookMetadata FindById(Int32 id)`
- `public ComicBookMetadata FindBySorter(IComparer<ComicBook> comp)`

<a id="t-comicbookmetadatamanager"></a>
### `ComicBookMetadataManager` - class

- `public static ComicBookMetadataCollection Collection` (get)
- `public static Void Create(IEnumerable<IColumn> columns)`
- `public static IComparer<ComicBook> GetComparer(String sortKey)`
- `public static IComparer<ComicBook>[] GetComparers(String sortKey)`
- `public static IGrouper<ComicBook> GetGrouper(String sortKey)`
- `public static IGrouper<ComicBook> GetGroupers(String sortKey)`
- `public static IComparer<IViewableItem> GetIViewableItemComparer(String sortKey)`
- `public static IComparer<IViewableItem>[] GetIViewableItemComparers(String sortKey)`
- `public static IGrouper<IViewableItem> GetIViewableItemGrouper(String sortKey)`
- `public static IGrouper<IViewableItem> GetIViewableItemGroupers(String sortKey)`

<a id="t-comicbookmodifiedcomparer"></a>
### `ComicBookModifiedComparer` - class : Comparer<ComicBook>

- `public new ComicBookModifiedComparer()`
- `public virtual Int32 Compare(ComicBook x, ComicBook y)`

<a id="t-comicbookmodifiedinfomatcher"></a>
### `ComicBookModifiedInfoMatcher` - class : ComicBookYesNoMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookModifiedInfoMatcher()`
- `protected virtual YesNo GetValue(ComicBook comicBook)`

<a id="t-comicbookmodifiedlibraryinfomatcher"></a>
### `ComicBookModifiedLibraryInfoMatcher` - class : ComicBookYesNoMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookModifiedLibraryInfoMatcher()`
- `protected virtual YesNo GetValue(ComicBook comicBook)`

<a id="t-comicbookmodifiedmatcher"></a>
### `ComicBookModifiedMatcher` - class : ComicBookDateMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookModifiedMatcher()`
- `protected virtual DateTime GetValue(ComicBook comicBook)`

<a id="t-comicbookmonthcomparer"></a>
### `ComicBookMonthComparer` - class : Comparer<ComicBook>

- `public new ComicBookMonthComparer()`
- `public virtual Int32 Compare(ComicBook x, ComicBook y)`

<a id="t-comicbookmonthmatcher"></a>
### `ComicBookMonthMatcher` - class : ComicBookNumericMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookMonthMatcher()`
- `protected virtual Single GetValue(ComicBook comicBook)`

<a id="t-comicbooknavigator"></a>
### `ComicBookNavigator` - class : DisposableObject (implements IImageProvider, IImageKeyProvider)

- `public new ComicBookNavigator(ComicBook comic)`
- `public BitmapAdjustment BaseColorAdjustment` (get/set)
- `public String Caption` (get)
- `public BitmapAdjustment ColorAdjustment` (get)
- `public ComicBook Comic` (get)
- `public Int32 Count` (get)
- `public Int32 CurrentPage` (get/set)
- `public String CurrentPageAsText` (get)
- `public ComicPageInfo CurrentPageInfo` (get)
- `public String CurrentPageName` (get)
- `public Int32 IndexPagesRetrieved` (get)
- `public Boolean IsIndexRetrievalCompleted` (get)
- `public Boolean IsSlow` (get)
- `public Int32 LastPageRead` (get/set)
- `public Int32 NextPage` (get)
- `public ComicPageType PageFilter` (get/set)
- `public ImagePartInfo PagePart` (get/set)
- `public Int32 ProviderPageCount` (get)
- `public ImageProviderStatus ProviderStatus` (get)
- `public YesNo RightToLeftReading` (get/set)
- `public String Source` (get)
- `public Bitmap Thumbnail` (get/set)
- `public Boolean UpdateCurrentPageEnabled` (get/set)
- `public static Boolean TrackCurrentPage` (field)
- `public Boolean CanNavigate(Int32 offset, PageSeekOrigin pageSeekOrigin)`
- `public Boolean CanNavigate(Int32 offset)`
- `public Boolean CanNavigateBookmark(Int32 count)`
- `protected virtual Void Dispose(Boolean disposing)`
- `public virtual Byte[] GetByteImage(Int32 index)`
- `public virtual ExportImageContainer GetByteImageForExport(Int32 index)`
- `public virtual Bitmap GetImage(Int32 index)`
- `public virtual ProviderImageInfo GetImageInfo(Int32 index)`
- `public virtual ImageKey GetImageKey(Int32 page)`
- `public String GetImageName(Int32 imageIndex)`
- `public String GetImageName(Int32 imageIndex, Boolean noPath)`
- `public ComicPageInfo GetPageInfo(Int32 offset, PageSeekOrigin pageSeekOrigin)`
- `public IEnumerable<ComicPageInfo> GetPageInfos(optional Boolean noFilter)`
- `public PageKey GetPageKey()`
- `public PageKey GetPageKey(Int32 page)`
- `public PageKey GetPageKey(Int32 page, BitmapAdjustment colorAdjustment)`
- `public IEnumerable<Int32> GetPages(optional Boolean noFilter)`
- `public virtual ThumbnailImage GetThumbnail(Int32 index)`
- `public ThumbnailKey GetThumbnailKey(Int32 page)`
- `public Boolean Navigate(Int32 offset, PageSeekOrigin pageSeekOrigin)`
- `public Boolean Navigate(Int32 offset, PageSeekOrigin pageSeekOrigin, Boolean noFilter)`
- `public Boolean Navigate(PageSeekOrigin pageSeekOrigin)`
- `public Boolean Navigate(Int32 offset)`
- `public Boolean NavigateBookmark(Int32 count)`
- `protected virtual Void OnColorAdjustmentChanged()`
- `protected virtual Void OnErrorOpening()`
- `protected virtual Void OnIndexOfPageReady(BookPageEventArgs bpea)`
- `protected virtual Void OnIndexRetrievalCompleted()`
- `protected virtual Void OnIndexRetrievalStarted()`
- `protected virtual Void OnOpened()`
- `protected virtual Void OnPageFilterChanged()`
- `protected virtual Void OnPagesChanged()`
- `protected virtual Void OnRightToLeftReadingChanged()`
- `public Void Open(Boolean async, Int32 initialPage)`
- `public Int32 SeekBookmark(Int32 page, Int32 count)`
- `public Int32 SeekNewPage(Int32 offset, PageSeekOrigin pageSeekOrigin, optional Boolean noFilter)`
- `public Int32 SeekNextPage(Int32 page, Int32 count, Int32 direction, optional Boolean noFilter)`

<a id="t-comicbooknewpagescomparer"></a>
### `ComicBookNewPagesComparer` - class : Comparer<ComicBook>

- `public new ComicBookNewPagesComparer()`
- `public virtual Int32 Compare(ComicBook x, ComicBook y)`

<a id="t-comicbooknewpagesmatcher"></a>
### `ComicBookNewPagesMatcher` - class : ComicBookNumericMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookNewPagesMatcher()`
- `protected virtual Single GetValue(ComicBook comicBook)`

<a id="t-comicbooknotesmatcher"></a>
### `ComicBookNotesMatcher` - class : ComicBookStringMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookNotesMatcher()`
- `protected virtual String GetValue(ComicBook comicBook)`

<a id="t-comicbooknumbercomparer"></a>
### `ComicBookNumberComparer` - class : Comparer<ComicBook>

- `public new ComicBookNumberComparer()`
- `public virtual Int32 Compare(ComicBook x, ComicBook y)`

<a id="t-comicbooknumbermatcher"></a>
### `ComicBookNumberMatcher` - class : ComicBookNumericMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookNumberMatcher()`
- `protected virtual Single GetValue(ComicBook comicBook)`

<a id="t-comicbooknumericmatcher"></a>
### `ComicBookNumericMatcher` - abstract class : ComicBookValueMatcher<Single> (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `protected new ComicBookNumericMatcher()`
- `public Int32 ArgumentCount` (get)
- `public String[] OperatorsList` (get)
- `public String[] OperatorsListNeutral` (get)
- `public static Int32 Equal` (field)
- `public static Int32 Greater` (field)
- `public static Int32 InRange` (field)
- `public static Int32 Lesser` (field)
- `protected virtual Single ConvertMatchValue(String value)`
- `protected virtual Single GetInvalidValue()`
- `protected virtual Boolean MatchBook(ComicBook comicBook, Single n)`

<a id="t-comicbookopencountcomparer"></a>
### `ComicBookOpenCountComparer` - class : Comparer<ComicBook>

- `public new ComicBookOpenCountComparer()`
- `public virtual Int32 Compare(ComicBook x, ComicBook y)`

<a id="t-comicbookopenedcomparer"></a>
### `ComicBookOpenedComparer` - class : Comparer<ComicBook>

- `public new ComicBookOpenedComparer()`
- `public virtual Int32 Compare(ComicBook x, ComicBook y)`

<a id="t-comicbookopenedmatcher"></a>
### `ComicBookOpenedMatcher` - class : ComicBookDateMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookOpenedMatcher()`
- `protected virtual DateTime GetValue(ComicBook comicBook)`

<a id="t-comicbookpagecountcomparer"></a>
### `ComicBookPageCountComparer` - class : Comparer<ComicBook>

- `public new ComicBookPageCountComparer()`
- `public virtual Int32 Compare(ComicBook x, ComicBook y)`

<a id="t-comicbookpagecountmatcher"></a>
### `ComicBookPageCountMatcher` - class : ComicBookNumericMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookPageCountMatcher()`
- `protected virtual Single GetValue(ComicBook comicBook)`

<a id="t-comicbookpencillercomparer"></a>
### `ComicBookPencillerComparer` - class : Comparer<ComicBook>

- `public new ComicBookPencillerComparer()`
- `public virtual Int32 Compare(ComicBook x, ComicBook y)`

<a id="t-comicbookpencillermatcher"></a>
### `ComicBookPencillerMatcher` - class : ComicBookStringMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookPencillerMatcher()`
- `protected virtual String GetValue(ComicBook comicBook)`

<a id="t-comicbookpublishedcomparer"></a>
### `ComicBookPublishedComparer` - class : Comparer<ComicBook>

- `public new ComicBookPublishedComparer()`
- `public virtual Int32 Compare(ComicBook x, ComicBook y)`

<a id="t-comicbookpublishedmatcher"></a>
### `ComicBookPublishedMatcher` - class : ComicBookDateMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookPublishedMatcher()`
- `protected virtual DateTime GetValue(ComicBook comicBook)`

<a id="t-comicbookpublishercomparer"></a>
### `ComicBookPublisherComparer` - class : Comparer<ComicBook>

- `public new ComicBookPublisherComparer()`
- `public virtual Int32 Compare(ComicBook x, ComicBook y)`

<a id="t-comicbookpublishermatcher"></a>
### `ComicBookPublisherMatcher` - class : ComicBookStringMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookPublisherMatcher()`
- `protected virtual String GetValue(ComicBook comicBook)`

<a id="t-comicbookratingcomparer"></a>
### `ComicBookRatingComparer` - class : Comparer<ComicBook>

- `public new ComicBookRatingComparer()`
- `public virtual Int32 Compare(ComicBook x, ComicBook y)`

<a id="t-comicbookratingmatcher"></a>
### `ComicBookRatingMatcher` - class : ComicBookNumericMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookRatingMatcher()`
- `protected virtual Single GetInvalidValue()`
- `protected virtual Single GetValue(ComicBook comicBook)`

<a id="t-comicbookreadpercentagecomparer"></a>
### `ComicBookReadPercentageComparer` - class : Comparer<ComicBook>

- `public new ComicBookReadPercentageComparer()`
- `public virtual Int32 Compare(ComicBook x, ComicBook y)`

<a id="t-comicbookreadpercentagematcher"></a>
### `ComicBookReadPercentageMatcher` - class : ComicBookNumericMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookReadPercentageMatcher()`
- `protected virtual Single GetValue(ComicBook comicBook)`

<a id="t-comicbookreleasedcomparer"></a>
### `ComicBookReleasedComparer` - class : Comparer<ComicBook>

- `public new ComicBookReleasedComparer()`
- `public virtual Int32 Compare(ComicBook x, ComicBook y)`

<a id="t-comicbookreleasedmatcher"></a>
### `ComicBookReleasedMatcher` - class : ComicBookDateMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookReleasedMatcher()`
- `protected virtual DateTime GetValue(ComicBook comicBook)`

<a id="t-comicbookreviewcomparer"></a>
### `ComicBookReviewComparer` - class : Comparer<ComicBook>

- `public new ComicBookReviewComparer()`
- `public virtual Int32 Compare(ComicBook x, ComicBook y)`

<a id="t-comicbookreviewmatcher"></a>
### `ComicBookReviewMatcher` - class : ComicBookStringMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookReviewMatcher()`
- `protected virtual String GetValue(ComicBook comicBook)`

<a id="t-comicbookscaninformationcomparer"></a>
### `ComicBookScanInformationComparer` - class : Comparer<ComicBook>

- `public new ComicBookScanInformationComparer()`
- `public virtual Int32 Compare(ComicBook x, ComicBook y)`

<a id="t-comicbookscaninformationmatcher"></a>
### `ComicBookScanInformationMatcher` - class : ComicBookStringMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookScanInformationMatcher()`
- `protected virtual String GetValue(ComicBook comicBook)`

<a id="t-comicbookseriescomparer"></a>
### `ComicBookSeriesComparer` - class : Comparer<ComicBook>

- `public new ComicBookSeriesComparer()`
- `public virtual Int32 Compare(ComicBook x, ComicBook y)`

<a id="t-comicbookseriescompletecomparer"></a>
### `ComicBookSeriesCompleteComparer` - class : Comparer<ComicBook>

- `public new ComicBookSeriesCompleteComparer()`
- `public virtual Int32 Compare(ComicBook x, ComicBook y)`

<a id="t-comicbookseriescompletematcher"></a>
### `ComicBookSeriesCompleteMatcher` - class : ComicBookYesNoMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookSeriesCompleteMatcher()`
- `protected virtual YesNo GetValue(ComicBook comicBook)`

<a id="t-comicbookseriesenableproposedcomparer"></a>
### `ComicBookSeriesEnableProposedComparer` - class : Comparer<ComicBook>

- `public new ComicBookSeriesEnableProposedComparer()`
- `public virtual Int32 Compare(ComicBook x, ComicBook y)`

<a id="t-comicbookseriesgroupcomparer"></a>
### `ComicBookSeriesGroupComparer` - class : Comparer<ComicBook>

- `public new ComicBookSeriesGroupComparer()`
- `public virtual Int32 Compare(ComicBook x, ComicBook y)`

<a id="t-comicbookseriesgroupmatcher"></a>
### `ComicBookSeriesGroupMatcher` - class : ComicBookStringMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookSeriesGroupMatcher()`
- `protected virtual String GetValue(ComicBook comicBook)`

<a id="t-comicbookseriesmatcher"></a>
### `ComicBookSeriesMatcher` - class : ComicBookStringMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookSeriesMatcher()`
- `protected virtual String GetValue(ComicBook comicBook)`

<a id="t-comicbookseriesstatistics"></a>
### `ComicBookSeriesStatistics` - class

- `public new ComicBookSeriesStatistics(IEnumerable<ComicBook> books)`
- `public YesNo AllComplete` (get)
- `public Single AverageCommunityRating` (get)
- `public Single AverageRating` (get)
- `public IEnumerable<ComicBook> Books` (get)
- `public Int32 CommunityRatingCount` (get)
- `public Int32 Count` (get)
- `public String CountAsText` (get)
- `public Single FirstNumber` (get)
- `public Int32 FirstYear` (get)
- `public Int32 GapCount` (get)
- `public String GapCountAsText` (get)
- `public IEnumerable<RangeF> Gaps` (get)
- `public DateTime LastAddedTime` (get)
- `public Single LastNumber` (get)
- `public DateTime LastOpenedTime` (get)
- `public DateTime LastPublishedTime` (get)
- `public DateTime LastReleasedTime` (get)
- `public Int32 LastYear` (get)
- `public Int32 MaxCount` (get)
- `public Int32 MaxGapSize` (get)
- `public String MaxNumberAsText` (get)
- `public String MaxYearAsText` (get)
- `public Int32 MinCount` (get)
- `public String MinNumberAsText` (get)
- `public String MinYearAsText` (get)
- `public Int32 PageCount` (get)
- `public String PageCountAsText` (get)
- `public Int32 PageReadCount` (get)
- `public String PageReadCountAsText` (get)
- `public Int32 RatingCount` (get)
- `public Int32 ReadCount` (get)
- `public Int32 ReadPercentage` (get)
- `public String ReadPercentageAsText` (get)
- `public Int32 RunningTimeYears` (get)
- `public String RunningTimeYearsAsText` (get)
- `public static ISet<String> StatisticProperties` (get)
- `public static TR TR` (get)
- `public static Dictionary<ComicBookSeriesStatistics.Key, ComicBookSeriesStatistics> Create(IEnumerable<ComicBook> books)`
- `public static IEnumerable<RangeF> GetGaps(IEnumerable<ComicBook> books)`
- `public static IEnumerable<String> GetProperties()`
- `public T GetTypedValue(String propName)`
- `public Boolean IsGapEnd(ComicBook book)`
- `public Boolean IsGapStart(ComicBook book)`

<a id="t-key"></a>
### `ComicBookSeriesStatistics.Key` - class

- `public new ComicBookSeriesStatistics.Key(ComicBook book)`
- `public String Series` (get)
- `public Int32 Volume` (get)
- `public virtual Boolean Equals(ComicBookSeriesStatistics.Key other)`
- `public virtual Boolean Equals(Object obj)`
- `public virtual Int32 GetHashCode()`

<a id="t-comicbookseriesstatsaveragecommunityratingcomparer"></a>
### `ComicBookSeriesStatsAverageCommunityRatingComparer` - class : Comparer<ComicBookSeriesStatistics>

- `public new ComicBookSeriesStatsAverageCommunityRatingComparer()`
- `public virtual Int32 Compare(ComicBookSeriesStatistics x, ComicBookSeriesStatistics y)`

<a id="t-comicbookseriesstatsaverageratingcomparer"></a>
### `ComicBookSeriesStatsAverageRatingComparer` - class : Comparer<ComicBookSeriesStatistics>

- `public new ComicBookSeriesStatsAverageRatingComparer()`
- `public virtual Int32 Compare(ComicBookSeriesStatistics x, ComicBookSeriesStatistics y)`

<a id="t-comicbookseriesstatscountcomparer"></a>
### `ComicBookSeriesStatsCountComparer` - class : Comparer<ComicBookSeriesStatistics>

- `public new ComicBookSeriesStatsCountComparer()`
- `public virtual Int32 Compare(ComicBookSeriesStatistics x, ComicBookSeriesStatistics y)`

<a id="t-comicbookseriesstatsgapcountcomparer"></a>
### `ComicBookSeriesStatsGapCountComparer` - class : Comparer<ComicBookSeriesStatistics>

- `public new ComicBookSeriesStatsGapCountComparer()`
- `public virtual Int32 Compare(ComicBookSeriesStatistics x, ComicBookSeriesStatistics y)`

<a id="t-comicbookseriesstatslastaddedtimecomparer"></a>
### `ComicBookSeriesStatsLastAddedTimeComparer` - class : Comparer<ComicBookSeriesStatistics>

- `public new ComicBookSeriesStatsLastAddedTimeComparer()`
- `public virtual Int32 Compare(ComicBookSeriesStatistics x, ComicBookSeriesStatistics y)`

<a id="t-comicbookseriesstatslastopenedtimecomparer"></a>
### `ComicBookSeriesStatsLastOpenedTimeComparer` - class : Comparer<ComicBookSeriesStatistics>

- `public new ComicBookSeriesStatsLastOpenedTimeComparer()`
- `public virtual Int32 Compare(ComicBookSeriesStatistics x, ComicBookSeriesStatistics y)`

<a id="t-comicbookseriesstatslastreleasedtimecomparer"></a>
### `ComicBookSeriesStatsLastReleasedTimeComparer` - class : Comparer<ComicBookSeriesStatistics>

- `public new ComicBookSeriesStatsLastReleasedTimeComparer()`
- `public virtual Int32 Compare(ComicBookSeriesStatistics x, ComicBookSeriesStatistics y)`

<a id="t-comicbookseriesstatsmaxnumbercomparer"></a>
### `ComicBookSeriesStatsMaxNumberComparer` - class : Comparer<ComicBookSeriesStatistics>

- `public new ComicBookSeriesStatsMaxNumberComparer()`
- `public virtual Int32 Compare(ComicBookSeriesStatistics x, ComicBookSeriesStatistics y)`

<a id="t-comicbookseriesstatsmaxyearcomparer"></a>
### `ComicBookSeriesStatsMaxYearComparer` - class : Comparer<ComicBookSeriesStatistics>

- `public new ComicBookSeriesStatsMaxYearComparer()`
- `public virtual Int32 Compare(ComicBookSeriesStatistics x, ComicBookSeriesStatistics y)`

<a id="t-comicbookseriesstatsminnumbercomparer"></a>
### `ComicBookSeriesStatsMinNumberComparer` - class : Comparer<ComicBookSeriesStatistics>

- `public new ComicBookSeriesStatsMinNumberComparer()`
- `public virtual Int32 Compare(ComicBookSeriesStatistics x, ComicBookSeriesStatistics y)`

<a id="t-comicbookseriesstatsminyearcomparer"></a>
### `ComicBookSeriesStatsMinYearComparer` - class : Comparer<ComicBookSeriesStatistics>

- `public new ComicBookSeriesStatsMinYearComparer()`
- `public virtual Int32 Compare(ComicBookSeriesStatistics x, ComicBookSeriesStatistics y)`

<a id="t-comicbookseriesstatspagecountcomparer"></a>
### `ComicBookSeriesStatsPageCountComparer` - class : Comparer<ComicBookSeriesStatistics>

- `public new ComicBookSeriesStatsPageCountComparer()`
- `public virtual Int32 Compare(ComicBookSeriesStatistics x, ComicBookSeriesStatistics y)`

<a id="t-comicbookseriesstatspagereadcountcomparer"></a>
### `ComicBookSeriesStatsPageReadCountComparer` - class : Comparer<ComicBookSeriesStatistics>

- `public new ComicBookSeriesStatsPageReadCountComparer()`
- `public virtual Int32 Compare(ComicBookSeriesStatistics x, ComicBookSeriesStatistics y)`

<a id="t-comicbookseriesstatsreadpercentagecomparer"></a>
### `ComicBookSeriesStatsReadPercentageComparer` - class : Comparer<ComicBookSeriesStatistics>

- `public new ComicBookSeriesStatsReadPercentageComparer()`
- `public virtual Int32 Compare(ComicBookSeriesStatistics x, ComicBookSeriesStatistics y)`

---

[Back to the menu](../README.md)
