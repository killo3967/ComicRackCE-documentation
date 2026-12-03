[API menu](../README.md) | `cYo.Common`

# `cYo.Common.Text.FunctionParser.Functions.Boolean`

- Types: 4 of 4 in the namespace

<a id="t-iffunction"></a>
### `IfFunction` - class : FunctionBase<IfFunctionParameters, String> (implements IFunction)

- `public new IfFunction(String name)`
- `protected Func<IfFunctionParameters, String> Function` (get)

<a id="t-iffunctionparameters"></a>
### `IfFunctionParameters` - class : FunctionParametersEval

- `public new IfFunctionParameters(String condition, String ifTrue, String ifFalse)`
- `protected new IfFunctionParameters(IfFunctionParameters original)`
- `public String condition` (get/set)
- `protected Type EqualityContract` (get)
- `public String ifFalse` (get/set)
- `public String ifTrue` (get/set)
- `public virtual FunctionParameter <Clone>$()`
- `public Void Deconstruct(out String& condition, out String& ifTrue, out String& ifFalse)`
- `public virtual Boolean Equals(FunctionParametersEval other)`
- `public virtual Boolean Equals(IfFunctionParameters other)`
- `public virtual Boolean Equals(Object obj)`
- `public virtual Int32 GetHashCode()`
- `protected virtual Boolean PrintMembers(StringBuilder builder)`
- `public virtual String ToString()`

<a id="t-notfunction"></a>
### `NotFunction` - class : FunctionBase<NotFunctionParameter, Boolean> (implements IFunction)

- `public new NotFunction(String name)`
- `protected Func<NotFunctionParameter, Boolean> Function` (get)

<a id="t-notfunctionparameter"></a>
### `NotFunctionParameter` - class : FunctionParametersEval

- `public new NotFunctionParameter(String value)`
- `protected new NotFunctionParameter(NotFunctionParameter original)`
- `protected Type EqualityContract` (get)
- `public String value` (get/set)
- `public virtual FunctionParameter <Clone>$()`
- `public Void Deconstruct(out String& value)`
- `public virtual Boolean Equals(FunctionParametersEval other)`
- `public virtual Boolean Equals(NotFunctionParameter other)`
- `public virtual Boolean Equals(Object obj)`
- `public virtual Int32 GetHashCode()`
- `protected virtual Boolean PrintMembers(StringBuilder builder)`
- `public virtual String ToString()`

---

[Back to the menu](../README.md)
