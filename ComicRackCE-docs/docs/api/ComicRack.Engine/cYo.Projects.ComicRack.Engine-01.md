[API menu](../README.md) | `ComicRack.Engine`

# `cYo.Projects.ComicRack.Engine (1/4: AgeRatingType - ComicBookGroupImprint)`

- Types: 120 of 408 in the namespace
- Next: [cYo.Projects.ComicRack.Engine-02.md](cYo.Projects.ComicRack.Engine-02.md)

<a id="t-ageratingtype"></a>
### `AgeRatingType` - enum

**Values** (7):

- Unknown, Everyone, Teen, TeenPlus, Mature, Explicit, Adult

<a id="t-alternativenametype"></a>
### `AlternativeNameType` - class

- `public new AlternativeNameType()`
- `public Collection<NameType> AlternativeName` (get)
- `public Boolean AlternativeNameSpecified` (get)

<a id="t-arcstype"></a>
### `ArcsType` - class

- `public new ArcsType()`
- `public Collection<ArcType> Arc` (get)
- `public Boolean ArcSpecified` (get)

<a id="t-arctype"></a>
### `ArcType` - class

- `public new ArcType()`
- `public String Id` (get/set)
- `public String Name` (get/set)
- `public Int32 Number` (get/set)
- `public Boolean NumberSpecified` (get/set)

<a id="t-bookchangedeventargs"></a>
### `BookChangedEventArgs` - class : PropertyChangedEventArgs

- `public new BookChangedEventArgs(String propertyName, Int32 page, ComicInfoType comicInfoType)`
- `public new BookChangedEventArgs(String propertyName, ComicInfoType comicInfoType)`
- `public new BookChangedEventArgs(String propertyName, ComicInfoType comicInfoType, Object oldValue, Object newValue)`
- `public new BookChangedEventArgs(BookChangedEventArgs e)`
- `public Boolean IsComicBook` (get)
- `public Boolean IsComicInfo` (get)
- `public Object NewValue` (get)
- `public Object OldValue` (get)
- `public Int32 Page` (get)

<a id="t-bookeventargs"></a>
### `BookEventArgs` - class : EventArgs

- `public new BookEventArgs(ComicBook book)`
- `public ComicBook Book` (get)

<a id="t-bookpageeventargs"></a>
### `BookPageEventArgs` - class : BookEventArgs

- `public new BookPageEventArgs(ComicBook book, Int32 oldPage, Int32 page, ComicPageInfo pageInfo, String pageKey)`
- `public Int32 OldPage` (get)
- `public Int32 Page` (get)
- `public ComicPageInfo PageInfo` (get)
- `public String PageKey` (get)

<a id="t-bookpageretrievalcompletedeventargs"></a>
### `BookPageRetrievalCompletedEventArgs` - class : EventArgs

- `public new BookPageRetrievalCompletedEventArgs(Bitmap bitmap, Int32 page, Boolean twoPage)`
- `public Bitmap Bitmap` (get/set)
- `public Int32 Page` (get)
- `public Boolean TwoPage` (get)

<a id="t-cachemanager"></a>
### `CacheManager` - class

- `public new CacheManager(DatabaseManager databaseManager, SystemPaths paths, ICacheSettings settings, optional ResourceManager resourceManager)`
- `public DatabaseManager DatabaseManager` (get)
- `public ImagePool ImagePool` (get)
- `public FileCache InternetCache` (get)
- `public ResourceManager ResourceManager` (get)
- `public static Int32 MemoryThumbnailCacheSize` (field)
- `public Void UpdateCacheSettings(ICacheSettings settings)`

<a id="t-characterstype"></a>
### `CharactersType` - class

- `public new CharactersType()`
- `public Collection<ResourceType> Character` (get)
- `public Boolean CharacterSpecified` (get)

<a id="t-comicbook"></a>
### `ComicBook` - class : ComicInfo (implements IImageKeyProvider)

- `public new ComicBook()`
- `public new ComicBook(ComicBook cb)`
- `public String ActualFileFormat` (get)
- `public DateTime AddedTime` (get/set)
- `public String AddedTimeAsText` (get)
- `public static ImagePackage AgeRatingIcons` (get)
- `public String AlternateCaption` (get)
- `public String AlternateCountAsText` (get)
- `public String AlternateNumberAsText` (get)
- `public String ArtistInfo` (get)
- `public String BlackAndWhiteAsText` (get)
- `public String BookAge` (get/set)
- `public String BookCollectionStatus` (get/set)
- `public String BookCondition` (get/set)
- `public String BookLocation` (get/set)
- `public String BookmarkCountAsText` (get)
- `public String BookNotes` (get/set)
- `public String BookOwner` (get/set)
- `public Single BookPrice` (get/set)
- `public String BookPriceAsText` (get/set)
- `public String BookStore` (get/set)
- `public String Caption` (get)
- `public String CaptionWithoutFormat` (get)
- `public String CaptionWithoutTitle` (get)
- `public Boolean Checked` (get/set)
- `public BitmapAdjustment ColorAdjustment` (get/set)
- `public Boolean ColorAdjustmentSpecified` (get)
- `public Boolean ComicBookIsDirty` (get/set)
- `public Boolean ComicInfoIsDirty` (get/set)
- `public String CommunityRatingAsText` (get)
- `public TextNumberFloat CompareAlternateNumber` (get)
- `public TextNumberFloat CompareNumber` (get)
- `public ComicBookContainer Container` (get)
- `public String CountAsText` (get)
- `public String CoverAsText` (get)
- `public Int32 CurrentPage` (get/set)
- `public ComicPageInfo CurrentPageInfo` (get)
- `public String CustomThumbnailKey` (get/set)
- `public String CustomValuesStore` (get/set)
- `public String DayAsText` (get)
- `public String DisplayFileLocation` (get)
- `public ComicsEditModes EditMode` (get)
- `public Boolean EnableDynamicUpdate` (get/set)
- `public Boolean EnableProposed` (get/set)
- `public String EnableProposedAsText` (get)
- `public ExtraSyncInformation ExtraSyncInformation` (get/set)
- `public DateTime FileCreationTime` (get/set)
- `public String FileCreationTimeAsText` (get)
- `public String FileDirectory` (get)
- `public String FileFormat` (get)
- `public Boolean FileInfoRetrieved` (get/set)
- `public Boolean FileIsMissing` (get/set)
- `public String FileLocation` (get)
- `public DateTime FileModifiedTime` (get/set)
- `public String FileModifiedTimeAsText` (get)
- `public String FileName` (get)
- `public String FileNameWithExtension` (get)
- `public String FilePath` (get/set)
- `public Int64 FileSize` (get/set)
- `public String FileSizeAsText` (get)
- `public static ImagePackage FormatIcons` (get)
- `public static Dictionary<String, ImagePackage> GenericIcons` (get/set)
- `public Boolean HasBeenOpened` (get)
- `public Boolean HasBeenRead` (get/set)
- `public String HasBeenReadAsText` (get)
- `public Guid Id` (get/set)
- `public String InfoText` (get)
- `public String ISBN` (get/set)
- `public Boolean IsDynamicSource` (get/set)
- `public Boolean IsInContainer` (get)
- `public Boolean IsLinked` (get)
- `public String IsLinkedAsText` (get)
- `public Boolean IsValidComicBook` (get)
- `public String LanguageAsText` (get)
- `public Guid LastOpenedFromListId` (get/set)
- `public Boolean LastOpenedFromListIdSpecified` (get)
- `public Int32 LastPageRead` (get/set)
- `public String LastPageReadAsText` (get)
- `public String MangaAsText` (get)
- `public String MonthAsText` (get)
- `public static Boolean NewBooksChecked` (get/set)
- `public Int32 NewPages` (get/set)
- `public String NewPagesAsText` (get)
- `public String NumberAsText` (get)
- `public String NumberOnly` (get)
- `public Int32 OpenedCount` (get/set)
- `public String OpenedCountAsText` (get)
- `public DateTime OpenedTime` (get/set)
- `public String OpenedTimeAsText` (get)
- `public String PagesAsText` (get)
- `public String PagesAsTextSimple` (get/set)
- `public Int32 ProposedCount` (get)
- `public String ProposedCountAsText` (get)
- `public String ProposedFormat` (get)
- `public String ProposedNakedVolumeAsText` (get)
- `public String ProposedNumber` (get)
- `public String ProposedNumberAsText` (get)
- `public String ProposedSeries` (get)
- `public String ProposedTitle` (get)
- `public Int32 ProposedVolume` (get)
- `public String ProposedVolumeAsText` (get)
- `public Int32 ProposedYear` (get)
- `public String ProposedYearAsText` (get)
- `public DateTime Published` (get)
- `public String PublishedAsText` (get)
- `public String PublishedRegional` (get)
- `public static ImagePackage PublisherIcons` (get)
- `public Single Rating` (get/set)
- `public String RatingAsText` (get)
- `public Int32 ReadPercentage` (get)
- `public String ReadPercentageAsText` (get)
- `public DateTime ReleasedTime` (get/set)
- `public String ReleasedTimeAsText` (get)
- `public YesNo SeriesComplete` (get/set)
- `public String SeriesCompleteAsText` (get)
- `public Int32 ShadowCount` (get)
- `public String ShadowCountAsText` (get)
- `public String ShadowFormat` (get)
- `public String ShadowNumber` (get)
- `public String ShadowNumberAsText` (get)
- `public String ShadowSeries` (get)
- `public String ShadowTitle` (get)
- `public Int32 ShadowVolume` (get)
- `public String ShadowVolumeAsText` (get)
- `public Int32 ShadowYear` (get)
- `public String ShadowYearAsText` (get)
- `public static ImagePackage SpecialIcons` (get)
- `public Int32 Status` (get)
- `public String TargetFilename` (get)
- `public static TR TR` (get)
- `public String VirtualTag01` (get)
- `public String VirtualTag02` (get)
- `public String VirtualTag03` (get)
- `public String VirtualTag04` (get)
- `public String VirtualTag05` (get)
- `public String VirtualTag06` (get)
- `public String VirtualTag07` (get)
- `public String VirtualTag08` (get)
- `public String VirtualTag09` (get)
- `public String VirtualTag10` (get)
- `public String VirtualTag11` (get)
- `public String VirtualTag12` (get)
- `public String VirtualTag13` (get)
- `public String VirtualTag14` (get)
- `public String VirtualTag15` (get)
- `public String VirtualTag16` (get)
- `public String VirtualTag17` (get)
- `public String VirtualTag18` (get)
- `public String VirtualTag19` (get)
- `public String VirtualTag20` (get)
- `public String VolumeAsText` (get)
- `public String VolumeOnly` (get)
- `public Int32 Week` (get)
- `public String WeekAsText` (get)
- `public String YearAsText` (get)
- `public static String ClipboardFormat` (field)
- `public static ComicBook Default` readonly (field)
- `public static String DefaultAlternateCaptionFormat` (field)
- `public static String DefaultCaptionFormat` (field)
- `public static String DefaultComicExportFileNameFormat` (field)
- `public static Boolean EnableGroupNameCompression` (field)
- `public static Equality<ComicBook> GuidEquality` readonly (field)
- `public static Int32 ReadPercentageAsRead` (field)
- `public static Void ClearExtraSyncInformation()`
- `public virtual Object Clone()`
- `public Void CopyDataFrom(ComicBook data, IEnumerable<String> properties)`
- `public Void CopyFrom(ComicBook cb)`
- `public Void CopyTo(ComicBook cb)`
- `public static ComicBook Create(String file, RefreshInfoOptions options)`
- `public String CreateFileHash()`
- `public ImageProvider CreateImageProvider()`
- `public ComicBookNavigator CreateNavigator()`
- `public Void DeleteCustomValue(String key)`
- `public static String DeleteCustomValueInStore(String key, String valuesStoreString)`
- `public static ComicBook DeserializeFull(Stream stream)`
- `public static ComicBook DeserializeFull(String file)`
- `public static String FormatDate(DateTime date, optional ComicDateFormat dateFormat, optional Boolean toLocal, optional String missingText)`
- `public static String FormatFileDate(DateTime date, optional ComicDateFormat dateFormat)`
- `public static String FormatNumber(String number, Int32 count)`
- `public static String FormatPages(Int32 pages)`
- `public static String FormatRating(Single rating)`
- `public String FormatString(String format)`
- `public static String FormatTitle(String textFormat, String series, optional String title, optional String volumeText, optional String numberText, optional String yearText, optional String monthText, optional String dayText, optional String format, optional String fileName)`
- `public static String FormatVolume(Int32 volume)`
- `public static String FormatYear(Int32 year)`
- `public String GetCustomValue(String key)`
- `public IEnumerable<StringPair> GetCustomValues()`
- `public PageKey GetFrontCoverKey(BitmapAdjustment bitmapAdjustment)`
- `public ThumbnailKey GetFrontCoverThumbnailKey()`
- `public String GetFullTitle(String textFormat, String[] ignore)`
- `public IEnumerable<Image> GetIcons()`
- `public virtual ImageKey GetImageKey(Int32 image)`
- `public String GetImprintIconKey(optional Boolean yearOnly)`
- `public static CultureInfo GetIsoCulture(String iso)`
- `public static String GetLanguageName(String iso)`
- `public PageKey GetPageKey(Int32 page, BitmapAdjustment bitmapAdjustment)`
- `public static IEnumerable<String> GetProperties(Boolean onlyWritable, optional Type t)`
- `public T GetPropertyValue(String propName, Boolean proposed)`
- `public T GetPropertyValue(String propName, optional ComicValueType cvt)`
- `public String GetPublisherIconKey(optional Boolean yearOnly)`
- `public String GetStringPropertyValue(String propName, optional ComicValueType cvt)`
- `public ThumbnailKey GetThumbnailKey(Int32 page, String locationKey)`
- `public ThumbnailKey GetThumbnailKey(Int32 page)`
- `public static IDictionary<String, String> GetTranslatedWritableStringProperties()`
- `public Object GetUntypedPropertyValue(String propName)`
- `public String GetVirtualTagValue(Int32 id)`
- `public static IEnumerable<String> GetWritableStringProperties()`
- `public static IEnumerable<PropertyInfo> GetXmlWritableProperties(Type type)`
- `public String Hash()`
- `public static Boolean IsDefaultPropertyValue(Object value)`
- `public Boolean IsDefaultValue(String property)`
- `public virtual Boolean IsSameContent(ComicInfo ci, optional Boolean withPages, optional Boolean onlyComicInfo)`
- `public Boolean IsSearchable(String propName)`
- `public static Boolean MapPropertyName(String propName, out String& newName, ComicValueType cvt)`
- `public static Boolean MapPropertyNameToAsText(String propName, out String& newName)`
- `public Void MarkAsNotRead()`
- `public Void MarkAsRead()`
- `protected virtual Void OnBookChanged(BookChangedEventArgs e)`
- `protected virtual Void OnComicProviderCreated(CreateComicProviderEventArgs cpea)`
- `protected virtual Void OnCreateComicProvider(CreateComicProviderEventArgs cpea)`
- `protected virtual Void OnFileRenamed(ComicBookFileRenameEventArgs e)`
- `protected virtual ComicPageInfo OnNewComicPageAdded(ComicPageInfo info)`
- `protected virtual Void OnParseFilePath()`
- `protected virtual Void OnWriteError(String errorMessage)`
- `public ImageProvider OpenProvider(optional Int32 lastPageIndexToRead)`
- `public Void RefreshFileProperties()`
- `public Void RefreshInfoFromFile()`
- `public Void RefreshInfoFromFile(RefreshInfoOptions options)`
- `public Boolean RemoveFromContainer()`
- `public Boolean RenameFile(String newName)`
- `public Void ResetInfoRetrieved()`
- `public Void ResetProperties(optional Int32 level)`
- `public virtual Void Serialize(Stream outStream)`
- `public Void SerializeFull(String file)`
- `public Void SerializeFull(Stream stream)`
- `public Void SetBook(ComicBook cb)`
- `public Void SetCustomValue(String key, String value)`
- `public static String SetCustomValueInStore(String key, String value, String valuesStoreString)`
- `public Void SetFileLocation(String fileLocation)`
- `public virtual Void SetInfo(ComicInfo ci, optional Boolean onlyUpdateEmpty, optional Boolean updatePages)`
- `public Void SetShadowValues(ComicInfo ci)`
- `public Void SetValue(String propertyName, Object value)`
- `public Boolean ShouldSerializeId()`
- `public Boolean ShouldSerializeLastOpenedFromListId()`
- `public Void ToClipboard()`
- `public Void UpdateDynamicPageCount(Boolean refresh, optional IProgressState ps)`
- `public Void ValidateData()`
- `public Boolean WriteInfoToFile(IComicUpdateSettings settings, optional Boolean withRefreshFileProperties)`
- `public Void WriteProposedValues(Boolean overwriteAll)`

<a id="t-parsefilepatheventargs"></a>
### `ComicBook.ParseFilePathEventArgs` - class : EventArgs

- `public new ComicBook.ParseFilePathEventArgs(String path)`
- `public ComicNameInfo NameInfo` (get)
- `public String Path` (get)

<a id="t-comicbookactualfileformatcomparer"></a>
### `ComicBookActualFileFormatComparer` - class : Comparer<ComicBook>

- `public new ComicBookActualFileFormatComparer()`
- `public virtual Int32 Compare(ComicBook x, ComicBook y)`

<a id="t-comicbookaddedcomparer"></a>
### `ComicBookAddedComparer` - class : Comparer<ComicBook>

- `public new ComicBookAddedComparer()`
- `public virtual Int32 Compare(ComicBook x, ComicBook y)`

<a id="t-comicbookaddedmatcher"></a>
### `ComicBookAddedMatcher` - class : ComicBookDateMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookAddedMatcher()`
- `protected virtual DateTime GetValue(ComicBook comicBook)`

<a id="t-comicbookageratingcomparer"></a>
### `ComicBookAgeRatingComparer` - class : Comparer<ComicBook>

- `public new ComicBookAgeRatingComparer()`
- `public virtual Int32 Compare(ComicBook x, ComicBook y)`

<a id="t-comicbookageratingmatcher"></a>
### `ComicBookAgeRatingMatcher` - class : ComicBookStringMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookAgeRatingMatcher()`
- `protected virtual String GetValue(ComicBook comicBook)`

<a id="t-comicbookallpropertiesmatcher"></a>
### `ComicBookAllPropertiesMatcher` - class : ComicBookStringMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookAllPropertiesMatcher()`
- `public ComicBookAllPropertiesMatcher.MatcherOption Option` (get/set)
- `public static ComicBookMatcher Create(String query, Int32 matchOperator, ComicBookAllPropertiesMatcher.MatcherOption searchOption, ComicBookAllPropertiesMatcher.ShowOptionType showOption, ComicBookAllPropertiesMatcher.ShowComicType showComic, ComicBookMatcher[] additonalMatchers)`
- `public static IEnumerable<String> GetOptionValueSet(ComicBook comicBook, ComicBookAllPropertiesMatcher.MatcherOption option)`
- `protected virtual String GetValue(ComicBook comicBook)`
- `public virtual Boolean Match(ComicBook comicBook)`

<a id="t-matcheroption"></a>
### `ComicBookAllPropertiesMatcher.MatcherOption` - enum

**Values** (7):

- All, Series, Writer, Artists, Descriptive, File, Catalog

<a id="t-showcomictype"></a>
### `ComicBookAllPropertiesMatcher.ShowComicType` - enum

**Values** (3):

- All, Comics, FilelessComics

<a id="t-showoptiontype"></a>
### `ComicBookAllPropertiesMatcher.ShowOptionType` - enum

**Values** (4):

- All, Read, Reading, Unread

<a id="t-comicbookalternatecountcomparer"></a>
### `ComicBookAlternateCountComparer` - class : Comparer<ComicBook>

- `public new ComicBookAlternateCountComparer()`
- `public virtual Int32 Compare(ComicBook x, ComicBook y)`

<a id="t-comicbookalternatecountmatcher"></a>
### `ComicBookAlternateCountMatcher` - class : ComicBookNumericMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookAlternateCountMatcher()`
- `protected virtual Single GetValue(ComicBook comicBook)`

<a id="t-comicbookalternatenumbercomparer"></a>
### `ComicBookAlternateNumberComparer` - class : Comparer<ComicBook>

- `public new ComicBookAlternateNumberComparer()`
- `public virtual Int32 Compare(ComicBook x, ComicBook y)`

<a id="t-comicbookalternatenumbermatcher"></a>
### `ComicBookAlternateNumberMatcher` - class : ComicBookNumericMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookAlternateNumberMatcher()`
- `protected virtual Single GetValue(ComicBook comicBook)`

<a id="t-comicbookalternateseriescomparer"></a>
### `ComicBookAlternateSeriesComparer` - class : Comparer<ComicBook>

- `public new ComicBookAlternateSeriesComparer()`
- `public virtual Int32 Compare(ComicBook x, ComicBook y)`

<a id="t-comicbookalternateseriesmatcher"></a>
### `ComicBookAlternateSeriesMatcher` - class : ComicBookStringMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookAlternateSeriesMatcher()`
- `protected virtual String GetValue(ComicBook comicBook)`

<a id="t-comicbookblackandwhitecomparer"></a>
### `ComicBookBlackAndWhiteComparer` - class : Comparer<ComicBook>

- `public new ComicBookBlackAndWhiteComparer()`
- `public virtual Int32 Compare(ComicBook x, ComicBook y)`

<a id="t-comicbookblackandwhitematcher"></a>
### `ComicBookBlackAndWhiteMatcher` - class : ComicBookYesNoMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookBlackAndWhiteMatcher()`
- `protected virtual YesNo GetValue(ComicBook comicBook)`

<a id="t-comicbookbookagecomparer"></a>
### `ComicBookBookAgeComparer` - class : Comparer<ComicBook>

- `public new ComicBookBookAgeComparer()`
- `public virtual Int32 Compare(ComicBook x, ComicBook y)`

<a id="t-comicbookbookagematcher"></a>
### `ComicBookBookAgeMatcher` - class : ComicBookStringMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookBookAgeMatcher()`
- `protected virtual String GetValue(ComicBook comicBook)`

<a id="t-comicbookbookcollectionstatuscomparer"></a>
### `ComicBookBookCollectionStatusComparer` - class : Comparer<ComicBook>

- `public new ComicBookBookCollectionStatusComparer()`
- `public virtual Int32 Compare(ComicBook x, ComicBook y)`

<a id="t-comicbookbookcollectionstatusmatcher"></a>
### `ComicBookBookCollectionStatusMatcher` - class : ComicBookStringMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookBookCollectionStatusMatcher()`
- `protected virtual String GetValue(ComicBook comicBook)`

<a id="t-comicbookbookconditioncomparer"></a>
### `ComicBookBookConditionComparer` - class : Comparer<ComicBook>

- `public new ComicBookBookConditionComparer()`
- `public virtual Int32 Compare(ComicBook x, ComicBook y)`

<a id="t-comicbookbookconditionmatcher"></a>
### `ComicBookBookConditionMatcher` - class : ComicBookStringMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookBookConditionMatcher()`
- `protected virtual String GetValue(ComicBook comicBook)`

<a id="t-comicbookbooklocationcomparer"></a>
### `ComicBookBookLocationComparer` - class : Comparer<ComicBook>

- `public new ComicBookBookLocationComparer()`
- `public virtual Int32 Compare(ComicBook x, ComicBook y)`

<a id="t-comicbookbooklocationmatcher"></a>
### `ComicBookBookLocationMatcher` - class : ComicBookStringMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookBookLocationMatcher()`
- `protected virtual String GetValue(ComicBook comicBook)`

<a id="t-comicbookbookmarkcountcomparer"></a>
### `ComicBookBookmarkCountComparer` - class : Comparer<ComicBook>

- `public new ComicBookBookmarkCountComparer()`
- `public virtual Int32 Compare(ComicBook x, ComicBook y)`

<a id="t-comicbookbookmarkcountmatcher"></a>
### `ComicBookBookmarkCountMatcher` - class : ComicBookNumericMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookBookmarkCountMatcher()`
- `protected virtual Single GetValue(ComicBook comicBook)`

<a id="t-comicbookbooknotesmatcher"></a>
### `ComicBookBookNotesMatcher` - class : ComicBookStringMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookBookNotesMatcher()`
- `protected virtual String GetValue(ComicBook comicBook)`

<a id="t-comicbookbookownercomparer"></a>
### `ComicBookBookOwnerComparer` - class : Comparer<ComicBook>

- `public new ComicBookBookOwnerComparer()`
- `public virtual Int32 Compare(ComicBook x, ComicBook y)`

<a id="t-comicbookbookownermatcher"></a>
### `ComicBookBookOwnerMatcher` - class : ComicBookStringMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookBookOwnerMatcher()`
- `protected virtual String GetValue(ComicBook comicBook)`

<a id="t-comicbookbookpricecomparer"></a>
### `ComicBookBookPriceComparer` - class : Comparer<ComicBook>

- `public new ComicBookBookPriceComparer()`
- `public virtual Int32 Compare(ComicBook x, ComicBook y)`

<a id="t-comicbookbookpricematcher"></a>
### `ComicBookBookPriceMatcher` - class : ComicBookNumericMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookBookPriceMatcher()`
- `protected virtual Single GetValue(ComicBook comicBook)`

<a id="t-comicbookbookstorecomparer"></a>
### `ComicBookBookStoreComparer` - class : Comparer<ComicBook>

- `public new ComicBookBookStoreComparer()`
- `public virtual Int32 Compare(ComicBook x, ComicBook y)`

<a id="t-comicbookbookstorematcher"></a>
### `ComicBookBookStoreMatcher` - class : ComicBookStringMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookBookStoreMatcher()`
- `protected virtual String GetValue(ComicBook comicBook)`

<a id="t-comicbookcharacterscomparer"></a>
### `ComicBookCharactersComparer` - class : Comparer<ComicBook>

- `public new ComicBookCharactersComparer()`
- `public virtual Int32 Compare(ComicBook x, ComicBook y)`

<a id="t-comicbookcharactersmatcher"></a>
### `ComicBookCharactersMatcher` - class : ComicBookStringMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookCharactersMatcher()`
- `protected virtual String GetValue(ComicBook comicBook)`

<a id="t-comicbookcheckedcomparer"></a>
### `ComicBookCheckedComparer` - class : Comparer<ComicBook>

- `public new ComicBookCheckedComparer()`
- `public virtual Int32 Compare(ComicBook x, ComicBook y)`

<a id="t-comicbookcheckedmatcher"></a>
### `ComicBookCheckedMatcher` - class : ComicBookYesNoMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookCheckedMatcher()`
- `protected virtual YesNo GetValue(ComicBook comicBook)`

<a id="t-comicbookcollection"></a>
### `ComicBookCollection` - class : SmartList<ComicBook> (implements IMoveable)

- `public new ComicBookCollection(optional IEnumerable<ComicBook> items, optional Boolean updateDictionaries)`
- `public ComicBook Item` (get)
- `public ComicBook Item` (get)
- `public static IEnumerable<ComicBook> Filter(ComicBookFilterType filter, IEnumerable<ComicBook> books)`
- `public ComicBook FindItemByFile(String file)`
- `public ComicBook FindItemByFileName(String fileName)`
- `public ComicBook FindItemByFileNameSize(String file)`
- `public ComicBook FindItemById(Guid id)`
- `protected virtual Void OnInsertCompleted(Int32 index, ComicBook item)`
- `protected virtual Void OnRemoveCompleted(Int32 index, ComicBook item)`
- `public Void Remove(String file)`

<a id="t-comicbookcoloristcomparer"></a>
### `ComicBookColoristComparer` - class : Comparer<ComicBook>

- `public new ComicBookColoristComparer()`
- `public virtual Int32 Compare(ComicBook x, ComicBook y)`

<a id="t-comicbookcoloristmatcher"></a>
### `ComicBookColoristMatcher` - class : ComicBookStringMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookColoristMatcher()`
- `protected virtual String GetValue(ComicBook comicBook)`

<a id="t-comicbookcommunityratingcomparer"></a>
### `ComicBookCommunityRatingComparer` - class : Comparer<ComicBook>

- `public new ComicBookCommunityRatingComparer()`
- `public virtual Int32 Compare(ComicBook x, ComicBook y)`

<a id="t-comicbookcommunityratingmatcher"></a>
### `ComicBookCommunityRatingMatcher` - class : ComicBookNumericMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookCommunityRatingMatcher()`
- `protected virtual Single GetInvalidValue()`
- `protected virtual Single GetValue(ComicBook comicBook)`

<a id="t-comicbookcontainer"></a>
### `ComicBookContainer` - class : NamedIdComponent (implements ILiteComponent, IEditableComicBookListProvider, IComicBookListProvider, IIdentity, IComicBookList)

- `public new ComicBookContainer()`
- `public new ComicBookContainer(String name)`
- `public Int32 BookCount` (get/set)
- `public ComicBookCollection Books` (get)
- `public ComicsEditModes EditMode` (get/set)
- `public Boolean IsLibrary` (get)
- `public virtual Int32 Add(ComicBook comicBook)`
- `protected Void AttachBooks(ComicBookCollection list)`
- `public Void Consolidate()`
- `public IEnumerable<String> GetBookFiles()`
- `public virtual IEnumerable<ComicBook> GetBooks()`
- `public virtual Int32 Insert(Int32 index, ComicBook comicBook)`
- `protected virtual Void OnBookAdded(ComicBook book)`
- `protected virtual Void OnBookChanged(ContainerBookChangedEventArgs e)`
- `protected virtual Void OnBookListChanged()`
- `protected virtual Void OnBookRemoved(ComicBook book)`
- `public virtual Void Refresh()`
- `public virtual Boolean Remove(ComicBook comicBook)`

<a id="t-comicbookcontainerundo"></a>
### `ComicBookContainerUndo` - class

- `public new ComicBookContainerUndo()`
- `public Boolean CanRedo` (get)
- `public Boolean CanUndo` (get)
- `public ComicBookContainer Container` (get/set)
- `public IEnumerable<String> RedoEntries` (get)
- `public String RedoLabel` (get)
- `public IEnumerable<String> UndoEntries` (get)
- `public String UndoLabel` (get)
- `public Void Clear()`
- `public Void Redo()`
- `public Void SetMarker(String name)`
- `public Void Undo()`

<a id="t-comicbookcountcomparer"></a>
### `ComicBookCountComparer` - class : Comparer<ComicBook>

- `public new ComicBookCountComparer()`
- `public virtual Int32 Compare(ComicBook x, ComicBook y)`

<a id="t-comicbookcountmatcher"></a>
### `ComicBookCountMatcher` - class : ComicBookNumericMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookCountMatcher()`
- `protected virtual Single GetValue(ComicBook comicBook)`

<a id="t-comicbookcoverartistcomparer"></a>
### `ComicBookCoverArtistComparer` - class : Comparer<ComicBook>

- `public new ComicBookCoverArtistComparer()`
- `public virtual Int32 Compare(ComicBook x, ComicBook y)`

<a id="t-comicbookcoverartistmatcher"></a>
### `ComicBookCoverArtistMatcher` - class : ComicBookStringMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookCoverArtistMatcher()`
- `protected virtual String GetValue(ComicBook comicBook)`

<a id="t-comicbookcreationcomparer"></a>
### `ComicBookCreationComparer` - class : Comparer<ComicBook>

- `public new ComicBookCreationComparer()`
- `public virtual Int32 Compare(ComicBook x, ComicBook y)`

<a id="t-comicbookcreationmatcher"></a>
### `ComicBookCreationMatcher` - class : ComicBookDateMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookCreationMatcher()`
- `protected virtual DateTime GetValue(ComicBook comicBook)`

<a id="t-comicbookcustomvaluesmatcher"></a>
### `ComicBookCustomValuesMatcher` - class : ComicBookStringMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookCustomValuesMatcher()`
- `public Int32 ArgumentCount` (get)
- `public Int32 MatchColumn` (get)
- `public Boolean SwapOperatorArgument` (get)
- `public String UnitDescription` (get)
- `protected virtual String GetValue(ComicBook comicBook)`
- `protected virtual Boolean PreCheck(ComicBook comicBook)`

<a id="t-comicbookdatematcher"></a>
### `ComicBookDateMatcher` - abstract class : ComicBookValueMatcher<DateTime> (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookDateMatcher()`
- `public Int32 ArgumentCount` (get)
- `public Boolean IgnoreTime` (get/set)
- `public String[] OperatorsList` (get)
- `public String[] OperatorsListNeutral` (get)
- `public Boolean TimeDependant` (get)
- `public String UnitDescription` (get)
- `public static Int32 OperatorEquals` (field)
- `public static Int32 OperatorIsAfter` (field)
- `public static Int32 OperatorIsBefore` (field)
- `public static Int32 OperatorIsInLastDays` (field)
- `public static Int32 OperatorIsInRange` (field)
- `protected virtual DateTime ConvertMatchValue(String input)`
- `protected virtual Boolean MatchBook(ComicBook comicBook, DateTime date)`

<a id="t-comicbookdaycomparer"></a>
### `ComicBookDayComparer` - class : Comparer<ComicBook>

- `public new ComicBookDayComparer()`
- `public virtual Int32 Compare(ComicBook x, ComicBook y)`

<a id="t-comicbookdaymatcher"></a>
### `ComicBookDayMatcher` - class : ComicBookNumericMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookDayMatcher()`
- `protected virtual Single GetValue(ComicBook comicBook)`

<a id="t-comicbookdirectorycomparer"></a>
### `ComicBookDirectoryComparer` - class : Comparer<ComicBook>

- `public new ComicBookDirectoryComparer()`
- `public virtual Int32 Compare(ComicBook x, ComicBook y)`

<a id="t-comicbookdirectorymatcher"></a>
### `ComicBookDirectoryMatcher` - class : ComicBookStringMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookDirectoryMatcher()`
- `protected virtual String GetValue(ComicBook comicBook)`

<a id="t-comicbookduplicatecomparer"></a>
### `ComicBookDuplicateComparer` - static class

_No declared members._

<a id="t-equalitycomparer"></a>
### `ComicBookDuplicateComparer.EqualityComparer` - class

- `public new ComicBookDuplicateComparer.EqualityComparer()`
- `public virtual Boolean Equals(ComicBook x, ComicBook y)`
- `public virtual Int32 GetHashCode(ComicBook obj)`

<a id="t-filepathcomparer"></a>
### `ComicBookDuplicateComparer.FilePathComparer` - class

- `public new ComicBookDuplicateComparer.FilePathComparer()`
- `public virtual Boolean Equals(ComicBook x, ComicBook y)`
- `public virtual Int32 GetHashCode(ComicBook obj)`

<a id="t-comicbookduplicatematcher"></a>
### `ComicBookDuplicateMatcher` - class : ComicBookValueMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookDuplicateMatcher()`
- `public Int32 ArgumentCount` (get)
- `public String[] OperatorsList` (get)
- `public String[] OperatorsListNeutral` (get)
- `protected virtual Boolean IsCompatibleWith(ComicBookValueMatcher matcher)`
- `public virtual IEnumerable<ComicBook> Match(IEnumerable<ComicBook> items)`

<a id="t-comicbookeditorcomparer"></a>
### `ComicBookEditorComparer` - class : Comparer<ComicBook>

- `public new ComicBookEditorComparer()`
- `public virtual Int32 Compare(ComicBook x, ComicBook y)`

<a id="t-comicbookeditormatcher"></a>
### `ComicBookEditorMatcher` - class : ComicBookStringMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookEditorMatcher()`
- `protected virtual String GetValue(ComicBook comicBook)`

<a id="t-comicbookfactory"></a>
### `ComicBookFactory` - class

- `public new ComicBookFactory(ComicBookCollection storage)`
- `public ComicBookCollection Storage` (get)
- `public Boolean TemporaryBookListDirty` (get/set)
- `public ComicBookCollection TemporaryBooks` (get)
- `public ComicBook Create(String file, CreateBookOption addOptions)`
- `public ComicBook Create(String file, CreateBookOption addOptions, RefreshInfoOptions options)`

<a id="t-comicbookfilecomparer"></a>
### `ComicBookFileComparer` - class : Comparer<ComicBook>

- `public new ComicBookFileComparer()`
- `public virtual Int32 Compare(ComicBook x, ComicBook y)`

<a id="t-comicbookfileformatcomparer"></a>
### `ComicBookFileFormatComparer` - class : Comparer<ComicBook>

- `public new ComicBookFileFormatComparer()`
- `public virtual Int32 Compare(ComicBook x, ComicBook y)`

<a id="t-comicbookfileformatmatcher"></a>
### `ComicBookFileFormatMatcher` - class : ComicBookStringMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookFileFormatMatcher()`
- `protected virtual String GetValue(ComicBook comicBook)`

<a id="t-comicbookfilematcher"></a>
### `ComicBookFileMatcher` - class : ComicBookStringMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookFileMatcher()`
- `protected virtual String GetValue(ComicBook comicBook)`

<a id="t-comicbookfilenamecomparer"></a>
### `ComicBookFileNameComparer` - class : Comparer<ComicBook>

- `public new ComicBookFileNameComparer()`
- `public virtual Int32 Compare(ComicBook x, ComicBook y)`

<a id="t-comicbookfilerenameeventargs"></a>
### `ComicBookFileRenameEventArgs` - class : EventArgs

- `public new ComicBookFileRenameEventArgs(String oldFile, String newFile)`
- `public String NewFile` (get)
- `public String OldFile` (get)

<a id="t-comicbookfilesizematcher"></a>
### `ComicBookFileSizeMatcher` - class : ComicBookNumericMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookFileSizeMatcher()`
- `public String UnitDescription` (get)
- `protected virtual Single GetValue(ComicBook comicBook)`

<a id="t-comicbookfiltertype"></a>
### `ComicBookFilterType` - enum

**Values** (13):

- All, Library, NotInLibrary, IsLocal, IsNotLocal, IsFileless, IsNotFileless, IsEditable,
  IsNotEditable, CanExport, Selected, Sorted, AsArray

<a id="t-comicbookformatcomparer"></a>
### `ComicBookFormatComparer` - class : Comparer<ComicBook>

- `public new ComicBookFormatComparer()`
- `public virtual Int32 Compare(ComicBook x, ComicBook y)`

<a id="t-comicbookformatmatcher"></a>
### `ComicBookFormatMatcher` - class : ComicBookStringMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookFormatMatcher()`
- `protected virtual String GetValue(ComicBook comicBook)`

<a id="t-comicbookfullpathmatcher"></a>
### `ComicBookFullPathMatcher` - class : ComicBookStringMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookFullPathMatcher()`
- `protected virtual String GetValue(ComicBook comicBook)`

<a id="t-comicbookgenrecomparer"></a>
### `ComicBookGenreComparer` - class : Comparer<ComicBook>

- `public new ComicBookGenreComparer()`
- `public virtual Int32 Compare(ComicBook x, ComicBook y)`

<a id="t-comicbookgenrematcher"></a>
### `ComicBookGenreMatcher` - class : ComicBookStringMatcher (implements IComicBookMatcher, IMatcher<ComicBook>, IComicBookValueMatcher)

- `public new ComicBookGenreMatcher()`
- `protected virtual String GetValue(ComicBook comicBook)`

<a id="t-comicbookgroupactualfileformat"></a>
### `ComicBookGroupActualFileFormat` - class : ComicBookStringGrouper<ComicBookFileFormatMatcher> (implements IGrouper<ComicBook>)

- `public new ComicBookGroupActualFileFormat()`
- `public virtual IGroupInfo GetGroup(ComicBook item)`

<a id="t-comicbookgroupadded"></a>
### `ComicBookGroupAdded` - class : SingleComicGrouper (implements IGrouper<ComicBook>)

- `public new ComicBookGroupAdded()`
- `public virtual IGroupInfo GetGroup(ComicBook item)`

<a id="t-comicbookgroupagerating"></a>
### `ComicBookGroupAgeRating` - class : ComicBookStringGrouper<ComicBookAgeRatingMatcher> (implements IGrouper<ComicBook>)

- `public new ComicBookGroupAgeRating()`
- `public virtual IGroupInfo GetGroup(ComicBook item)`

<a id="t-comicbookgroupalternatecount"></a>
### `ComicBookGroupAlternateCount` - class : ItemGroupCount (implements IGrouper<ComicBook>)

- `public new ComicBookGroupAlternateCount()`
- `protected virtual Int32 GetInt(ComicBook item)`

<a id="t-comicbookgroupalternatenumber"></a>
### `ComicBookGroupAlternateNumber` - class : SingleComicGrouper (implements IGrouper<ComicBook>)

- `public new ComicBookGroupAlternateNumber()`
- `public virtual IGroupInfo GetGroup(ComicBook item)`

<a id="t-comicbookgroupalternateseries"></a>
### `ComicBookGroupAlternateSeries` - class : ComicBookStringGrouper<ComicBookAlternateSeriesMatcher> (implements IGrouper<ComicBook>)

- `public new ComicBookGroupAlternateSeries()`
- `public virtual IGroupInfo GetGroup(ComicBook item)`

<a id="t-comicbookgroupblackandwhite"></a>
### `ComicBookGroupBlackAndWhite` - class : SingleComicGrouper (implements IGrouper<ComicBook>)

- `public new ComicBookGroupBlackAndWhite()`
- `public virtual IGroupInfo GetGroup(ComicBook item)`

<a id="t-comicbookgroupbookage"></a>
### `ComicBookGroupBookAge` - class : ComicBookStringGrouper<ComicBookBookAgeMatcher> (implements IGrouper<ComicBook>)

- `public new ComicBookGroupBookAge()`
- `public virtual IGroupInfo GetGroup(ComicBook item)`

<a id="t-comicbookgroupbookcollectionstatus"></a>
### `ComicBookGroupBookCollectionStatus` - class : ComicBookStringGrouper<ComicBookBookCollectionStatusMatcher> (implements IGrouper<ComicBook>)

- `public new ComicBookGroupBookCollectionStatus()`
- `public virtual IGroupInfo GetGroup(ComicBook item)`

<a id="t-comicbookgroupbookcondition"></a>
### `ComicBookGroupBookCondition` - class : ComicBookStringGrouper<ComicBookBookConditionMatcher> (implements IGrouper<ComicBook>)

- `public new ComicBookGroupBookCondition()`
- `public virtual IGroupInfo GetGroup(ComicBook item)`

<a id="t-comicbookgroupbooklocation"></a>
### `ComicBookGroupBookLocation` - class : ComicBookStringGrouper<ComicBookBookLocationMatcher> (implements IGrouper<ComicBook>)

- `public new ComicBookGroupBookLocation()`
- `public virtual IGroupInfo GetGroup(ComicBook item)`

<a id="t-comicbookgroupbookowner"></a>
### `ComicBookGroupBookOwner` - class : ComicBookStringGrouper<ComicBookBookOwnerMatcher> (implements IGrouper<ComicBook>)

- `public new ComicBookGroupBookOwner()`
- `public virtual IGroupInfo GetGroup(ComicBook item)`

<a id="t-comicbookgroupbookprice"></a>
### `ComicBookGroupBookPrice` - class : SingleComicGrouper (implements IGrouper<ComicBook>)

- `public new ComicBookGroupBookPrice()`
- `public virtual IGroupInfo GetGroup(ComicBook item)`

<a id="t-comicbookgroupbookstore"></a>
### `ComicBookGroupBookStore` - class : ComicBookStringGrouper<ComicBookBookStoreMatcher> (implements IGrouper<ComicBook>)

- `public new ComicBookGroupBookStore()`
- `public virtual IGroupInfo GetGroup(ComicBook item)`

<a id="t-comicbookgroupcharacters"></a>
### `ComicBookGroupCharacters` - class : ComicBookStringGrouper<ComicBookCharactersMatcher> (implements IGrouper<ComicBook>)

- `public new ComicBookGroupCharacters()`
- `public virtual IGroupInfo GetGroup(ComicBook item)`

<a id="t-comicbookgroupchecked"></a>
### `ComicBookGroupChecked` - class : SingleComicGrouper (implements IGrouper<ComicBook>)

- `public new ComicBookGroupChecked()`
- `public virtual IGroupInfo GetGroup(ComicBook item)`

<a id="t-comicbookgroupcolorist"></a>
### `ComicBookGroupColorist` - class : ComicBookStringGrouper<ComicBookColoristMatcher> (implements IGrouper<ComicBook>)

- `public new ComicBookGroupColorist()`
- `public virtual IGroupInfo GetGroup(ComicBook item)`

<a id="t-comicbookgroupcommunityrating"></a>
### `ComicBookGroupCommunityRating` - class : ComicBookGroupRatingBase (implements IGrouper<ComicBook>)

- `public new ComicBookGroupCommunityRating()`
- `protected virtual Int32 GetRating(ComicBook item)`

<a id="t-comicbookgroupcount"></a>
### `ComicBookGroupCount` - class : ItemGroupCount (implements IGrouper<ComicBook>)

- `public new ComicBookGroupCount()`
- `protected virtual Int32 GetInt(ComicBook item)`

<a id="t-comicbookgroupcoverartist"></a>
### `ComicBookGroupCoverArtist` - class : ComicBookStringGrouper<ComicBookCoverArtistMatcher> (implements IGrouper<ComicBook>)

- `public new ComicBookGroupCoverArtist()`
- `public virtual IGroupInfo GetGroup(ComicBook item)`

<a id="t-comicbookgroupcreation"></a>
### `ComicBookGroupCreation` - class : SingleComicGrouper (implements IGrouper<ComicBook>)

- `public new ComicBookGroupCreation()`
- `public virtual IGroupInfo GetGroup(ComicBook item)`

<a id="t-comicbookgroupday"></a>
### `ComicBookGroupDay` - class : SingleComicGrouper (implements IGrouper<ComicBook>)

- `public new ComicBookGroupDay()`
- `public virtual IGroupInfo GetGroup(ComicBook item)`

<a id="t-comicbookgroupdirectory"></a>
### `ComicBookGroupDirectory` - class : SingleComicGrouper (implements IGrouper<ComicBook>)

- `public new ComicBookGroupDirectory()`
- `public virtual IGroupInfo GetGroup(ComicBook item)`

<a id="t-comicbookgroupeditor"></a>
### `ComicBookGroupEditor` - class : ComicBookStringGrouper<ComicBookEditorMatcher> (implements IGrouper<ComicBook>)

- `public new ComicBookGroupEditor()`
- `public virtual IGroupInfo GetGroup(ComicBook item)`

<a id="t-comicbookgroupenableproposed"></a>
### `ComicBookGroupEnableProposed` - class : SingleComicGrouper (implements IGrouper<ComicBook>)

- `public new ComicBookGroupEnableProposed()`
- `public virtual IGroupInfo GetGroup(ComicBook item)`

<a id="t-comicbookgroupfileformat"></a>
### `ComicBookGroupFileFormat` - class : ComicBookStringGrouper<ComicBookFileFormatMatcher> (implements IGrouper<ComicBook>)

- `public new ComicBookGroupFileFormat()`
- `public virtual IGroupInfo GetGroup(ComicBook item)`

<a id="t-comicbookgroupfilename"></a>
### `ComicBookGroupFileName` - class : SingleComicGrouper (implements IGrouper<ComicBook>)

- `public new ComicBookGroupFileName()`
- `public virtual IGroupInfo GetGroup(ComicBook item)`

<a id="t-comicbookgroupformat"></a>
### `ComicBookGroupFormat` - class : ComicBookStringGrouper<ComicBookFormatMatcher> (implements IGrouper<ComicBook>)

- `public new ComicBookGroupFormat()`
- `public virtual IGroupInfo GetGroup(ComicBook item)`

<a id="t-comicbookgroupgenre"></a>
### `ComicBookGroupGenre` - class : ComicBookStringGrouper<ComicBookGenreMatcher> (implements IGrouper<ComicBook>)

- `public new ComicBookGroupGenre()`
- `public virtual IGroupInfo GetGroup(ComicBook item)`

<a id="t-comicbookgrouphasbeenread"></a>
### `ComicBookGroupHasBeenRead` - class : SingleComicGrouper (implements IGrouper<ComicBook>)

- `public new ComicBookGroupHasBeenRead()`
- `public virtual IGroupInfo GetGroup(ComicBook item)`

<a id="t-comicbookgroupimprint"></a>
### `ComicBookGroupImprint` - class : ComicBookStringGrouper<ComicBookImprintMatcher> (implements IGrouper<ComicBook>)

- `public new ComicBookGroupImprint()`
- `public virtual IGroupInfo GetGroup(ComicBook item)`

---

[Back to the menu](../README.md)
