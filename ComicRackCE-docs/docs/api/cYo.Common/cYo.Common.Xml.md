[API menu](../README.md) | `cYo.Common`

# `cYo.Common.Xml`

- Types: 2 of 2 in the namespace

<a id="t-ixmldeserialized"></a>
### `IXmlDeserialized` - interface

- `public abstract Void SerializationCompleted()`

<a id="t-xmlutility"></a>
### `XmlUtility` - static class

- `public static T FromString(String text)`
- `public static Type[] GetExtraTypes(Type type)`
- `public static XmlSerializer GetSerializer(Type type)`
- `public static XmlSerializer GetSerializer()`
- `public static Object Load(Stream s, Type dataType, Boolean compressed)`
- `public static T Load(Stream s, Boolean compressed)`
- `public static T Load(String file)`
- `public static T Load(String file, Boolean compressed)`
- `public static Object Load(String file, Type dataType, Boolean compressed)`
- `public static Object Load(Type dataType, String text)`
- `public static T Load(Byte[] bytes)`
- `public static Object Load(Type dataType, Byte[] bytes)`
- `public static Void Store(String newFile, Object data)`
- `public static Byte[] Store(Object data, Boolean compressed)`
- `public static Void Store(Stream s, Object data, Boolean compressed)`
- `public static Void Store(String newFile, Object data, Boolean compressed)`
- `public static String ToString(Object data)`

---

[Back to the menu](../README.md)
