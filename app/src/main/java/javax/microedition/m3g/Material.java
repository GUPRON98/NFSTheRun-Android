package javax.microedition.m3g;

public class Material extends Object3D {
    public static final int AMBIENT = 1024;
    public static final int DIFFUSE = 2048;
    public static final int EMISSIVE = 4096;
    public static final int SPECULAR = 8192;

    private int ambientColor = 0x00333333;
    private int diffuseColor = 0xFFCCCCCC;
    private int emissiveColor = 0x00000000;
    private int specularColor = 0x00000000;
    private float shininess = 0f;
    private boolean vertexColorTracking = false;

    public Material() {}

    @Override
    protected Object3D createDuplicate() {
        Material m = new Material();
        m.ambientColor = ambientColor;
        m.diffuseColor = diffuseColor;
        m.emissiveColor = emissiveColor;
        m.specularColor = specularColor;
        m.shininess = shininess;
        m.vertexColorTracking = vertexColorTracking;
        return m;
    }

    public void setColor(int target, int argb) {
        if ((target & AMBIENT) != 0) ambientColor = argb & 0x00FFFFFF;
        if ((target & DIFFUSE) != 0) diffuseColor = argb;
        if ((target & EMISSIVE) != 0) emissiveColor = argb & 0x00FFFFFF;
        if ((target & SPECULAR) != 0) specularColor = argb & 0x00FFFFFF;
    }

    public int getColor(int target) {
        switch (target) {
            case AMBIENT: return ambientColor;
            case DIFFUSE: return diffuseColor;
            case EMISSIVE: return emissiveColor;
            case SPECULAR: return specularColor;
            default: throw new IllegalArgumentException();
        }
    }

    public void setShininess(float shininess) { this.shininess = shininess; }
    public float getShininess() { return shininess; }

    public void setVertexColorTrackingEnable(boolean enable) { this.vertexColorTracking = enable; }
    public boolean isVertexColorTrackingEnabled() { return vertexColorTracking; }
}
