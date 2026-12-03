[API menu](../README.md) | `cYo.Common`

# `cYo.Common.Mathematics`

- Types: 14 of 14 in the namespace

<a id="t-ludecomposition"></a>
### `LuDecomposition` - class

- `public new LuDecomposition(Matrix A)`
- `public Double Determinant` (get)
- `public Boolean IsNonsingular` (get)
- `public Matrix LowerTriangularFactor` (get)
- `public Matrix UpperTriangularFactor` (get)
- `public Double[] CreatePivotPermutationVector()`
- `public Matrix Solve(Matrix B)`

<a id="t-matrix"></a>
### `Matrix` - class

- `public new Matrix(Int32 rows, Int32 columns)`
- `public new Matrix(Int32 rows, Int32 columns, Double value)`
- `public new Matrix(Double[][] data)`
- `public Int32 Columns` (get)
- `public Double Determinant` (get)
- `public Double FrobeniusNorm` (get)
- `public Double InfinityNorm` (get)
- `public Matrix Inverse` (get)
- `public Boolean IsSquare` (get)
- `public Boolean IsSymmetric` (get)
- `public Double Item` (get/set)
- `public Double Norm1` (get)
- `public Int32 Rows` (get)
- `public Double Trace` (get)
- `public static Matrix Add(Matrix a, Matrix b)`
- `public Matrix Clone()`
- `public static Matrix Diagonal(Int32 rows, Int32 columns, Double value)`
- `public static Matrix Multiply(Matrix a, Matrix b)`
- `public static Matrix Multiply(Matrix a, Double s)`
- `public static Matrix Negate(Matrix a)`
- `public static Matrix Random(Int32 rows, Int32 columns)`
- `public Matrix Solve(Matrix rhs)`
- `public Matrix Submatrix(Int32 i0, Int32 i1, Int32[] c)`
- `public Matrix Submatrix(Int32[] r, Int32[] c)`
- `public Matrix Submatrix(Int32[] r, Int32 j0, Int32 j1)`
- `public Matrix Submatrix(Int32 i0, Int32 i1, Int32 j0, Int32 j1)`
- `public static Matrix Subtract(Matrix a, Matrix b)`
- `public virtual String ToString()`
- `public String ToString(IFormatProvider provider)`
- `public Matrix Transpose()`

<a id="t-matrix3"></a>
### `Matrix3` - struct : ValueType

- `public new Matrix3(Single a1, Single a2, Single a3, Single b1, Single b2, Single b3, Single c1, Single c2, Single c3)`
- `public new Matrix3(Vector3 A, Vector3 B, Vector3 C)`
- `public Vector3 Column1` (get/set)
- `public Vector3 Column2` (get/set)
- `public Vector3 Column3` (get/set)
- `public static Matrix3 Identity` (get)
- `public Single Item` (get/set)
- `public Single Item` (get/set)
- `public Vector3 LookAtVector` (get/set)
- `public Quaternion Quaternion` (get)
- `public Vector3 RightVector` (get/set)
- `public Vector3 UpVector` (get/set)
- `public static Matrix3 Zero` (get)
- `public Single A1` (field)
- `public Single A2` (field)
- `public Single A3` (field)
- `public Single B1` (field)
- `public Single B2` (field)
- `public Single B3` (field)
- `public Single C1` (field)
- `public Single C2` (field)
- `public Single C3` (field)
- `public Single Det()`
- `public virtual Boolean Equals(Object obj)`
- `public virtual Int32 GetHashCode()`
- `public static Matrix3 LookAt(Vector3 eye, Vector3 at, Vector3 up)`
- `public static Matrix3 Rotation(Vector3 vec, Single angle)`
- `public static Matrix3 Rotation(Single alpha, Single beta, Single gamma)`
- `public static Matrix3 RotationX(Single alpha)`
- `public static Matrix3 RotationY(Single alpha)`
- `public static Matrix3 RotationZ(Single alpha)`
- `public static Matrix3 Scaling(Vector3 vec)`
- `public static Matrix3 Scaling(Single value)`
- `public static Matrix3 Slerp(Matrix3 a, Matrix3 b, Single time)`
- `public static Matrix3 Transpose(Matrix3 matrix)`

<a id="t-matrix4"></a>
### `Matrix4` - struct : ValueType

- `public new Matrix4(Single a1, Single a2, Single a3, Single a4, Single b1, Single b2, Single b3, Single b4, Single c1, Single c2, Single c3, Single c4, Single d1, Single d2, Single d3, Single d4)`
- `public new Matrix4(Vector3 A, Vector3 B, Vector3 C, Vector3 D)`
- `public new Matrix4(Matrix3 rot, Vector3 trans)`
- `public Vector4 Column1` (get/set)
- `public Vector4 Column2` (get/set)
- `public Vector4 Column3` (get/set)
- `public Vector4 Column4` (get/set)
- `public static Matrix4 Identity` (get)
- `public Single Item` (get/set)
- `public Single Item` (get/set)
- `public Vector3 LookAtVector` (get/set)
- `public Quaternion Quaternion` (get)
- `public Vector3 RightVector` (get/set)
- `public Matrix3 RotationMatrix` (get/set)
- `public Vector3 TranslationVector` (get/set)
- `public Vector3 UpVector` (get/set)
- `public static Matrix4 Zero` (get)
- `public Single A1` (field)
- `public Single A2` (field)
- `public Single A3` (field)
- `public Single A4` (field)
- `public Single B1` (field)
- `public Single B2` (field)
- `public Single B3` (field)
- `public Single B4` (field)
- `public Single C1` (field)
- `public Single C2` (field)
- `public Single C3` (field)
- `public Single C4` (field)
- `public Single D1` (field)
- `public Single D2` (field)
- `public Single D3` (field)
- `public Single D4` (field)
- `public static Matrix4 Adjoint(Matrix4 source)`
- `public static Void Decompose(Matrix4 mat, out Vector3& translation, out Vector3& scaling, out Matrix4& rotation)`
- `public Single Det()`
- `public virtual Boolean Equals(Object obj)`
- `public static Matrix4[] From(Byte[] data, Int32 offset, Int32 count)`
- `public static Matrix4 From(Single[] values)`
- `public static Matrix4 From(Matrix3 m)`
- `public static Matrix4 From(Byte[] bytes, Int32 offset)`
- `public static Matrix4 From(Byte[] bytes)`
- `public virtual Int32 GetHashCode()`
- `public static Matrix4 Invert(Matrix4 m)`
- `public static Matrix4 LookAt(Vector3 eye, Vector3 at, Vector3 up)`
- `public static Matrix3 Minor(Matrix4 source, Int32 column, Int32 row)`
- `public static Matrix4 Orthogonal(Single w, Single h, Single near, Single far)`
- `public static Matrix4 Perspective(Single width, Single height, Single near, Single far)`
- `public static Matrix4 PerspectiveFOV(Single fovY, Single ratio, Single near, Single far)`
- `public static Matrix4 PerspectiveFOVInfinity(Single fovY, Single ratio, Single near)`
- `public static Matrix4 PerspectiveInfinity(Single width, Single height, Single near)`
- `public static Matrix4 Rotation(Vector3 vec, Single angle)`
- `public static Matrix4 Rotation(Single alpha, Single beta, Single gamma)`
- `public static Matrix4 RotationX(Single alpha)`
- `public static Matrix4 RotationY(Single alpha)`
- `public static Matrix4 RotationZ(Single alpha)`
- `public static Matrix4 Scaling(Single value)`
- `public static Matrix4 Scaling(Vector3 vec)`
- `public static Matrix4 Slerp(Matrix4 a, Matrix4 b, Single time)`
- `public static Matrix4 Squad(Matrix4 pre, Matrix4 a, Matrix4 b, Matrix4 post, Single time)`
- `public Void Translate(Vector3 vec)`
- `public Void Translate(Single x, Single y, Single z)`
- `public static Matrix4 Translation(Single x, Single y, Single z)`
- `public static Matrix4 Translation(Vector3 vec)`
- `public static Matrix4 Transpose(Matrix4 matrix)`

<a id="t-numeric"></a>
### `Numeric` - static class

- `public static Double DoubleEpsilon` (field)
- `public static Single FloatEpsilon` (field)
- `public static Single PI` (field)
- `public static Single Abs(Single value)`
- `public static Single Acos(Single number)`
- `public static Int32 BinaryHash(Boolean[] flags)`
- `public static Int32 Clamp(Int32 value, Int32 min, Int32 max)`
- `public static Size Clamp(Size value, Size min, Size max)`
- `public static Single Clamp(Single value, Single min, Single max)`
- `public static Double Clamp(Double value, Double min, Double max)`
- `public static Int32 Clamp(Int32 value, Int32 min, Int32 max, Int32 minValue, optional Int32 maxValue)`
- `public static Boolean CompareTo(Single f, Single t, Single limit)`
- `public static Boolean CompareTo(Size f, Size t, Int32 limit)`
- `public static Boolean CompareTo(Int32 f, Int32 t, Int32 limit)`
- `public static Single Cos(Single angle)`
- `public static Single Cot(Single angle)`
- `public static Single DegToRad(Single angle)`
- `public static Double DegToRad(Double angle)`
- `public static Boolean Equals(Single a, Single b)`
- `public static Boolean Equals(Double a, Double b)`
- `public static Single Exp(Double power)`
- `public static Int32 HighestBit(Int32 n)`
- `public static Boolean InRange(Int32 n, Int32 min, Int32 count)`
- `public static Single InvSqrt(Single x)`
- `public static Single Log(Double a, Double newBase)`
- `public static Single Log(Double a)`
- `public static Single Log10(Double a)`
- `public static Single Max(Single[] n)`
- `public static Single Min(Single[] n)`
- `public static Single Pow(Double a, Double power)`
- `public static Double RadToDeg(Double angle)`
- `public static Single RadToDeg(Single angle)`
- `public static Int32 Rollover(Int32 n, Int32 count, Int32 add)`
- `public static Int32 Select(Int32 n, Int32[] values, Boolean wrap)`
- `public static Single Select(Single n, Single[] values, Boolean wrap)`
- `public static Single Sin(Single angle)`
- `public static Single Sqrt(Single value)`

<a id="t-qrdecomposition"></a>
### `QrDecomposition` - class

- `public new QrDecomposition(Matrix A)`
- `public Boolean IsFullRank` (get)
- `public Matrix OrthogonalFactor` (get)
- `public Matrix UpperTriangularFactor` (get)
- `public Matrix Solve(Matrix rightHandSideMatrix)`

<a id="t-quaternion"></a>
### `Quaternion` - struct : ValueType

- `public new Quaternion(Single x, Single y, Single z, Single w)`
- `public Matrix3 Matrix` (get)
- `public Matrix4 Matrix4` (get)
- `public Single W` (get/set)
- `public Single X` (get/set)
- `public Single Y` (get/set)
- `public Single Z` (get/set)
- `public static Quaternion Zero` (get)
- `public static Quaternion Conjugate(Quaternion q)`
- `public Single Dot(Quaternion b)`
- `public virtual Boolean Equals(Object obj)`
- `public static Quaternion Exp(Quaternion q)`
- `public virtual Int32 GetHashCode()`
- `public static Quaternion Inverse(Quaternion q)`
- `public static Single Length(Quaternion q)`
- `public static Quaternion Lerp(Quaternion a, Quaternion b, Single t)`
- `public static Quaternion Log(Quaternion q)`
- `public static Single Norm(Quaternion q)`
- `public static Quaternion Normalize(Quaternion q)`
- `public static Quaternion SimpleSquad(Quaternion prev, Quaternion a, Quaternion b, Quaternion post, Single t)`
- `public static Quaternion Slerp(Quaternion a, Quaternion b, Single t)`
- `public static Quaternion Spline(Quaternion pre, Quaternion q, Quaternion post)`
- `public static Quaternion Squad(Quaternion a, Quaternion b, Quaternion ta, Quaternion tb, Single t)`

<a id="t-trigonometry"></a>
### `Trigonometry` - static class

_No declared members._

<a id="t-vector2"></a>
### `Vector2` - struct : ValueType

- `public new Vector2(Single x, Single y)`
- `public Single Item` (get/set)
- `public static Vector2 One` (get)
- `public Single X` (get/set)
- `public Single Y` (get/set)
- `public static Vector2 Zero` (get)
- `public static Vector2 DivideElements(Vector2 a, Vector2 b)`
- `public static Single Dot(Vector2 a, Vector2 b)`
- `public virtual Boolean Equals(Object obj)`
- `public static Vector2 From(Byte[] bytes, Int32 offset)`
- `public static Vector2 From(Byte[] bytes)`
- `public static Vector2 FromArray(Single[] vec)`
- `public virtual Int32 GetHashCode()`
- `public Single Length()`
- `public Single LengthSquared()`
- `public static Vector2 Lerp(Vector2 a, Vector2 b, Single time)`
- `public static Vector2 Max(Vector2 a, Vector2 b)`
- `public static Vector2 MultiplyElements(Vector2 a, Vector2 b)`
- `public Void Normalize()`
- `public static Vector2 Ortho(Vector2 a)`
- `public static Vector2 Rotate(Vector2 vec, Single angle)`
- `public virtual String ToString()`
- `public Vector3 ToVector3()`
- `public static Vector2 Unit(Vector2 a)`

<a id="t-vector2converter"></a>
### `Vector2Converter` - class : ExpandableObjectConverter

- `public new Vector2Converter()`
- `public virtual Boolean CanConvertFrom(ITypeDescriptorContext context, Type sourceType)`
- `public virtual Object ConvertFrom(ITypeDescriptorContext context, CultureInfo culture, Object value)`
- `public virtual Object ConvertTo(ITypeDescriptorContext context, CultureInfo culture, Object value, Type destinationType)`

<a id="t-vector3"></a>
### `Vector3` - struct : ValueType

- `public new Vector3(Single x, Single y, Single z)`
- `public new Vector3(Vector2 vec2)`
- `public new Vector3(Vector2 vec2, Single z)`
- `public Single Item` (get/set)
- `public static Vector3 LookAt` (get)
- `public static Vector3 Right` (get)
- `public static Vector3 Up` (get)
- `public Vector2 Vector2` (get)
- `public Vector4 Vector4` (get)
- `public Single X` (get/set)
- `public Single Y` (get/set)
- `public Single Z` (get/set)
- `public static Vector3 Zero` (get)
- `public Void Add(Vector3 a)`
- `public Void AddSkinned(Vector3 sourceVec, ref Matrix4& joint, Single weight)`
- `public Void AddWeighted(Vector3 a, Single scalar)`
- `public static Boolean AllLess(Vector3 a, Vector3 b)`
- `public static Boolean AllLessOrEqual(Vector3 a, Vector3 b)`
- `public static Vector3 Cross(Vector3 a, Vector3 b)`
- `public static Vector3 CrossUnit(Vector3 a, Vector3 b)`
- `public static Single Dot(Vector3 a, Vector3 b)`
- `public virtual Boolean Equals(Object obj)`
- `public static Vector3 From(Byte[] bytes)`
- `public static Vector3 From(Byte[] bytes, Int32 offset)`
- `public static Vector3 FromArray(Single[] vec)`
- `public virtual Int32 GetHashCode()`
- `public Single Length()`
- `public Single LengthSquared()`
- `public static Vector3 Lerp(Vector3 a, Vector3 b, Single time)`
- `public Void Mul(ref Matrix4& m)`
- `public Void Mul(Single scalar)`
- `public Void Normalize()`
- `public static Boolean OneLess(Vector3 a, Vector3 b)`
- `public static Boolean OneLessOrEqual(Vector3 a, Vector3 b)`
- `public static Vector3 Scale(Vector3 a, Vector3 b)`
- `public Void SetZero()`
- `public virtual String ToString()`
- `public static Vector3 Unit(Vector3 a)`

<a id="t-vector3converter"></a>
### `Vector3Converter` - class : ExpandableObjectConverter

- `public new Vector3Converter()`
- `public virtual Boolean CanConvertFrom(ITypeDescriptorContext context, Type sourceType)`
- `public virtual Object ConvertFrom(ITypeDescriptorContext context, CultureInfo culture, Object value)`
- `public virtual Object ConvertTo(ITypeDescriptorContext context, CultureInfo culture, Object value, Type destinationType)`

<a id="t-vector4"></a>
### `Vector4` - struct : ValueType

- `public new Vector4(Single x, Single y, Single z, Single w)`
- `public new Vector4(Vector3 vec)`
- `public new Vector4(Vector3 vec, Single w)`
- `public Single Item` (get/set)
- `public Vector3 Vector3` (get)
- `public Single W` (get/set)
- `public Single X` (get/set)
- `public Single Y` (get/set)
- `public Single Z` (get/set)
- `public static Vector4 Zero` (get)
- `public static Single Dot(Vector4 a, Vector4 b)`
- `public virtual Boolean Equals(Object obj)`
- `public virtual Int32 GetHashCode()`
- `public Single Length()`
- `public Single LengthSquared()`
- `public static Vector4 Lerp(Vector4 a, Vector4 b, Single time)`
- `public Void Normalize()`
- `public virtual String ToString()`
- `public static Vector4 Unit(Vector4 a)`

<a id="t-vector4converter"></a>
### `Vector4Converter` - class : ExpandableObjectConverter

- `public new Vector4Converter()`
- `public virtual Boolean CanConvertFrom(ITypeDescriptorContext context, Type sourceType)`
- `public virtual Object ConvertFrom(ITypeDescriptorContext context, CultureInfo culture, Object value)`
- `public virtual Object ConvertTo(ITypeDescriptorContext context, CultureInfo culture, Object value, Type destinationType)`

---

[Back to the menu](../README.md)
