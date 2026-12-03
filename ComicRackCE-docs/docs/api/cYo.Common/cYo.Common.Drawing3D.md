[API menu](../README.md) | `cYo.Common`

# `cYo.Common.Drawing3D`

- Types: 13 of 13 in the namespace

<a id="t-bitmapframebuffer"></a>
### `BitmapFrameBuffer` - class : DisposableObject (implements IFrameBuffer, ITexture)

- `public new BitmapFrameBuffer(Bitmap bitmap, Rectangle clip)`
- `public new BitmapFrameBuffer(Bitmap bitmap)`
- `public Size Size` (get)
- `protected virtual Void Dispose(Boolean disposing)`
- `public virtual Color GetColor(Int32 x, Int32 y)`
- `public virtual Void SetColor(Int32 x, Int32 y, Color color)`

<a id="t-colorizetexture"></a>
### `ColorizeTexture` - class (implements ITexture)

- `public new ColorizeTexture(ITexture texture, Color color)`
- `public Size Size` (get)
- `public virtual Color GetColor(Int32 x, Int32 y)`
- `public virtual Void SetColor(Int32 x, Int32 y, Color color)`

<a id="t-colortexture"></a>
### `ColorTexture` - class (implements ITexture)

- `public new ColorTexture()`
- `public new ColorTexture(Color color)`
- `public Size Size` (get)
- `public virtual Color GetColor(Int32 x, Int32 y)`
- `public virtual Void SetColor(Int32 x, Int32 y, Color color)`

<a id="t-cyogl"></a>
### `CyoGl` - class

- `public new CyoGl()`
- `public ColorF AmbientLight` (get/set)
- `public Boolean BacksideCulling` (get/set)
- `public IFrameBuffer FrameBuffer` (get/set)
- `public List<Light> Lights` (get)
- `public Matrix4 ModelView` (get/set)
- `public Matrix4 Projection` (get/set)
- `public ShadingModel ShadingModel` (get/set)
- `public ITexture Texture` (get/set)
- `public RectangleF Viewport` (get/set)
- `public Boolean Wireless` (get/set)
- `public Void DrawQuad(Vertex p1, Vertex p2, Vertex p3, Vertex p4)`
- `public Void DrawQuad(Vertex[] v)`
- `public Void DrawTriangle(Vertex p1, Vertex p2, Vertex p3)`
- `public Vector4 GetPlaneVector(Vector3 v1, Vector3 v2, Vector3 v3)`
- `public Matrix4 GetShadowMatrix(Vector4 plane, Vector4 lightPosition)`
- `public Vector3 GetSurfaceNormal(Vector3 p1, Vector3 p2, Vector3 p3, Matrix4 matrix)`
- `public RectangleF GetViewportExtent(IEnumerable<Vertex> vertices)`
- `public RectangleF GetViewportExtent(IEnumerable<Vertex> vertices, Boolean toFrameBuffer)`
- `public Boolean IsBackside(Vertex p1, Vertex p2, Vertex p3)`
- `public Void PopMatrix()`
- `public Vertex Project(Vertex p, Boolean toFramebuffer)`
- `public Vertex Project(Vertex v)`
- `public Void PushMatrix()`
- `public static Bitmap RotateBitmap(Bitmap bitmap, Size size, Single distance, Vector3 rot, Boolean trim)`
- `public static Bitmap RotateBitmap(Bitmap bitmap, Size size, Single distance, Vector3 rot, Boolean trim, Boolean filter)`
- `public static Bitmap RotateBitmap(Bitmap bitmap, Size size, Single distance, Single rx, Single ry, Single rz, Boolean trim, Boolean filter)`

<a id="t-iframebuffer"></a>
### `IFrameBuffer` - interface (implements ITexture)

_No declared members._

<a id="t-itexture"></a>
### `ITexture` - interface

- `public Size Size` (get)
- `public abstract Color GetColor(Int32 x, Int32 y)`
- `public abstract Void SetColor(Int32 x, Int32 y, Color color)`

<a id="t-light"></a>
### `Light` - class

- `public new Light()`
- `public ColorF DiffuseColor` (get/set)
- `public Single DiffusePower` (get/set)
- `public Vector3 Direction` (get/set)
- `public Boolean DistanceFallOff` (get/set)
- `public Boolean Enabled` (get/set)
- `public LightType LightType` (get/set)
- `public Vector3 Position` (get/set)
- `public ColorF SpecularColor` (get/set)
- `public Single SpecularHardness` (get/set)
- `public Single SpecularPower` (get/set)
- `public static LightingResult CalclatePointLight(Light light, Vector3 position, Vector3 viewDirection, Vector3 surfaceNormal)`
- `public ColorF Calculate(Vector3 position, Vector3 viewDirection, Vector3 surfaceNormal)`
- `public static LightingResult CalculateDirectionalLight(Light light, Vector3 lightDirection, Single lightDistance, Vector3 viewDirection, Vector3 surfaceNormal)`

<a id="t-lightingresult"></a>
### `LightingResult` - struct : ValueType

- `public ColorF Diffuse` (field)
- `public ColorF Specular` (field)

<a id="t-lighttype"></a>
### `LightType` - enum

**Values** (2):

- Point, Directional

<a id="t-rasterizer"></a>
### `Rasterizer` - static class

- `public static Void RasterizeLine(IFrameBuffer fb, Vertex v1, Vertex v2)`
- `public static Void RasterizeQuad(IFrameBuffer fb, Vertex v1, Vertex v2, Vertex v3, Vertex v4, ITexture texture)`
- `public static Void RasterizeTriangle(IFrameBuffer fb, Vertex v1, Vertex v2, Vertex v3, ITexture texture)`

<a id="t-shadingmodel"></a>
### `ShadingModel` - enum

**Values** (2):

- Flat, Gourard

<a id="t-textureextensions"></a>
### `TextureExtensions` - static class

- `public static Void SetColor(IFrameBuffer fb, Point pt, Color color)`

<a id="t-vertex"></a>
### `Vertex` - class

- `public new Vertex(Single x, Single y, Single z, Single u, Single v, Single r, Single g, Single b, Single a)`
- `public new Vertex(Single x, Single y, Single z, ColorF color)`
- `public new Vertex(Single x, Single y, Single z, Single u, Single v)`
- `public new Vertex(Single x, Single y, Single z)`
- `public new Vertex(Vertex v)`
- `public Single A` (field)
- `public Single B` (field)
- `public Single G` (field)
- `public Single R` (field)
- `public Single U` (field)
- `public Single V` (field)
- `public Single X` (field)
- `public Single Y` (field)
- `public Single Z` (field)
- `public virtual Boolean Equals(Object obj)`
- `public virtual Int32 GetHashCode()`
- `public Void SetColor(ColorF color)`
- `public ColorF ToColor()`

---

[Back to the menu](../README.md)
