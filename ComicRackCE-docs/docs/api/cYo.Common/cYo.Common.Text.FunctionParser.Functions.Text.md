[API menu](../README.md) | `cYo.Common`

# `cYo.Common.Text.FunctionParser.Functions.Text`

- Types: 8 of 8 in the namespace

<a id="t-escapefunction"></a>
### `EscapeFunction` - class : FunctionBase<EscapeFunctionParameter, String> (implements IFunction)

- `public new EscapeFunction(String Name)`
- `protected Func<EscapeFunctionParameter, String> Function` (get)

<a id="t-escapefunctionparameter"></a>
### `EscapeFunctionParameter` - class : FunctionParameter

- `public new EscapeFunctionParameter(String Text)`
- `protected new EscapeFunctionParameter(EscapeFunctionParameter original)`
- `protected Type EqualityContract` (get)
- `public String Text` (get/set)
- `public virtual FunctionParameter <Clone>$()`
- `public Void Deconstruct(out String& Text)`
- `public virtual Boolean Equals(FunctionParameter other)`
- `public virtual Boolean Equals(EscapeFunctionParameter other)`
- `public virtual Boolean Equals(Object obj)`
- `public virtual Int32 GetHashCode()`
- `protected virtual Boolean PrintMembers(StringBuilder builder)`
- `public virtual String ToString()`

<a id="t-regexmatchfunction"></a>
### `RegexMatchFunction` - class : FunctionBase<RegexMatchFunctionParameters, Boolean> (implements IFunction)

- `public new RegexMatchFunction(String name)`
- `protected Func<RegexMatchFunctionParameters, Boolean> Function` (get)

<a id="t-regexmatchfunctionparameters"></a>
### `RegexMatchFunctionParameters` - class : FunctionParameter

- `public new RegexMatchFunctionParameters(String inputText, String pattern)`
- `protected new RegexMatchFunctionParameters(RegexMatchFunctionParameters original)`
- `protected Type EqualityContract` (get)
- `public String inputText` (get/set)
- `public String pattern` (get/set)
- `public virtual FunctionParameter <Clone>$()`
- `public Void Deconstruct(out String& inputText, out String& pattern)`
- `public virtual Boolean Equals(FunctionParameter other)`
- `public virtual Boolean Equals(RegexMatchFunctionParameters other)`
- `public virtual Boolean Equals(Object obj)`
- `public virtual Int32 GetHashCode()`
- `protected virtual Boolean PrintMembers(StringBuilder builder)`
- `public virtual String ToString()`

<a id="t-regexreplacefunction"></a>
### `RegexReplaceFunction` - class : FunctionBase<RegexReplaceFunctionParameters, String> (implements IFunction)

- `public new RegexReplaceFunction(String name)`
- `protected Func<RegexReplaceFunctionParameters, String> Function` (get)

<a id="t-regexreplacefunctionparameters"></a>
### `RegexReplaceFunctionParameters` - class : FunctionParameter

- `public new RegexReplaceFunctionParameters(String inputText, String pattern, String replacement)`
- `protected new RegexReplaceFunctionParameters(RegexReplaceFunctionParameters original)`
- `protected Type EqualityContract` (get)
- `public String inputText` (get/set)
- `public String pattern` (get/set)
- `public String replacement` (get/set)
- `public virtual FunctionParameter <Clone>$()`
- `public Void Deconstruct(out String& inputText, out String& pattern, out String& replacement)`
- `public virtual Boolean Equals(FunctionParameter other)`
- `public virtual Boolean Equals(RegexReplaceFunctionParameters other)`
- `public virtual Boolean Equals(Object obj)`
- `public virtual Int32 GetHashCode()`
- `protected virtual Boolean PrintMembers(StringBuilder builder)`
- `public virtual String ToString()`

<a id="t-substringfunction"></a>
### `SubStringFunction` - class : FunctionBase<SubStringFunctionParameters, String> (implements IFunction)

- `public new SubStringFunction(String name)`
- `protected Func<SubStringFunctionParameters, String> Function` (get)
- `protected virtual Boolean AreValid(Object[] args)`

<a id="t-substringfunctionparameters"></a>
### `SubStringFunctionParameters` - class : FunctionParameter

- `public new SubStringFunctionParameters(String text, Int32 startIndex, Int32 length)`
- `protected new SubStringFunctionParameters(SubStringFunctionParameters original)`
- `protected Type EqualityContract` (get)
- `public Int32 length` (get/set)
- `public Int32 startIndex` (get/set)
- `public String text` (get/set)
- `public virtual FunctionParameter <Clone>$()`
- `public Void Deconstruct(out String& text, out Int32& startIndex, out Int32& length)`
- `public virtual Boolean Equals(FunctionParameter other)`
- `public virtual Boolean Equals(SubStringFunctionParameters other)`
- `public virtual Boolean Equals(Object obj)`
- `public virtual Int32 GetHashCode()`
- `protected virtual Boolean PrintMembers(StringBuilder builder)`
- `public virtual String ToString()`

---

[Back to the menu](../README.md)
