[API menu](../README.md) | `cYo.Common`

# `cYo.Common.Text`

- Types: 17 of 17 in the namespace

<a id="t-approximatematching"></a>
### `ApproximateMatching` - static class

- `public static Int32 LevenshteinDistance(String s, String t, Boolean ignoreCase)`
- `public static Int32 LevenshteinDistance(String s, String t)`

<a id="t-base32"></a>
### `Base32` - static class

- `public static String ToBase32String(Byte[] inArray)`

<a id="t-extendedstringcomparer"></a>
### `ExtendedStringComparer` - class

- `public new ExtendedStringComparer(ExtendedStringComparison compareMode)`
- `public new ExtendedStringComparer()`
- `public static IComparer<String> Default` (get)
- `public static IComparer<String> DefaultNoArticles` (get)
- `public static IComparer<String> DefaultZeroesFirst` (get)
- `public static Int32 Compare(String s1, String s2, ExtendedStringComparison compareMode)`
- `public Int32 Compare(Object x, Object y)`
- `public static Int32 Compare(String s1, String s2)`

<a id="t-extendedstringcomparison"></a>
### `ExtendedStringComparison` - enum

**Values** (5):

- Default, ZeroesFirst, IgnoreArticles, IgnoreCase, Ordinal

<a id="t-extendedstringformater"></a>
### `ExtendedStringFormater` - static class

- `public static String Format(String format, IDictionary<String, Object> values)`
- `public static String Format(String format, Func<String, Object> getValue)`

<a id="t-filelengthformat"></a>
### `FileLengthFormat` - class

- `public new FileLengthFormat()`
- `public virtual String Format(String format, Object arg, IFormatProvider formatProvider)`
- `public virtual Object GetFormat(Type formatType)`

<a id="t-numberedstring"></a>
### `NumberedString` - static class

- `public static String Format(String s, Int32 number)`
- `public static Int32 GetNumber(String s)`
- `public static Int32 MaxNumber(IEnumerable<String> texts)`
- `public static String StripNumber(String s)`
- `public static Boolean TestRangeString(String s, Int32 n)`

<a id="t-reversetextindex1"></a>
### `ReverseTextIndex<T>` - class

- `public new ReverseTextIndex<T>(optional ReverseTextIndexMode mode)`
- `public IEnumerable<String> Keys` (get)
- `public ReverseTextIndexMode ReverseIndexMode` (get)
- `public Int32 Size` (get)
- `public static Int32 MinimumKeyLength` (field)
- `public Void Add(T item, IEnumerable<String> texts)`
- `public Void Add(T item, String text)`
- `public Void AddRange(IEnumerable<T> items, Func<T, IEnumerable<String>> predicate)`
- `public Void AddRange(IEnumerable<T> items, Func<T, String> predicate)`
- `public IEnumerable<T> Match(String text, optional Boolean matchAny)`
- `public Void Remove(T item)`

<a id="t-reversetextindexmode"></a>
### `ReverseTextIndexMode` - enum

**Values** (4):

- Default, Words, Letters, Key

<a id="t-stringutility"></a>
### `StringUtility` - static class

- `public static String Articles` (get/set)
- `public static Char[] CommonSeparators` readonly (field)
- `public static String AppendUniqueValueToList(String target, String value, optional Char delimiter)`
- `public static String AppendWithSeparator(String text, String separator, String[] texts)`
- `public static Int32 CompareNumberString(String a, String b, StringComparison ct, Boolean invariantNumber)`
- `public static Boolean Contains(String s, String search, StringComparison comparison)`
- `public static Boolean ContainsAny(String s, String characters)`
- `public static Void ConvertIndexToLineAndColumn(String text, Int32 index, out Int32& line, out Int32& column)`
- `public static String CutOff(String text, Char[] delimiters)`
- `public static String Ellipsis(String s, Int32 len, String append, optional Int32 minLength)`
- `public static String Escape(String text, IEnumerable<Char> characters, Char escape)`
- `public static String Escape(String text)`
- `public static Int32 ExtendedCompareTo(String a, String b, ExtendedStringComparison mode)`
- `public static Int32 ExtendedCompareTo(String a, String b, optional Boolean ignoreCase)`
- `public static String Format(String format, Object[] args)`
- `public static IEnumerable<String> FromListString(String listString, Char separator)`
- `public static Boolean HasLetters(IEnumerable<Char> text)`
- `public static Int32 IndexAfterArticle(String s)`
- `public static String Intent(String s, Int32 intention)`
- `public static Boolean IsArticle(String text)`
- `public static Boolean IsMultilineTextEqual(String property, String value)`
- `public static Boolean IsNumber(String text)`
- `public static String Left(String s, Int32 len)`
- `public static String LineBreak(String s, Int32 lineLength)`
- `public static HashSet<String> ListStringToSet(String listString, Char separator)`
- `public static String MakeEditBoxMultiline(String text)`
- `public static Char Normalize(Char c)`
- `public static String NormalizeLineEndings(String text)`
- `public static String OnlyDigits(String text)`
- `public static String PascalToSpaced(String pascalFormattedString)`
- `public static Void Prefix(IList<String> texts, Char prefix, optional StringUtility.PrefixOptions options)`
- `public static String Remove(String s, String text)`
- `public static String RemoveArticle(String s)`
- `public static String RemoveDigits(String text)`
- `public static IEnumerable<String> RemoveEmpty(IEnumerable<String> list)`
- `public static String ReplaceAny(String s, String search, Char newChar)`
- `public static String ReplaceAny(String s, String search, String newChar)`
- `public static String SafeFormat(String format, Object[] objects)`
- `public static String SafeTrim(String s)`
- `public static String ShortenText(String text, optional Int32 maxLength, optional StringUtility.ShortenTextOptions options)`
- `public static String[] Split(String s, Int32 lengthFirstPart)`
- `public static String[] Split(String s, Int32 lengthFirstPart, Int32 between)`
- `public static String[] Split(String s, String c, StringSplitOptions options)`
- `public static String[] Split(String s, Char c, StringSplitOptions options)`
- `public static Boolean StartsWith(String a, String b, StringComparison comparisonType, Boolean ignoreArticles)`
- `public static String StartToUpper(String s)`
- `public static String ToHexString(Byte[] data, optional Boolean trimZeros)`
- `public static String ToListString(IEnumerable list, String separator)`
- `public static String ToXmlString(String s)`
- `public static IEnumerable<String> TrimEndStrings(IEnumerable<String> list)`
- `public static IEnumerable<String> TrimStrings(IEnumerable<String> list)`
- `public static Boolean TryParse(String number, out Int32& n, Boolean invariant)`
- `public static Boolean TryParse(String number, out Single& f, Boolean invariant)`
- `public static String Unescape(String text)`
- `public static String Unescape(String text, IEnumerable<Char> characters, Char escape)`

<a id="t-prefixoptions"></a>
### `StringUtility.PrefixOptions` - enum

**Values** (6):

- None, RemovePrefixes, UseCaptialWordStarts, UseSmallWordStarts, UseNonStartingLetters,
  Default

<a id="t-shortentextoptions"></a>
### `StringUtility.ShortenTextOptions` - enum

**Values** (6):

- None, RemoveSpaces, RemoveNonWordLetters, RemoveUppercaseWords, RemoveFillwWords, Default

<a id="t-textnumberfloat"></a>
### `TextNumberFloat` - class

- `public new TextNumberFloat()`
- `public new TextNumberFloat(String text)`
- `public Boolean IsNumber` (get)
- `public Single Number` (get/set)
- `public String Text` (get)
- `public virtual Int32 CompareTo(TextNumberFloat other)`
- `public IEnumerable<Single> GetRange()`
- `protected virtual Void OnParseText(String s)`
- `public static Single Parse(String text)`
- `public static Boolean Parse(String text, Int32 start, out Single& accu, out Int32& n)`
- `public static Boolean ParseExpression(String text, Int32 start, out Single& accu, out Int32& n)`
- `public static Boolean TryParseExpression(String text, out Single& accu)`

<a id="t-tokenizer"></a>
### `Tokenizer` - class

- `public new Tokenizer(Regex tokenizer, String text, optional Boolean trim)`
- `public Int32 Count` (get)
- `public Tokenizer.Token Current` (get)
- `public Boolean EndReached` (get)
- `public Tokenizer.Token Last` (get)
- `public Tokenizer.Token Next` (get)
- `public String Text` (get)
- `public Tokenizer.Token Expect(String[] expect)`
- `public Tokenizer.Token Get(Int32 n)`
- `public IEnumerable<Tokenizer.Token> GetAll()`
- `public Boolean Is(String[] p)`
- `public Boolean IsOptional(String[] p)`
- `public Void Skip(optional Int32 count)`
- `public Tokenizer.Token Take(optional String startsWith, optional String endsWith, optional Boolean trimStartEnd)`
- `public Tokenizer.Token TakeString()`

<a id="t-parseexception"></a>
### `Tokenizer.ParseException` - class : Exception

- `public new Tokenizer.ParseException(String message, Tokenizer.Token token)`
- `public Tokenizer.Token Token` (get)

<a id="t-textposition"></a>
### `Tokenizer.TextPosition` - class

- `public new Tokenizer.TextPosition()`
- `public Int32 Column` (get/set)
- `public Int32 Line` (get/set)

<a id="t-token"></a>
### `Tokenizer.Token` - class

- `public new Tokenizer.Token()`
- `public Int32 Index` (get/set)
- `public Int32 Length` (get/set)
- `public Tokenizer.TextPosition Position` (get)
- `public String Source` (get/set)
- `public String Text` (get/set)
- `public Boolean Is(String[] p)`
- `public Void ThrowEndException()`
- `public Void ThrowParserException(String format)`
- `public virtual String ToString()`

---

[Back to the menu](../README.md)
