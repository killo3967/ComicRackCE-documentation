[API menu](../README.md) | `cYo.Common`

# `cYo.Common.Text.FunctionParser.Functions.Math`

- Types: 6 of 6 in the namespace

<a id="t-doublefunction"></a>
### `DoubleFunction` - class : FunctionBase<DoubleFunctionParameters, Double> (implements IFunction)

- `public new DoubleFunction(String name)`
- `protected Func<DoubleFunctionParameters, Double> Function` (get)

<a id="t-doublefunctionparameters"></a>
### `DoubleFunctionParameters` - class : FunctionParameter

- `public new DoubleFunctionParameters(String doubleInText)`
- `protected new DoubleFunctionParameters(DoubleFunctionParameters original)`
- `public String doubleInText` (get/set)
- `protected Type EqualityContract` (get)
- `public virtual FunctionParameter <Clone>$()`
- `public Void Deconstruct(out String& doubleInText)`
- `public virtual Boolean Equals(FunctionParameter other)`
- `public virtual Boolean Equals(DoubleFunctionParameters other)`
- `public virtual Boolean Equals(Object obj)`
- `public virtual Int32 GetHashCode()`
- `protected virtual Boolean PrintMembers(StringBuilder builder)`
- `public virtual String ToString()`

<a id="t-expressionfunction"></a>
### `ExpressionFunction` - class : FunctionBase<ExpressionFunctionParameters, String> (implements IFunction)

- `public new ExpressionFunction(String Name)`
- `protected Func<ExpressionFunctionParameters, String> Function` (get)

<a id="t-expressionfunctionparameters"></a>
### `ExpressionFunctionParameters` - class : FunctionParametersEval

- `public new ExpressionFunctionParameters(String value)`
- `protected new ExpressionFunctionParameters(ExpressionFunctionParameters original)`
- `protected Type EqualityContract` (get)
- `public String value` (get/set)
- `public virtual FunctionParameter <Clone>$()`
- `public Void Deconstruct(out String& value)`
- `public virtual Boolean Equals(FunctionParametersEval other)`
- `public virtual Boolean Equals(ExpressionFunctionParameters other)`
- `public virtual Boolean Equals(Object obj)`
- `public virtual Int32 GetHashCode()`
- `protected virtual Boolean PrintMembers(StringBuilder builder)`
- `public virtual String ToString()`

<a id="t-intfunction"></a>
### `IntFunction` - class : FunctionBase<IntFunctionParameters, Int32> (implements IFunction)

- `public new IntFunction(String name)`
- `protected Func<IntFunctionParameters, Int32> Function` (get)

<a id="t-intfunctionparameters"></a>
### `IntFunctionParameters` - class : FunctionParameter

- `public new IntFunctionParameters(String intInText)`
- `protected new IntFunctionParameters(IntFunctionParameters original)`
- `protected Type EqualityContract` (get)
- `public String intInText` (get/set)
- `public virtual FunctionParameter <Clone>$()`
- `public Void Deconstruct(out String& intInText)`
- `public virtual Boolean Equals(FunctionParameter other)`
- `public virtual Boolean Equals(IntFunctionParameters other)`
- `public virtual Boolean Equals(Object obj)`
- `public virtual Int32 GetHashCode()`
- `protected virtual Boolean PrintMembers(StringBuilder builder)`
- `public virtual String ToString()`

---

[Back to the menu](../README.md)
