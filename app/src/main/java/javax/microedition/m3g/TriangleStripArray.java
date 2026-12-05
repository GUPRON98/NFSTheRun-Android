package javax.microedition.m3g;

public class TriangleStripArray extends IndexBuffer {
    private final int[] stripIndices;
    private final int[] stripLengths;

    public TriangleStripArray(int firstIndex, int[] stripLengths) {
        this.stripLengths = stripLengths.clone();
        int total = 0;
        for (int len : stripLengths) total += len;
        this.stripIndices = new int[total];
        for (int i = 0; i < total; i++) stripIndices[i] = firstIndex + i;
    }

    public TriangleStripArray(int[] indices, int[] stripLengths) {
        this.stripLengths = stripLengths.clone();
        this.stripIndices = indices.clone();
    }

    @Override
    protected Object3D createDuplicate() {
        return new TriangleStripArray(stripIndices, stripLengths);
    }

    @Override
    public int getIndexCount() {
        int count = 0;
        for (int len : stripLengths) {
            if (len >= 3) count += (len - 2) * 3;
        }
        return count;
    }

    @Override
    public void getIndices(int[] indices) {
        int dst = 0;
        int src = 0;
        for (int len : stripLengths) {
            for (int i = 0; i < len - 2; i++) {
                int i0 = stripIndices[src + i];
                int i1 = stripIndices[src + i + 1];
                int i2 = stripIndices[src + i + 2];
                if ((i & 1) == 0) {
                    indices[dst++] = i0;
                    indices[dst++] = i1;
                    indices[dst++] = i2;
                } else {
                    indices[dst++] = i1;
                    indices[dst++] = i0;
                    indices[dst++] = i2;
                }
            }
            src += len;
        }
    }

    public int[] getStripIndices() { return stripIndices; }
    public int[] getStripLengths() { return stripLengths; }
}
