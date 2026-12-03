[API menu](../README.md) | `cYo.Common`

# `cYo.Common`

- Types: 6 of 6 in the namespace

<a id="t-bitutility"></a>
### `BitUtility` - static class

- `public static Int32 Clear(Int32 n, Int32 mask)`
- `public static T Clear(Enum n, T mask)`
- `public static Int32 CreateMask(Boolean[] flags)`
- `public static Int32 EndianSwap(Int32 x)`
- `public static Int64 EndianSwap(Int64 x)`
- `public static Int32 Flip(Int32 n, Int32 mask)`
- `public static T Flip(Enum n, T mask)`
- `public static Int32 GetBitCount(Int32 n)`
- `public static IEnumerable<Int32> GetBitValues(Int32 n, optional Boolean set)`
- `public static Int32 HiInt(Int64 x)`
- `public static Boolean IsNotSet(Enum n, T mask, optional Boolean all)`
- `public static Boolean IsNotSet(Int32 n, Int32 mask)`
- `public static Boolean IsSet(Int32 n, Int32 mask, Boolean all)`
- `public static Boolean IsSet(Int32 n, Int32 mask)`
- `public static Boolean IsSet(Enum n, T mask, optional Boolean all)`
- `public static Int32 LoInt(Int64 x)`
- `public static Int32 SetMask(Int32 n, Int32 mask, optional Boolean set)`
- `public static T SetMask(Enum n, T mask, optional Boolean set)`

<a id="t-cloneutility"></a>
### `CloneUtility` - static class

- `public static T Clone(ICloneable data)`
- `public static T Clone(T data)`
- `public static Void Swap(ref T& a, ref T& b)`

<a id="t-datetimeextensions"></a>
### `DateTimeExtensions` - static class

- `public static Int32 CompareTo(DateTime dt, DateTime value, Boolean ignoreTime)`
- `public static DateTime DateOnly(DateTime dt)`
- `public static Boolean IsDateOnly(DateTime dt)`
- `public static DateTime SafeToLocalTime(DateTime dt)`
- `public static String ToRelativeDateString(DateTime dt, DateTime toDate)`

<a id="t-rangef"></a>
### `RangeF` - struct : ValueType

- `public new RangeF(optional Single start, optional Single length)`
- `public Single End` (get)
- `public Boolean IsEmpty` (get)
- `public static RangeF Empty` readonly (field)
- `public Single Length` (field)
- `public Single Start` (field)
- `public static IEnumerable<Single> ToEnumerable(Single from, Single to, optional Single step)`

<a id="t-stringpair"></a>
### `StringPair` - class : ValuePair<String, String>

- `public new StringPair()`
- `public new StringPair(String key, String value)`

<a id="t-valuepair2"></a>
### `ValuePair<K, T>` - class

- `public new ValuePair<K, T>()`
- `public new ValuePair<K, T>(K key, T value)`
- `public K Key` (get/set)
- `public T Value` (get/set)

---

[Back to the menu](../README.md)
