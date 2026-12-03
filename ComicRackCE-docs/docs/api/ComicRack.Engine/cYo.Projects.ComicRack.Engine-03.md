[API menu](../README.md) | `ComicRack.Engine`

# `cYo.Projects.ComicRack.Engine (3/4: ComicBookSeriesStatsRunningTimeYearsComparer - ImagePartInfo)`

- Types: 120 of 408 in the namespace
- Previous: [cYo.Projects.ComicRack.Engine-02.md](cYo.Projects.ComicRack.Engine-02.md)
- Next: [cYo.Projects.ComicRack.Engine-04.md](cYo.Projects.ComicRack.Engine-04.md)

<a id="t-comicbookseriesstatsrunningtimeyearscomparer"></a>
### `ComicBookSeriesStatsRunningTimeYearsComparer` - class : Comparer<ComicBookSeriesStatistics>

- `public new ComicBookSeriesStatsRunningTimeYearsComparer()`
- `public virtual Int32 Compare(ComicBookSeriesStatistics x, ComicBookSeriesStatistics y)`

<a id="t-comicbooksizecomparer"></a>
### `ComicBookSizeComparer` - class : Comparer<ComicBook>

- `public new ComicBookSizeComparer()`
- `public virtual Int32 Compare(ComicBook x, ComicBook y)`

<a id="t-comicbookstatsgroupaveragecommunityrating"></a>
### `ComicBookStatsGroupAverageCommunityRating` - class : SingleGrouper<ComicBookSeriesStatistics> (implements IGrouper<ComicBookSeriesStatistics>)

- `public new ComicBookStatsGroupAverageCommunityRating()`
- `public virtual IGroupInfo GetGroup(ComicBookSeriesStatistics item)`

<a id="t-comicbookstatsgroupaveragerating"></a>
### `ComicBookStatsGroupAverageRating` - class : SingleGrouper<ComicBookSeriesStatistics> (implements IGrouper<ComicBookSeriesStatistics>)

- `public new ComicBookStatsGroupAverageRating()`
- `public virtual IGroupInfo GetGroup(ComicBookSeriesStatistics item)`

<a id="t-comicbookstatsgroupcount"></a>
### `ComicBookStatsGroupCount` - class : SingleGrouper<ComicBookSeriesStatistics> (implements IGrouper<ComicBookSeriesStatistics>)

- `public new ComicBookStatsGroupCount()`
- `public virtual IGroupInfo GetGroup(ComicBookSeriesStatistics item)`

<a id="t-comicbookstatsgroupgapcount"></a>
### `ComicBookStatsGroupGapCount` - class : SingleGrouper<ComicBookSeriesStatistics> (implements IGrouper<ComicBookSeriesStatistics>)

- `public new ComicBookStatsGroupGapCount()`
- `public virtual IGroupInfo GetGroup(ComicBookSeriesStatistics item)`

<a id="t-comicbookstatsgrouplastaddedtime"></a>
### `ComicBookStatsGroupLastAddedTime` - class : SingleGrouper<ComicBookSeriesStatistics> (implements IGrouper<ComicBookSeriesStatistics>)

- `public new ComicBookStatsGroupLastAddedTime()`
- `public virtual IGroupInfo GetGroup(ComicBookSeriesStatistics item)`

<a id="t-comicbookstatsgrouplastopenedtime"></a>
### `ComicBookStatsGroupLastOpenedTime` - class : SingleGrouper<ComicBookSeriesStatistics> (implements IGrouper<ComicBookSeriesStatistics>)

- `public new ComicBookStatsGroupLastOpenedTime()`
- `public virtual IGroupInfo GetGroup(ComicBookSeriesStatistics item)`

<a id="t-comicbookstatsgrouplastreleasedtime"></a>
### `ComicBookStatsGroupLastReleasedTime` - class : SingleGrouper<ComicBookSeriesStatistics> (implements IGrouper<ComicBookSeriesStatistics>)

- `public new ComicBookStatsGroupLastReleasedTime()`
- `public virtual IGroupInfo GetGroup(ComicBookSeriesStatistics item)`

<a id="t-comicbookstatsgroupmaxyear"></a>
### `ComicBookStatsGroupMaxYear` - class : SingleGrouper<ComicBookSeriesStatistics> (implements IGrouper<ComicBookSeriesStatistics>)

- `public new ComicBookStatsGroupMaxYear()`
- `public virtual IGroupInfo GetGroup(ComicBookSeriesStatistics item)`

<a id="t-comicbookstatsgroupminyear"></a>
### `ComicBookStatsGroupMinYear` - class : SingleGrouper<ComicBookSeriesStatistics> (implements IGrouper<ComicBookSeriesStatistics>)

- `public new ComicBookStatsGroupMinYear()`
- `public virtual IGroupInfo GetGroup(ComicBookSeriesStatistics item)`

<a id="t-comicbookstatsgrouppagecount"></a>
### `ComicBookStatsGroupPageCount` - class : SingleGrouper<ComicBookSeriesStatistics> (implements IGrouper<ComicBookSeriesStatistics>)

- `public new ComicBookStatsGroupPageCount()`
- `public virtual IGroupInfo GetGroup(ComicBookSeriesStatistics item)`

<a id="t-comicbookstatsgrouppagereadcount"></a>
### `ComicBookStatsGroupPageReadCount` - class : SingleGrouper<ComicBookSeriesStatistics> (implements IGrouper<ComicBookSeriesStatistics>)

- `public new ComicBookStatsGroupPageReadCount()`
- `public virtual IGroupInfo GetGroup(ComicBookSeriesStatistics item)`

<a id="t-comicbookstatsgroupreadpercentage"></a>
### `ComicBookStatsGroupReadPercentage` - class : SingleGrouper<ComicBookSeriesStatistics> (implements IGrouper<ComicBookSeriesStatistics>)

- `public new ComicBookStatsGroupReadPercentage()`
- `public virtual IGroupInfo GetGroup(ComicBookSeriesStatistics item)`

<a id="t-comicbookstatsgrouprunningtimeyears"></a>
### `ComicBookStatsGroupRunningTimeYears` - class : SingleGrouper<ComicBookSeriesStatistics> (implements IGrouper<ComicBookSeriesStatistics>)

- `public new ComicBookStatsGroupRunningTimeYears()`
- `public virtual IGroupInfo GetGroup(ComicBookSeriesStatistics item)`

<a id="t-comicbookstatuscomparer"></a>
### `ComicBookStatusComparer` - class : Comparer<ComicBook>

- `public new ComicBookStatusComparer()`
- `public virtual Int32 Compare(ComicBook x, ComicBook y)`

<a id="t-comicbookstoryarccomparer"></a>
### `ComicBookStoryArcComparer` - class : Comparer<ComicBook>

- `public new ComicBookStoryArcComparer()`
- `public virtual Int32 Compare(ComicBook x, ComicBook y)`

<a id="t-comicbookstoryarcmatcher"></a>
### `ComicBookStoryArcMatcher` - class : ComicBookStringMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookStoryArcMatcher()`
- `protected virtual String GetValue(ComicBook comicBook)`

<a id="t-comicbookstringgrouper1"></a>
### `ComicBookStringGrouper<T>` - abstract class : SingleComicGrouper (implements IGrouper<ComicBook>)

- `protected new ComicBookStringGrouper<T>()`
- `public virtual ComicBookMatcher CreateMatcher(IGroupInfo info)`

<a id="t-comicbookstringmatcher"></a>
### `ComicBookStringMatcher` - abstract class : ComicBookValueMatcher<String> (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `protected new ComicBookStringMatcher()`
- `public Int32 ArgumentCount` (get)
- `public Boolean IgnoreCase` (get/set)
- `public Int32 MatchColumn` (get)
- `public String[] OperatorsList` (get)
- `public String[] OperatorsListNeutral` (get)
- `public static Int32 OperatorContains` (field)
- `public static Int32 OperatorContainsAll` (field)
- `public static Int32 OperatorContainsAny` (field)
- `public static Int32 OperatorEndsWith` (field)
- `public static Int32 OperatorEquals` (field)
- `public static Int32 OperatorListContains` (field)
- `public static Int32 OperatorRegex` (field)
- `public static Int32 OperatorStartsWith` (field)
- `protected virtual String GetMatchValue(ComicBook comicBook)`
- `protected virtual String GetMatchValue2(ComicBook comicBook)`
- `protected virtual Boolean MatchBook(ComicBook comicBook, String value)`
- `protected virtual Void OnMatchValueChanged()`
- `protected virtual Boolean PreCheck(ComicBook comicBook)`

<a id="t-comicbooksummarymatcher"></a>
### `ComicBookSummaryMatcher` - class : ComicBookStringMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookSummaryMatcher()`
- `protected virtual String GetValue(ComicBook comicBook)`

<a id="t-comicbooktagscomparer"></a>
### `ComicBookTagsComparer` - class : Comparer<ComicBook>

- `public new ComicBookTagsComparer()`
- `public virtual Int32 Compare(ComicBook x, ComicBook y)`

<a id="t-comicbooktagsmatcher"></a>
### `ComicBookTagsMatcher` - class : ComicBookStringMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookTagsMatcher()`
- `protected virtual String GetValue(ComicBook comicBook)`

<a id="t-comicbookteamscomparer"></a>
### `ComicBookTeamsComparer` - class : Comparer<ComicBook>

- `public new ComicBookTeamsComparer()`
- `public virtual Int32 Compare(ComicBook x, ComicBook y)`

<a id="t-comicbookteamsmatcher"></a>
### `ComicBookTeamsMatcher` - class : ComicBookStringMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookTeamsMatcher()`
- `protected virtual String GetValue(ComicBook comicBook)`

<a id="t-comicbooktitlecomparer"></a>
### `ComicBookTitleComparer` - class : Comparer<ComicBook>

- `public new ComicBookTitleComparer()`
- `public virtual Int32 Compare(ComicBook x, ComicBook y)`

<a id="t-comicbooktitlematcher"></a>
### `ComicBookTitleMatcher` - class : ComicBookStringMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookTitleMatcher()`
- `protected virtual String GetValue(ComicBook comicBook)`

<a id="t-comicbooktranslatorcomparer"></a>
### `ComicBookTranslatorComparer` - class : Comparer<ComicBook>

- `public new ComicBookTranslatorComparer()`
- `public virtual Int32 Compare(ComicBook x, ComicBook y)`

<a id="t-comicbooktranslatormatcher"></a>
### `ComicBookTranslatorMatcher` - class : ComicBookStringMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookTranslatorMatcher()`
- `protected virtual String GetValue(ComicBook comicBook)`

<a id="t-comicbookvaluematcher"></a>
### `ComicBookValueMatcher` - abstract class : ComicBookMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `protected new ComicBookValueMatcher()`
- `public Int32 ArgumentCount` (get)
- `public String Description` (get)
- `public String DescriptionNeutral` (get)
- `public Int32 MatchOperator` (get/set)
- `public String MatchValue` (get/set)
- `public String MatchValue2` (get/set)
- `public String Name` (get/set)
- `public String[] OperatorsList` (get)
- `public String[] OperatorsListNeutral` (get)
- `public Boolean SwapOperatorArgument` (get)
- `public String UnitDescription` (get)
- `public virtual Object Clone()`
- `public virtual Int32 CompareTo(Object obj)`
- `public static String ConvertParametersToString(ComicBookValueMatcher m)`
- `public static IComicBookValueMatcher Create(String description)`
- `public static ComicBookValueMatcher Create(Type matchType, Int32 matchOperator, String matchValue1, String matchValue2)`
- `public static IEnumerable<IComicBookValueMatcher> GetAvailableMatchers()`
- `public static IEnumerable<Type> GetAvailableMatcherTypes()`
- `protected abstract Boolean IsCompatibleWith(ComicBookValueMatcher matcher)`
- `public virtual Boolean IsSame(ComicBookMatcher cbm)`
- `public virtual Boolean Match(ComicBook item)`
- `public virtual IEnumerable<ComicBook> Match(IEnumerable<ComicBook> items)`
- `protected virtual Void OnInitializeMatch()`
- `protected virtual Void OnMatchOperatorChanged()`
- `protected virtual Void OnMatchValue2Changed()`
- `protected virtual Void OnMatchValueChanged()`
- `public static Void RegisterMatcherType(Type type)`
- `public virtual Boolean Set(ComicBookValueMatcher matcher)`
- `public virtual String ToString()`

<a id="t-comicbookvaluematcher1"></a>
### `ComicBookValueMatcher<T>` - abstract class : ComicBookValueMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `protected new ComicBookValueMatcher<T>()`
- `public Boolean IsOptimizedCacheUpdateDisabled` (get)
- `protected static Regex FieldExpression` readonly (field)
- `protected virtual T ConvertMatchValue(String input)`
- `public virtual IEnumerable<String> GetDependentProperties()`
- `protected virtual T GetInvalidValue()`
- `protected virtual T GetMatchValue(ComicBook comicBook)`
- `protected virtual T GetMatchValue2(ComicBook comicBook)`
- `protected abstract T GetValue(ComicBook comicBook)`
- `protected virtual Boolean IsCompatibleWith(ComicBookValueMatcher matcher)`
- `public virtual Boolean Match(ComicBook item)`
- `protected abstract Boolean MatchBook(ComicBook book, T value)`
- `protected virtual Void OnMatchValue2Changed()`
- `protected virtual Void OnMatchValueChanged()`
- `protected virtual String PreparseMatchValue(String value)`
- `protected virtual T PreparseValue(T value)`
- `public virtual Boolean UsesProperty(String propertyHint)`

<a id="t-comicbookvirtualtag10matcher"></a>
### `ComicBookVirtualTag10Matcher` - class : ComicBookVirtualTagMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookVirtualTag10Matcher()`
- `protected virtual String GetValue(ComicBook comicBook)`

<a id="t-comicbookvirtualtag11matcher"></a>
### `ComicBookVirtualTag11Matcher` - class : ComicBookVirtualTagMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookVirtualTag11Matcher()`
- `protected virtual String GetValue(ComicBook comicBook)`

<a id="t-comicbookvirtualtag12matcher"></a>
### `ComicBookVirtualTag12Matcher` - class : ComicBookVirtualTagMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookVirtualTag12Matcher()`
- `protected virtual String GetValue(ComicBook comicBook)`

<a id="t-comicbookvirtualtag13matcher"></a>
### `ComicBookVirtualTag13Matcher` - class : ComicBookVirtualTagMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookVirtualTag13Matcher()`
- `protected virtual String GetValue(ComicBook comicBook)`

<a id="t-comicbookvirtualtag14matcher"></a>
### `ComicBookVirtualTag14Matcher` - class : ComicBookVirtualTagMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookVirtualTag14Matcher()`
- `protected virtual String GetValue(ComicBook comicBook)`

<a id="t-comicbookvirtualtag15matcher"></a>
### `ComicBookVirtualTag15Matcher` - class : ComicBookVirtualTagMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookVirtualTag15Matcher()`
- `protected virtual String GetValue(ComicBook comicBook)`

<a id="t-comicbookvirtualtag16matcher"></a>
### `ComicBookVirtualTag16Matcher` - class : ComicBookVirtualTagMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookVirtualTag16Matcher()`
- `protected virtual String GetValue(ComicBook comicBook)`

<a id="t-comicbookvirtualtag17matcher"></a>
### `ComicBookVirtualTag17Matcher` - class : ComicBookVirtualTagMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookVirtualTag17Matcher()`
- `protected virtual String GetValue(ComicBook comicBook)`

<a id="t-comicbookvirtualtag18matcher"></a>
### `ComicBookVirtualTag18Matcher` - class : ComicBookVirtualTagMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookVirtualTag18Matcher()`
- `protected virtual String GetValue(ComicBook comicBook)`

<a id="t-comicbookvirtualtag19matcher"></a>
### `ComicBookVirtualTag19Matcher` - class : ComicBookVirtualTagMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookVirtualTag19Matcher()`
- `protected virtual String GetValue(ComicBook comicBook)`

<a id="t-comicbookvirtualtag1matcher"></a>
### `ComicBookVirtualTag1Matcher` - class : ComicBookVirtualTagMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookVirtualTag1Matcher()`
- `protected virtual String GetValue(ComicBook comicBook)`

<a id="t-comicbookvirtualtag20matcher"></a>
### `ComicBookVirtualTag20Matcher` - class : ComicBookVirtualTagMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookVirtualTag20Matcher()`
- `protected virtual String GetValue(ComicBook comicBook)`

<a id="t-comicbookvirtualtag2matcher"></a>
### `ComicBookVirtualTag2Matcher` - class : ComicBookVirtualTagMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookVirtualTag2Matcher()`
- `protected virtual String GetValue(ComicBook comicBook)`

<a id="t-comicbookvirtualtag3matcher"></a>
### `ComicBookVirtualTag3Matcher` - class : ComicBookVirtualTagMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookVirtualTag3Matcher()`
- `protected virtual String GetValue(ComicBook comicBook)`

<a id="t-comicbookvirtualtag4matcher"></a>
### `ComicBookVirtualTag4Matcher` - class : ComicBookVirtualTagMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookVirtualTag4Matcher()`
- `protected virtual String GetValue(ComicBook comicBook)`

<a id="t-comicbookvirtualtag5matcher"></a>
### `ComicBookVirtualTag5Matcher` - class : ComicBookVirtualTagMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookVirtualTag5Matcher()`
- `protected virtual String GetValue(ComicBook comicBook)`

<a id="t-comicbookvirtualtag6matcher"></a>
### `ComicBookVirtualTag6Matcher` - class : ComicBookVirtualTagMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookVirtualTag6Matcher()`
- `protected virtual String GetValue(ComicBook comicBook)`

<a id="t-comicbookvirtualtag7matcher"></a>
### `ComicBookVirtualTag7Matcher` - class : ComicBookVirtualTagMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookVirtualTag7Matcher()`
- `protected virtual String GetValue(ComicBook comicBook)`

<a id="t-comicbookvirtualtag8matcher"></a>
### `ComicBookVirtualTag8Matcher` - class : ComicBookVirtualTagMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookVirtualTag8Matcher()`
- `protected virtual String GetValue(ComicBook comicBook)`

<a id="t-comicbookvirtualtag9matcher"></a>
### `ComicBookVirtualTag9Matcher` - class : ComicBookVirtualTagMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookVirtualTag9Matcher()`
- `protected virtual String GetValue(ComicBook comicBook)`

<a id="t-comicbookvirtualtagmatcher"></a>
### `ComicBookVirtualTagMatcher` - abstract class : ComicBookStringMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `protected new ComicBookVirtualTagMatcher()`
- `public String DescriptionNeutral` (get)
- `public String VirtualDescription` (get)
- `public static ComicBookMatcherHintAttribute GetAttribute(Type type)`
- `public ComicBookMatcherHintAttribute GetAttribute()`
- `public static Type GetMatcher(IVirtualTag tag)`

<a id="t-comicbookvolumecomparer"></a>
### `ComicBookVolumeComparer` - class : Comparer<ComicBook>

- `public new ComicBookVolumeComparer()`
- `public virtual Int32 Compare(ComicBook x, ComicBook y)`

<a id="t-comicbookvolumematcher"></a>
### `ComicBookVolumeMatcher` - class : ComicBookNumericMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookVolumeMatcher()`
- `protected virtual Single GetValue(ComicBook comicBook)`
- `protected virtual String PreparseMatchValue(String value)`

<a id="t-comicbookwebcomparer"></a>
### `ComicBookWebComparer` - class : Comparer<ComicBook>

- `public new ComicBookWebComparer()`
- `public virtual Int32 Compare(ComicBook x, ComicBook y)`

<a id="t-comicbookwebmatcher"></a>
### `ComicBookWebMatcher` - class : ComicBookStringMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookWebMatcher()`
- `protected virtual String GetValue(ComicBook comicBook)`

<a id="t-comicbookweekcomparer"></a>
### `ComicBookWeekComparer` - class : Comparer<ComicBook>

- `public new ComicBookWeekComparer()`
- `public virtual Int32 Compare(ComicBook x, ComicBook y)`

<a id="t-comicbookweekmatcher"></a>
### `ComicBookWeekMatcher` - class : ComicBookNumericMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookWeekMatcher()`
- `protected virtual Single GetValue(ComicBook comicBook)`

<a id="t-comicbookwritercomparer"></a>
### `ComicBookWriterComparer` - class : Comparer<ComicBook>

- `public new ComicBookWriterComparer()`
- `public virtual Int32 Compare(ComicBook x, ComicBook y)`

<a id="t-comicbookwritermatcher"></a>
### `ComicBookWriterMatcher` - class : ComicBookStringMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookWriterMatcher()`
- `protected virtual String GetValue(ComicBook comicBook)`

<a id="t-comicbookyearcomparer"></a>
### `ComicBookYearComparer` - class : ComicBookPublishedComparer

- `public new ComicBookYearComparer()`

<a id="t-comicbookyearmatcher"></a>
### `ComicBookYearMatcher` - class : ComicBookNumericMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookYearMatcher()`
- `protected virtual Single GetValue(ComicBook comicBook)`

<a id="t-comicbookyesnomatcher"></a>
### `ComicBookYesNoMatcher` - abstract class : ComicBookValueMatcher<YesNo> (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `protected new ComicBookYesNoMatcher()`
- `public Int32 ArgumentCount` (get)
- `public String[] OperatorsList` (get)
- `public String[] OperatorsListNeutral` (get)
- `protected virtual Boolean MatchBook(ComicBook comicBook, YesNo yesNo)`

<a id="t-comicdateformat"></a>
### `ComicDateFormat` - enum

**Values** (3):

- Long, Short, Relative

<a id="t-comicinfo"></a>
### `ComicInfo` - class

- `public new ComicInfo()`
- `public new ComicInfo(ComicInfo ci)`
- `public String AgeRating` (get/set)
- `public Int32 AlternateCount` (get/set)
- `public String AlternateNumber` (get/set)
- `public String AlternateSeries` (get/set)
- `public YesNo BlackAndWhite` (get/set)
- `public Int32 BookmarkCount` (get)
- `public IEnumerable<String> Bookmarks` (get)
- `public String Characters` (get/set)
- `public String Colorist` (get/set)
- `public Single CommunityRating` (get/set)
- `public Int32 Count` (get/set)
- `public String CoverArtist` (get/set)
- `public static String CoverKeyFilter` (get/set)
- `public Int32 Day` (get/set)
- `public String Editor` (get/set)
- `public Int32 FirstNonCoverPageIndex` (get)
- `public String Format` (get/set)
- `public Int32 FrontCoverCount` (get)
- `public Int32 FrontCoverPageIndex` (get)
- `public String Genre` (get/set)
- `public String Imprint` (get/set)
- `public String Inker` (get/set)
- `public String LanguageISO` (get/set)
- `public String Letterer` (get/set)
- `public String Locations` (get/set)
- `public String MainCharacterOrTeam` (get/set)
- `public MangaYesNo Manga` (get/set)
- `public Int32 Month` (get/set)
- `public String Notes` (get/set)
- `public static String NoText` (get)
- `public String Number` (get/set)
- `public Int32 PageCount` (get/set)
- `public ComicPageInfoCollection Pages` (get)
- `public String Penciller` (get/set)
- `public Int32 PreferredFrontCover` (get/set)
- `public String Publisher` (get/set)
- `public String Review` (get/set)
- `public String ScanInformation` (get/set)
- `public String Series` (get/set)
- `public String SeriesGroup` (get/set)
- `public String StoryArc` (get/set)
- `public String Summary` (get/set)
- `public String Tags` (get/set)
- `public String Teams` (get/set)
- `public String Title` (get/set)
- `public String Translator` (get/set)
- `public XmlElement[] UnparsedElements` (get/set)
- `public Int32 Volume` (get/set)
- `public String Web` (get/set)
- `public String Writer` (get/set)
- `public Int32 Year` (get/set)
- `public static String YesRightToLeftText` (get)
- `public static String YesText` (get)
- `public Void AppendArtistInfo(ComicInfo ci)`
- `protected static Boolean CheckMultilineEquality(T property, T value)`
- `public Void ClearBookmarks()`
- `public static ComicInfo Deserialize(Stream inStream)`
- `public ComicInfo GetInfo()`
- `public ComicPageInfo GetPage(Int32 page, optional Boolean add)`
- `public ComicPageInfo GetPageByImageIndex(Int32 imageIndex)`
- `public IEnumerable<ComicPageInfo> GetPageList()`
- `public static String GetYesNoAsText(YesNo yn)`
- `public static String GetYesNoAsText(Boolean b)`
- `public static String GetYesNoAsText(MangaYesNo yn)`
- `public virtual Boolean IsSameContent(ComicInfo ci, optional Boolean withPages, optional Boolean onlyComicInfo)`
- `public static Boolean IsValidCoverKey(String fileKey)`
- `public static T LoadFromSidecar(String file, Func<Stream, T> deserializeDelegate)`
- `public Void MovePages(Int32 position, IEnumerable<ComicPageInfo> pages)`
- `protected virtual Void OnBookChanged(BookChangedEventArgs e)`
- `protected virtual ComicPageInfo OnNewComicPageAdded(ComicPageInfo info)`
- `public Void ResetPageSequence()`
- `public virtual Void Serialize(Stream outStream)`
- `public static Boolean SeriesEquals(String a, String b, CompareSeriesOptions options)`
- `public virtual Void SetInfo(ComicInfo ci, optional Boolean onlyUpdateEmpty, optional Boolean updatePages)`
- `public Void SetPages(IEnumerable<ComicPageInfo> comicPages)`
- `public Void SortPages(Comparison<ComicPageInfo> comparison)`
- `public Byte[] ToArray()`
- `public String ToXml()`
- `public Int32 TranslateImageIndexToPage(Int32 imageIndex)`
- `public Int32 TranslatePageToImageIndex(Int32 page)`
- `public Void TrimExcessPageInfo()`
- `public Void UpdateBookmark(Int32 page, String bookmark)`
- `public Void UpdatePageFileSize(Int32 page, Int32 size)`
- `public Void UpdatePagePosition(Int32 page, ComicPagePosition value)`
- `public Void UpdatePageRotation(Int32 page, ImageRotation value)`
- `public Void UpdatePageRotation(ComicPageInfo cpi, ImageRotation value)`
- `public Void UpdatePageSize(Int32 page, Int32 width, Int32 height)`
- `public Void UpdatePageType(ComicPageInfo cpi, ComicPageType value)`
- `public Void UpdatePageType(Int32 page, ComicPageType value)`

<a id="t-comicinfotype"></a>
### `ComicInfoType` - enum

**Values** (3):

- None, ComicInfo, ComicBook

<a id="t-comicnameinfo"></a>
### `ComicNameInfo` - class

- `public new ComicNameInfo(String series, String title, String number, Int32 count, Int32 volume, Int32 year, String format)`
- `public new ComicNameInfo()`
- `public Int32 Count` (get/set)
- `public Int32 CoverCount` (get/set)
- `public String Format` (get/set)
- `public String Number` (get/set)
- `public String Series` (get/set)
- `public String Title` (get/set)
- `public Int32 Volume` (get/set)
- `public Int32 Year` (get/set)
- `public virtual Boolean Equals(Object obj)`
- `public static ComicNameInfo FromFilePath(String path, Boolean legacy)`
- `public static ComicNameInfo FromFilePath(String path)`
- `public virtual Int32 GetHashCode()`

<a id="t-comicpagebookmarkcomparer"></a>
### `ComicPageBookmarkComparer` - class : Comparer<ComicPageInfo>

- `public new ComicPageBookmarkComparer()`
- `public virtual Int32 Compare(ComicPageInfo x, ComicPageInfo y)`

<a id="t-comicpageinfo"></a>
### `ComicPageInfo` - struct : ValueType

- `public new ComicPageInfo(Int32 index)`
- `public String Bookmark` (get/set)
- `public Int32 ImageFileSize` (get/set)
- `public String ImageFileSizeAsText` (get)
- `public Int32 ImageHeight` (get/set)
- `public String ImageHeightAsText` (get)
- `public Int32 ImageIndex` (get/set)
- `public Int32 ImageWidth` (get/set)
- `public String ImageWidthAsText` (get)
- `public Boolean IsBookmark` (get)
- `public Boolean IsDeleted` (get)
- `public Boolean IsDoublePage` (get)
- `public Boolean IsEmpty` (get)
- `public Boolean IsFrontCover` (get)
- `public Boolean IsSinglePageType` (get)
- `public Boolean IsSingleRightPageType` (get)
- `public String Key` (get/set)
- `public ComicPagePosition PagePosition` (get/set)
- `public String PagePositionAsText` (get)
- `public ComicPageType PageType` (get/set)
- `public String PageTypeAsText` (get)
- `public ImageRotation Rotation` (get/set)
- `public String RotationAsText` (get)
- `public String TypeSerialized` (get/set)
- `public static ComicPageInfo Empty` readonly (field)
- `public virtual Boolean Equals(Object obj)`
- `public virtual Int32 GetHashCode()`
- `public String GetStringValue(String propName)`
- `public Boolean IsDefaultContent(Int32 index)`
- `public Boolean IsTypeOf(ComicPageType type)`
- `public static ComicPageInfo Parse(String text)`
- `public virtual String ToString()`

<a id="t-comicpageinfocollection"></a>
### `ComicPageInfoCollection` - class : List<ComicPageInfo>

- `public new ComicPageInfoCollection()`
- `public Void Consolidate()`
- `public ComicPageInfo FindByImageIndex(Int32 imageIndex)`
- `public ComicPageInfo FindByPage(Int32 page)`
- `public Boolean PagesAreEqual(ComicPageInfoCollection pages)`
- `public Void ResetPageSequence()`
- `public Int32 SeekBookmark(Int32 page, Int32 direction)`

<a id="t-comicpageinfoconverter"></a>
### `ComicPageInfoConverter` - class : TypeConverter

- `public new ComicPageInfoConverter()`
- `public virtual Boolean CanConvertFrom(ITypeDescriptorContext context, Type sourceType)`
- `public virtual Boolean CanConvertTo(ITypeDescriptorContext context, Type destinationType)`
- `public virtual Object ConvertFrom(ITypeDescriptorContext context, CultureInfo culture, Object value)`
- `public virtual Object ConvertTo(ITypeDescriptorContext context, CultureInfo culture, Object value, Type destinationType)`

<a id="t-comicpageinfogroupimagesize"></a>
### `ComicPageInfoGroupImageSize` - class (implements IGrouper<ComicPageInfo>)

- `public new ComicPageInfoGroupImageSize()`
- `public Boolean IsMultiGroup` (get)
- `public virtual IGroupInfo GetGroup(ComicPageInfo item)`
- `public virtual IEnumerable<IGroupInfo> GetGroups(ComicPageInfo item)`

<a id="t-comicpageinfoimageheightcomparer"></a>
### `ComicPageInfoImageHeightComparer` - class : Comparer<ComicPageInfo>

- `public new ComicPageInfoImageHeightComparer()`
- `public virtual Int32 Compare(ComicPageInfo x, ComicPageInfo y)`

<a id="t-comicpageinfoimagesizecomparer"></a>
### `ComicPageInfoImageSizeComparer` - class : Comparer<ComicPageInfo>

- `public new ComicPageInfoImageSizeComparer()`
- `public virtual Int32 Compare(ComicPageInfo x, ComicPageInfo y)`

<a id="t-comicpageinfoimagewidthcomparer"></a>
### `ComicPageInfoImageWidthComparer` - class : Comparer<ComicPageInfo>

- `public new ComicPageInfoImageWidthComparer()`
- `public virtual Int32 Compare(ComicPageInfo x, ComicPageInfo y)`

<a id="t-comicpageinfotypecomparer"></a>
### `ComicPageInfoTypeComparer` - class : Comparer<ComicPageInfo>

- `public new ComicPageInfoTypeComparer()`
- `public virtual Int32 Compare(ComicPageInfo x, ComicPageInfo y)`

<a id="t-comicpageposition"></a>
### `ComicPagePosition` - enum

**Values** (3):

- Default, Near, Far

<a id="t-comicpagepositioncomparer"></a>
### `ComicPagePositionComparer` - class : Comparer<ComicPageInfo>

- `public new ComicPagePositionComparer()`
- `public virtual Int32 Compare(ComicPageInfo x, ComicPageInfo y)`

<a id="t-comicpagerotationcomparer"></a>
### `ComicPageRotationComparer` - class : Comparer<ComicPageInfo>

- `public new ComicPageRotationComparer()`
- `public virtual Int32 Compare(ComicPageInfo x, ComicPageInfo y)`

<a id="t-comicpagetype"></a>
### `ComicPageType` - enum

**Values** (13):

- FrontCover, InnerCover, Roundup, Story, Advertisement, Editorial, Letters, Preview,
  BackCover, Other, All, Deleted, AllWithDeleted

<a id="t-comicscanner"></a>
### `ComicScanner` - class : DisposableObject

- `public new ComicScanner(ComicBookFactory factory)`
- `public String CurrentLocation` (get)
- `public Boolean IsScanning` (get)
- `public ComicScanOptions ScanOptions` (get/set)
- `public SmartList<ScanItem> ScanQueue` (get)
- `protected virtual Void Dispose(Boolean disposing)`
- `protected virtual Void OnProcessScannedFile(String file, ComicScanOptions scanOptions, optional Boolean forceRefreshInfo)`
- `protected virtual Void OnScanNotify(ComicScanNotifyEventArgs e)`
- `public Void Scan()`
- `public Void ScanFileOrFolder(String fileOrFolder, Boolean all, Boolean removeMissing, optional Boolean forceRefreshInfo)`
- `public Void ScanFilesOrFolders(IEnumerable<String> filesOrFolders, Boolean all, Boolean removeMissing, optional Boolean forceRefreshInfo)`
- `public Void Stop(Boolean clearQueue)`

<a id="t-comicscannotifyeventargs"></a>
### `ComicScanNotifyEventArgs` - class : CancelEventArgs

- `public new ComicScanNotifyEventArgs(String file)`
- `public Boolean ClearQueue` (get/set)
- `public String File` (get)
- `public Boolean IgnoreFile` (get/set)

<a id="t-comicscanoptions"></a>
### `ComicScanOptions` - enum

**Values** (2):

- None, Default

<a id="t-comicseditmodeextension"></a>
### `ComicsEditModeExtension` - static class

- `public static Boolean CanDeleteComics(ComicsEditModes em)`
- `public static Boolean CanEditList(ComicsEditModes em)`
- `public static Boolean CanEditPages(ComicsEditModes em)`
- `public static Boolean CanEditProperties(ComicsEditModes em)`
- `public static Boolean CanExport(ComicsEditModes em)`
- `public static Boolean CanScan(ComicsEditModes em)`
- `public static Boolean CanShowComics(ComicsEditModes em)`
- `public static Boolean IsLocalComic(ComicsEditModes em)`

<a id="t-comicseditmodes"></a>
### `ComicsEditModes` - enum

**Values** (11):

- Remote, None, Local, EditProperties, RemoteEditable, EditPages, DeleteComics, ExportComic,
  Rescan, EditComicList, Default

<a id="t-comicvaluetype"></a>
### `ComicValueType` - enum

**Values** (3):

- Standard, Proposed, Shadow

<a id="t-compareseriesoptions"></a>
### `CompareSeriesOptions` - enum

**Values** (3):

- None, IgnoreVolumeInName, StripDown

<a id="t-containerbookchangedeventargs"></a>
### `ContainerBookChangedEventArgs` - class : BookChangedEventArgs

- `public new ContainerBookChangedEventArgs(ComicBook book, BookChangedEventArgs e)`
- `public ComicBook Book` (get/set)

<a id="t-createbookoption"></a>
### `CreateBookOption` - enum

**Values** (3):

- DoNotAdd, AddToStorage, AddToTemporary

<a id="t-createcomicprovidereventargs"></a>
### `CreateComicProviderEventArgs` - class : EventArgs

- `public new CreateComicProviderEventArgs()`
- `public ImageProvider Provider` (get/set)

<a id="t-creditstype"></a>
### `CreditsType` - class

- `public new CreditsType()`
- `public Collection<CreditType> Credit` (get)
- `public Boolean CreditSpecified` (get)

<a id="t-credittype"></a>
### `CreditType` - class

- `public new CreditType()`
- `public ResourceType Creator` (get/set)
- `public Collection<RoleType> Roles` (get)
- `public Boolean RolesSpecified` (get)

<a id="t-databasemanager"></a>
### `DatabaseManager` - class : DisposableObject

- `public new DatabaseManager()`
- `public new DatabaseManager(String file, optional String connection)`
- `public Int32 BackgroundSaveInterval` (get/set)
- `public ComicBookFactory BookFactory` (get)
- `public ComicDatabase Database` (get)
- `public String DatabaseFile` (get)
- `public Boolean InitialConnectionError` (get/set)
- `public String OpenMessage` (get)
- `public Void BackupTo(String file, String customThumbnailPath)`
- `protected virtual Void Dispose(Boolean disposing)`
- `public Boolean Open(String file, String connection, Boolean dontLoadQueryCaches, Action<Int32> progress)`
- `public Void RestoreFrom(String file, String customThumbnailPath)`
- `public Void Save(optional String path, optional Boolean withBooks)`
- `public Void SaveInBackground()`

<a id="t-engineconfiguration"></a>
### `EngineConfiguration` - class

- `public new EngineConfiguration()`
- `public Boolean AeroFullScreenWorkaround` (get/set)
- `public Int32 AnimationDuration` (get/set)
- `public Color BlankPageColor` (get/set)
- `public Int32 BlendDuration` (get/set)
- `public Color[] BookmarkColors` (get/set)
- `public Boolean CacheThumbnailPages` (get/set)
- `public EngineConfiguration.CbEngines Cb7Uses` (get/set)
- `public EngineConfiguration.CbEngines CbrUses` (get/set)
- `public EngineConfiguration.CbEngines CbtUses` (get/set)
- `public EngineConfiguration.CbEngines CbzUses` (get/set)
- `public String ComicCaptionFormat` (get/set)
- `public String ComicExportFileNameFormat` (get/set)
- `public static EngineConfiguration Default` (get)
- `public Boolean DisableNTFS` (get/set)
- `public String DjVuLibreInstall` (get/set)
- `public Size DjVuSizeLimit` (get/set)
- `public Boolean EnableHtmlScriptErrors` (get/set)
- `public Boolean EnableParallelQueries` (get/set)
- `public BitmapResampling ExportResampling` (get/set)
- `public String ExtraWifiDeviceAddresses` (get/set)
- `public Boolean ForceJpegReconstruction` (get/set)
- `public Int32 FreeDeviceMemoryMB` (get/set)
- `public Int32 GestureAreaSize` (get/set)
- `public String GhostscriptExecutable` (get/set)
- `public Boolean HideVisiblePartOverlayClose` (get/set)
- `public Boolean HtmlInfoContextMenu` (get/set)
- `public String IgnoredArticles` (get/set)
- `public Boolean IgnoreEmbeddedComicBookXml` (get/set)
- `public Boolean IsEnableParallelQueriesDefault` (get)
- `public Int32 IsNotReadCompletionPercentage` (get/set)
- `public Int32 IsReadCompletionPercentage` (get/set)
- `public Int32 IsRecentInDays` (get/set)
- `public Int32 JpegXLEncoderEffort` (get/set)
- `public Boolean LegacyFilenameParser` (get/set)
- `public Single ListCoverAlpha` (get/set)
- `public Size ListCoverSize` (get/set)
- `public Int32 MaximumQueueThreads` (get/set)
- `public Int32 MaximumUpdateThreads` (get/set)
- `public Boolean MirroredPageTurnAnimation` (get/set)
- `public Single NavigationPanelWidth` (get/set)
- `public String OfValues` (get/set)
- `public Int32 OperationTimeout` (get/set)
- `public Boolean PageBowBorder` (get/set)
- `public Boolean PageBowCenter` (get/set)
- `public Color PageBowColor` (get/set)
- `public Int32 PageBowFromAlpha` (get/set)
- `public Int32 PageBowToAlpha` (get/set)
- `public Single PageBowWidth` (get/set)
- `public Int32 PageCachingDelay` (get/set)
- `public Int32 PageScrollingDuration` (get/set)
- `public Single PageShadowOpacity` (get/set)
- `public Single PageShadowWidthPercentage` (get/set)
- `public Int32 ParallelConversions` (get/set)
- `public EngineConfiguration.PdfEngine PdfEngineToUse` (get/set)
- `public Size PdfiumImageSize` (get/set)
- `public Boolean RatingStarsBelowThumbnails` (get/set)
- `public Boolean SearchBrowserCaseSensitive` (get/set)
- `public Int32 ServerProviderCacheSize` (get/set)
- `public Boolean ShowGestureHint` (get/set)
- `public BitmapResampling SoftwareFilter` (get/set)
- `public Int32 SoftwareFilterDelay` (get/set)
- `public Single SoftwareFilterMinScale` (get/set)
- `public Boolean SyncCreateThumbnails` (get/set)
- `public Int32 SyncKeepReadComics` (get/set)
- `public Int32 SyncOptimizeMaxHeight` (get/set)
- `public Int32 SyncOptimizeQuality` (get/set)
- `public Boolean SyncOptimizeSharpen` (get/set)
- `public Boolean SyncOptimizeWebP` (get/set)
- `public Int32 SyncQueueLength` (get/set)
- `public BitmapResampling SyncResamping` (get/set)
- `public Boolean SyncWebP` (get/set)
- `public String TempPath` (get/set)
- `public Boolean ThumbnailPageBow` (get/set)
- `public Color ThumbnailPageCurlColor` (get/set)
- `public Int32 ThumbnailQuality` (get/set)
- `public BitmapResampling ThumbnailResampling` (get/set)
- `public Boolean UseLegacyZipConfiguration` (get/set)
- `public Int32 WifiSyncConnectionRetries` (get/set)
- `public Int32 WifiSyncConnectionTimeout` (get/set)
- `public Int32 WifiSyncReceiveTimeout` (get/set)
- `public Int32 WifiSyncSendTimeout` (get/set)
- `public String GetTempFileName()`

<a id="t-cbengines"></a>
### `EngineConfiguration.CbEngines` - enum

**Values** (4):

- SevenZip, SevenZipExe, SharpCompress, SharpZip

<a id="t-pdfengine"></a>
### `EngineConfiguration.PdfEngine` - enum

**Values** (3):

- Ghostscript, Pdfium, Native

<a id="t-formattype"></a>
### `FormatType` - enum

**Values** (9):

- Annual, DigitalChapter, GraphicNovel, Hardcover, LimitedSeries, Omnibus, OneShot,
  SingleIssue, TradePaperback

<a id="t-genrestype"></a>
### `GenresType` - class

- `public new GenresType()`
- `public Collection<GenreType> Genre` (get)
- `public Boolean GenreSpecified` (get)

<a id="t-genretype"></a>
### `GenreType` - class

- `public new GenreType()`
- `public String Id` (get/set)
- `public String Value` (get/set)

<a id="t-gtintype"></a>
### `GtinType` - class

- `public new GtinType()`
- `public Object Isbn` (get/set)
- `public Object Upc` (get/set)

<a id="t-ibookgrouper"></a>
### `IBookGrouper` - interface

- `public IGrouper<ComicBook> BookGrouper` (get)

<a id="t-icachesettings"></a>
### `ICacheSettings` - interface

- `public Boolean InternetCacheEnabled` (get/set)
- `public Int32 InternetCacheSizeMB` (get/set)
- `public Int32 MemoryPageCacheCount` (get/set)
- `public Boolean MemoryPageCacheOptimized` (get/set)
- `public Boolean MemoryThumbCacheOptimized` (get/set)
- `public Int32 MemoryThumbCacheSizeMB` (get/set)
- `public Boolean PageCacheEnabled` (get/set)
- `public Int32 PageCacheSizeMB` (get/set)
- `public Boolean ThumbCacheEnabled` (get/set)
- `public Int32 ThumbCacheSizeMB` (get/set)

<a id="t-icomicbookcomparer"></a>
### `IComicBookComparer` - interface

- `public IComparer<ComicBook> Comparer` (get)

<a id="t-icomicbookgroupmatcher"></a>
### `IComicBookGroupMatcher` - interface

- `public MatcherMode MatcherMode` (get/set)
- `public ComicBookMatcherCollection Matchers` (get)

<a id="t-icomicbooklist"></a>
### `IComicBookList` - interface

- `public String Name` (get)
- `public abstract IEnumerable<ComicBook> GetBooks()`

<a id="t-icomicbooklistprovider"></a>
### `IComicBookListProvider` - interface (implements ILiteComponent, IIdentity, IComicBookList)

- `public Int32 BookCount` (get/set)
- `public abstract Void Refresh()`

<a id="t-icomicbookmatcher"></a>
### `IComicBookMatcher` - interface (implements IMatcher<ComicBook>)

- `public Boolean Not` (get/set)

<a id="t-icomicbookstatsprovider"></a>
### `IComicBookStatsProvider` - interface

- `public abstract ComicBookSeriesStatistics GetSeriesStats(ComicBook book)`

<a id="t-icomicbookvaluematcher"></a>
### `IComicBookValueMatcher` - interface (implements IComicBookMatcher, IMatcher<ComicBook>)

- `public Int32 ArgumentCount` (get)
- `public String Description` (get)
- `public String DescriptionNeutral` (get)
- `public Int32 MatchOperator` (get/set)
- `public String MatchValue` (get/set)
- `public String MatchValue2` (get/set)
- `public String[] OperatorsList` (get)
- `public String[] OperatorsListNeutral` (get)
- `public Boolean SwapOperatorArgument` (get)
- `public String UnitDescription` (get)

<a id="t-icomiclibraryitem"></a>
### `IComicLibraryItem` - interface

- `public ComicLibrary Library` (get)

<a id="t-icomicupdatesettings"></a>
### `IComicUpdateSettings` - interface

- `public Boolean AutoUpdateComicsFiles` (get/set)
- `public Boolean UpdateComicBookFiles` (get/set)
- `public Boolean UpdateComicFiles` (get/set)

<a id="t-idstype"></a>
### `IdsType` - class

- `public new IdsType()`
- `public Collection<IdType> Id` (get)
- `public Boolean IdSpecified` (get)

<a id="t-idtype"></a>
### `IdType` - class

- `public new IdType()`
- `public Boolean Primary` (get/set)
- `public Boolean PrimarySpecified` (get/set)
- `public InformationSource Source` (get/set)
- `public String Value` (get/set)

<a id="t-ieditablecomicbooklistprovider"></a>
### `IEditableComicBookListProvider` - interface (implements IComicBookListProvider, ILiteComponent, IIdentity, IComicBookList)

- `public Boolean IsLibrary` (get)
- `public abstract Int32 Add(ComicBook comicBook)`
- `public abstract Int32 Insert(Int32 index, ComicBook comicBook)`
- `public abstract Boolean Remove(ComicBook comicBook)`

<a id="t-ieditbookmark"></a>
### `IEditBookmark` - interface

- `public String Bookmark` (get/set)
- `public String BookmarkProposal` (get)
- `public Boolean CanBookmark` (get)

<a id="t-ieditpage"></a>
### `IEditPage` - interface

- `public Boolean IsValid` (get)
- `public ComicPageType PageType` (get/set)
- `public ImageRotation Rotation` (get/set)

<a id="t-ieditrating"></a>
### `IEditRating` - interface

- `public abstract Single GetRating()`
- `public abstract Boolean IsValid()`
- `public abstract Boolean QuickRatingAndReview()`
- `public abstract Void SetRating(Single rating)`

<a id="t-ifilteredcomicbooklist"></a>
### `IFilteredComicBookList` - interface

- `public Boolean ShowFiltered` (get/set)
- `public abstract Void ClearFiltered()`
- `public abstract Boolean IsFiltered(ComicBook ci)`
- `public abstract Void SetFiltered(ComicBook ci, Boolean filtered)`

<a id="t-igetbooklist"></a>
### `IGetBookList` - interface

- `public abstract IEnumerable<ComicBook> GetBookList(ComicBookFilterType bookListType)`

<a id="t-imagepartinfo"></a>
### `ImagePartInfo` - struct : ValueType

- `public new ImagePartInfo(Int32 part, Int32 x, Int32 y)`
- `public new ImagePartInfo(Int32 part, Point offset)`
- `public new ImagePartInfo(Int32 part)`
- `public Point Offset` (get)
- `public Int32 Part` (get)
- `public static ImagePartInfo Empty` readonly (field)
- `public virtual Boolean Equals(Object obj)`
- `public virtual Int32 GetHashCode()`
- `public virtual String ToString()`

---

[Back to the menu](../README.md)
