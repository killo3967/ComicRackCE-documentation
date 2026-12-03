[API menu](../README.md) | `cYo.Common`

# `cYo.Common.Text.FunctionParser`

- Types: 7 of 7 in the namespace

<a id="t-functionbase2"></a>
### `FunctionBase<TParam, TResult>` - abstract class (implements IFunction)

- `protected new FunctionBase<TParam, TResult>(String Name)`
- `protected Object[] Arguments` (get/set)
- `protected Func<TParam, TResult> Function` (get)
- `public String Name` (get)
- `public TParam Param` (get/set)
- `public Int32 ParameterCount` (get)
- `public Object Result` (get)
- `public String ResultAsText` (get)
- `protected virtual Boolean AreValid(Object[] args)`
- `protected virtual Void Initialize(Object[] args)`
- `protected virtual Void OnInitialized()`
- `protected virtual Void OnValidated()`
- `protected virtual Void RunFunction()`
- `public virtual Void SetParameters(Object[] args)`

<a id="t-functiondefinitionattribute"></a>
### `FunctionDefinitionAttribute` - class : Attribute

- `public new FunctionDefinitionAttribute(String name)`
- `public String Name` (get/set)

<a id="t-functionfactory"></a>
### `FunctionFactory` - class

- `public new FunctionFactory()`
- `public static FunctionFactory Functions` (get)
- `public IFunction CreateFunction(String name)`
- `public static Dictionary<String, Dictionary<String, String>> ExtractInfo(Dictionary<String, Type> functionTypes)`
- `public static Dictionary<String, Type> Register()`

<a id="t-functionparameter"></a>
### `FunctionParameter` - abstract class

- `protected new FunctionParameter(FunctionParameter original)`
- `protected new FunctionParameter()`
- `protected Type EqualityContract` (get)
- `public abstract FunctionParameter <Clone>$()`
- `public virtual Boolean Equals(Object obj)`
- `public virtual Boolean Equals(FunctionParameter other)`
- `public virtual Int32 GetHashCode()`
- `protected virtual Void OnEvalError(ParameterEventArgs e)`
- `protected virtual Boolean PrintMembers(StringBuilder builder)`
- `public virtual String ToString()`

<a id="t-functionparameterseval"></a>
### `FunctionParametersEval` - abstract class : FunctionParameter

- `protected new FunctionParametersEval(String Text)`
- `protected new FunctionParametersEval(FunctionParametersEval original)`
- `public Nullable<Boolean> BoolEval` (get)
- `public DateTime DateTimeEval` (get)
- `public Double DoubleEval` (get)
- `protected Type EqualityContract` (get)
- `public Object Eval` (get)
- `public Int32 IntEval` (get)
- `public String StringEval` (get)
- `public String Text` (get/set)
- `public abstract FunctionParameter <Clone>$()`
- `public Void Deconstruct(out String& Text)`
- `public virtual Boolean Equals(FunctionParameter other)`
- `public virtual Boolean Equals(FunctionParametersEval other)`
- `public virtual Boolean Equals(Object obj)`
- `public virtual Int32 GetHashCode()`
- `protected virtual Boolean PrintMembers(StringBuilder builder)`
- `public virtual String ToString()`

<a id="t-ifunction"></a>
### `IFunction` - interface

- `public String Name` (get)
- `public Object Result` (get)
- `public String ResultAsText` (get)
- `public abstract Void SetParameters(Object[] args)`

<a id="t-parametereventargs"></a>
### `ParameterEventArgs` - class

- `public new ParameterEventArgs(String message)`
- `public String Message` (get/set)

---

[Back to the menu](../README.md)
