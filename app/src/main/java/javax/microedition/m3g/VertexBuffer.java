package javax.microedition.m3g;

public class VertexBuffer extends Object3D {
    private VertexArray positions;
    private float posScale = 1f;
    private float[] posBias = new float[3];

    private VertexArray normals;
    private VertexArray colors;
    private int defaultColor = 0xFFFFFFFF;

    private final VertexArray[] texCoords = new VertexArray[4];
    private final float[] texScale = new float[]{1f, 1f, 1f, 1f};
    private final float[][] texBias = new float[4][3];

    public VertexBuffer() {}

    @Override
    protected Object3D createDuplicate() {
        VertexBuffer vb = new VertexBuffer();
        vb.positions = positions;
        vb.posScale = posScale;
        System.arraycopy(posBias, 0, vb.posBias, 0, 3);
        vb.normals = normals;
        vb.colors = colors;
        vb.defaultColor = defaultColor;
        System.arraycopy(texCoords, 0, vb.texCoords, 0, 4);
        System.arraycopy(texScale, 0, vb.texScale, 0, 4);
        for (int i = 0; i < 4; i++) System.arraycopy(texBias[i], 0, vb.texBias[i], 0, 3);
        return vb;
    }

    public void setPositions(VertexArray positions, float scale, float[] bias) {
        this.positions = positions;
        this.posScale = scale;
        if (bias != null) {
            System.arraycopy(bias, 0, posBias, 0, Math.min(3, bias.length));
        } else {
            posBias[0] = posBias[1] = posBias[2] = 0f;
        }
    }

    public VertexArray getPositions(float[] scaleBias) {
        if (scaleBias != null && scaleBias.length >= 4) {
            scaleBias[0] = posScale;
            scaleBias[1] = posBias[0];
            scaleBias[2] = posBias[1];
            scaleBias[3] = posBias[2];
        }
        return positions;
    }

    public void setNormals(VertexArray normals) { this.normals = normals; }
    public VertexArray getNormals() { return normals; }

    public void setColors(VertexArray colors) { this.colors = colors; }
    public VertexArray getColors() { return colors; }

    public void setDefaultColor(int argb) { this.defaultColor = argb; }
    public int getDefaultColor() { return defaultColor; }

    public void setTexCoords(int index, VertexArray texCoords, float scale, float[] bias) {
        this.texCoords[index] = texCoords;
        this.texScale[index] = scale;
        if (bias != null) {
            System.arraycopy(bias, 0, this.texBias[index], 0, Math.min(3, bias.length));
        } else {
            this.texBias[index][0] = this.texBias[index][1] = this.texBias[index][2] = 0f;
        }
    }

    public VertexArray getTexCoords(int index, float[] scaleBias) {
        if (scaleBias != null && scaleBias.length >= 4) {
            scaleBias[0] = texScale[index];
            scaleBias[1] = texBias[index][0];
            scaleBias[2] = texBias[index][1];
            scaleBias[3] = texBias[index][2];
        }
        return texCoords[index];
    }

    public int getVertexCount() {
        return positions != null ? positions.getVertexCount() : 0;
    }
}
