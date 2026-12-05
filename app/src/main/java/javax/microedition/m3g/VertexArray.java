package javax.microedition.m3g;

public class VertexArray extends Object3D {
    private final int numVertices;
    private final int numComponents;
    private final int componentSize; // 1 = byte, 2 = short
    private byte[] byteData;
    private short[] shortData;

    public VertexArray(int numVertices, int numComponents, int componentSize) {
        this.numVertices = numVertices;
        this.numComponents = numComponents;
        this.componentSize = componentSize;
        if (componentSize == 1) {
            byteData = new byte[numVertices * numComponents];
        } else {
            shortData = new short[numVertices * numComponents];
        }
    }

    @Override
    protected Object3D createDuplicate() {
        VertexArray va = new VertexArray(numVertices, numComponents, componentSize);
        if (byteData != null) System.arraycopy(byteData, 0, va.byteData, 0, byteData.length);
        if (shortData != null) System.arraycopy(shortData, 0, va.shortData, 0, shortData.length);
        return va;
    }

    public void set(int firstVertex, int numVertices, byte[] values) {
        System.arraycopy(values, 0, byteData, firstVertex * numComponents, numVertices * numComponents);
    }

    public void set(int firstVertex, int numVertices, short[] values) {
        System.arraycopy(values, 0, shortData, firstVertex * numComponents, numVertices * numComponents);
    }

    public void get(int firstVertex, int numVertices, byte[] values) {
        System.arraycopy(byteData, firstVertex * numComponents, values, 0, numVertices * numComponents);
    }

    public void get(int firstVertex, int numVertices, short[] values) {
        System.arraycopy(shortData, firstVertex * numComponents, values, 0, numVertices * numComponents);
    }

    public int getVertexCount() { return numVertices; }
    public int getComponentCount() { return numComponents; }
    public int getComponentType() { return componentSize; }

    public void getVertexFloat(int index, float[] out) {
        int base = index * numComponents;
        if (componentSize == 1) {
            for (int c = 0; c < numComponents; c++) out[c] = byteData[base + c];
        } else {
            for (int c = 0; c < numComponents; c++) out[c] = shortData[base + c];
        }
    }

    public int getVertexUnsignedByte(int index, int comp) {
        int base = index * numComponents + comp;
        if (componentSize == 1) return byteData[base] & 0xFF;
        return shortData[base] & 0xFFFF;
    }
}
