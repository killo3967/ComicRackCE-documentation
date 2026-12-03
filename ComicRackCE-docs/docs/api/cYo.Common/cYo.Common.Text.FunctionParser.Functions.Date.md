[API menu](../README.md) | `cYo.Common`

# `cYo.Common.Text.FunctionParser.Functions.Date`

- Types: 8 of 8 in the namespace

<a id="t-dateformatfunction"></a>
### `DateFormatFunction` - class : FunctionBase<DateFunctionParameters, String> (implements IFunction)

- `public new DateFormatFunction(String name)`
- `protected Func<DateFunctionParameters, String> Function` (get)

<a id="t-datefunctionparameters"></a>
### `DateFunctionParameters` - class : FunctionParameter

- `public new DateFunctionParameters(String dateInText, String format)`
- `protected new DateFunctionParameters(DateFunctionParameters original)`
- `public String dateInText` (get/set)
- `protected Type EqualityContract` (get)
- `public String format` (get/set)
- `public virtual FunctionParameter <Clone>$()`
- `public Void Deconstruct(out String& dateInText, out String& format)`
- `public virtual Boolean Equals(FunctionParameter other)`
- `public virtual Boolean Equals(DateFunctionParameters other)`
- `public virtual Boolean Equals(Object obj)`
- `public virtual Int32 GetHashCode()`
- `protected virtual Boolean PrintMembers(StringBuilder builder)`
- `public virtual String ToString()`

<a id="t-dayfunction"></a>
### `DayFunction` - class : FunctionBase<DayFunctionParameters, String> (implements IFunction)

- `public new DayFunction(String name)`
- `protected Func<DayFunctionParameters, String> Function` (get)

<a id="t-dayfunctionparameters"></a>
### `DayFunctionParameters` - class : FunctionParameter

- `public new DayFunctionParameters(String dateInText)`
- `protected new DayFunctionParameters(DayFunctionParameters original)`
- `public String dateInText` (get/set)
- `protected Type EqualityContract` (get)
- `public virtual FunctionParameter <Clone>$()`
- `public Void Deconstruct(out String& dateInText)`
- `public virtual Boolean Equals(FunctionParameter other)`
- `public virtual Boolean Equals(DayFunctionParameters other)`
- `public virtual Boolean Equals(Object obj)`
- `public virtual Int32 GetHashCode()`
- `protected virtual Boolean PrintMembers(StringBuilder builder)`
- `public virtual String ToString()`

<a id="t-monthfunction"></a>
### `MonthFunction` - class : FunctionBase<MonthFunctionParameters, String> (implements IFunction)

- `public new MonthFunction(String name)`
- `protected Func<MonthFunctionParameters, String> Function` (get)

<a id="t-monthfunctionparameters"></a>
### `MonthFunctionParameters` - class : FunctionParameter

- `public new MonthFunctionParameters(String dateInText)`
- `protected new MonthFunctionParameters(MonthFunctionParameters original)`
- `public String dateInText` (get/set)
- `protected Type EqualityContract` (get)
- `public virtual FunctionParameter <Clone>$()`
- `public Void Deconstruct(out String& dateInText)`
- `public virtual Boolean Equals(FunctionParameter other)`
- `public virtual Boolean Equals(MonthFunctionParameters other)`
- `public virtual Boolean Equals(Object obj)`
- `public virtual Int32 GetHashCode()`
- `protected virtual Boolean PrintMembers(StringBuilder builder)`
- `public virtual String ToString()`

<a id="t-yearfunction"></a>
### `YearFunction` - class : FunctionBase<YearFunctionParameters, String> (implements IFunction)

- `public new YearFunction(String name)`
- `protected Func<YearFunctionParameters, String> Function` (get)

<a id="t-yearfunctionparameters"></a>
### `YearFunctionParameters` - class : FunctionParameter

- `public new YearFunctionParameters(String dateInText)`
- `protected new YearFunctionParameters(YearFunctionParameters original)`
- `public String dateInText` (get/set)
- `protected Type EqualityContract` (get)
- `public virtual FunctionParameter <Clone>$()`
- `public Void Deconstruct(out String& dateInText)`
- `public virtual Boolean Equals(FunctionParameter other)`
- `public virtual Boolean Equals(YearFunctionParameters other)`
- `public virtual Boolean Equals(Object obj)`
- `public virtual Int32 GetHashCode()`
- `protected virtual Boolean PrintMembers(StringBuilder builder)`
- `public virtual String ToString()`

---

[Back to the menu](../README.md)
