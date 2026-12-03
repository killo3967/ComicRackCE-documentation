[API menu](../README.md) | `cYo.Common`

# `cYo.Common.Reflection`

- Types: 5 of 5 in the namespace

<a id="t-assemblyinfo"></a>
### `AssemblyInfo` - static class

- `public static String GetCompanyName(Assembly ass)`
- `public static String GetProductName(Assembly ass)`

<a id="t-ducktyping"></a>
### `DuckTyping` - static class

- `public static T[] Implement(Object[] objects)`
- `public static T[] Implement(K[] objects)`
- `public static T Implement(K obj)`
- `public static T Implement(Object obj)`
- `public static Void PrepareDuckTypes(Type[] duckedTypes)`

<a id="t-propertycaller"></a>
### `PropertyCaller` - static class

- `public static IValueStore<Boolean> CreateFlagsValueStore(T data, String name, K mask)`
- `public static Func<T, K> CreateGetMethod(PropertyInfo pi)`
- `public static Func<T, K> CreateGetMethod(String name)`
- `public static Action<T, K> CreateSetMethod(PropertyInfo pi)`
- `public static Action<T, K> CreateSetMethod(String name)`
- `public static IValueStore<K> CreateValueStore(T data, String name)`

<a id="t-reflectionextension"></a>
### `ReflectionExtension` - static class

- `public static Boolean Browsable(MemberInfo member, optional Boolean forced)`
- `public static String Category(MemberInfo member)`
- `public static T DefaultValue(MemberInfo member, optional T v)`
- `public static Object DefaultValue(MemberInfo member)`
- `public static String Description(MemberInfo member)`
- `public static String Description(Enum e)`
- `public static T GetAttribute(MemberInfo member, optional Boolean inherit)`
- `public static T GetAttribute(Type member, optional Boolean inherit)`
- `public static IEnumerable<T> GetAttributes(MemberInfo member, optional Boolean inherit)`
- `public static IEnumerable<T> GetAttributes(Type member, optional Boolean inherit)`
- `public static Boolean HasAttribute(MemberInfo member, optional Boolean inherit)`
- `public static Boolean HasDefaultValue(MemberInfo member)`
- `public static String Name(Enum e)`

<a id="t-resetvalueattribute"></a>
### `ResetValueAttribute` - class : Attribute

- `public new ResetValueAttribute(optional Int32 level)`
- `public Int32 Level` (get)
- `public static Void ResetProperties(Object data, optional Int32 level)`

---

[Back to the menu](../README.md)
