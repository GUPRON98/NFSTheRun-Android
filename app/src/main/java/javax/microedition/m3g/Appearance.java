package javax.microedition.m3g;

public class Appearance extends Object3D {
    private int layer = 0;
    private CompositingMode compositingMode = null;
    private PolygonMode polygonMode = null;
    private Material material = null;
    private Fog fog = null;
    private final Texture2D[] textures = new Texture2D[4];

    public Appearance() {}

    @Override
    protected Object3D createDuplicate() {
        Appearance a = new Appearance();
        a.layer = layer;
        a.compositingMode = compositingMode;
        a.polygonMode = polygonMode;
        a.material = material;
        a.fog = fog;
        System.arraycopy(textures, 0, a.textures, 0, textures.length);
        return a;
    }

    public void setLayer(int layer) { this.layer = layer; }
    public int getLayer() { return layer; }

    public void setCompositingMode(CompositingMode cm) { this.compositingMode = cm; }
    public CompositingMode getCompositingMode() { return compositingMode; }

    public void setPolygonMode(PolygonMode pm) { this.polygonMode = pm; }
    public PolygonMode getPolygonMode() { return polygonMode; }

    public void setMaterial(Material m) { this.material = m; }
    public Material getMaterial() { return material; }

    public void setFog(Fog f) { this.fog = f; }
    public Fog getFog() { return fog; }

    public void setTexture(int index, Texture2D texture) {
        textures[index] = texture;
    }

    public Texture2D getTexture(int index) {
        return textures[index];
    }
}
