package javax.microedition.m3g;

public class MorphingMesh extends Mesh {
    private VertexBuffer[] targets;
    private float[] weights;

    public MorphingMesh(VertexBuffer base, VertexBuffer[] targets, IndexBuffer[] submeshes, Appearance[] appearances) {
        super(base, submeshes, appearances);
        this.targets = targets != null ? targets.clone() : new VertexBuffer[0];
        this.weights = new float[this.targets.length];
    }

    public MorphingMesh(VertexBuffer base, VertexBuffer[] targets, IndexBuffer submesh, Appearance appearance) {
        super(base, submesh, appearance);
        this.targets = targets != null ? targets.clone() : new VertexBuffer[0];
        this.weights = new float[this.targets.length];
    }

    @Override
    protected Object3D createDuplicate() {
        MorphingMesh mm = new MorphingMesh(vertices, targets, submeshes, appearances);
        copyNodeTo(mm);
        System.arraycopy(weights, 0, mm.weights, 0, weights.length);
        return mm;
    }

    public int getMorphTargetCount() { return targets.length; }
    public VertexBuffer getMorphTarget(int index) { return targets[index]; }
    public void setWeights(float[] weights) { System.arraycopy(weights, 0, this.weights, 0, Math.min(weights.length, this.weights.length)); }
    public void getWeights(float[] weights) { System.arraycopy(this.weights, 0, weights, 0, Math.min(weights.length, this.weights.length)); }
}
