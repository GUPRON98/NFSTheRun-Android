package javax.microedition.m3g;

public class SkinnedMesh extends Mesh {
    private Group skeleton;

    public SkinnedMesh(VertexBuffer vertices, IndexBuffer[] submeshes, Appearance[] appearances, Group skeleton) {
        super(vertices, submeshes, appearances);
        this.skeleton = skeleton;
        if (skeleton != null) skeleton.parent = this;
    }

    public SkinnedMesh(VertexBuffer vertices, IndexBuffer submesh, Appearance appearance, Group skeleton) {
        super(vertices, submesh, appearance);
        this.skeleton = skeleton;
        if (skeleton != null) skeleton.parent = this;
    }

    @Override
    protected Object3D createDuplicate() {
        Group skelCopy = skeleton != null ? (Group) skeleton.duplicate() : null;
        SkinnedMesh sm = new SkinnedMesh(vertices, submeshes, appearances, skelCopy);
        copyNodeTo(sm);
        return sm;
    }

    public Group getSkeleton() { return skeleton; }

    public void addTransform(Node bone, int weight, int firstVertex, int numVertices) {
        // Bone skinning stub
    }

    @Override
    public Object3D find(int userID) {
        Object3D r = super.find(userID);
        if (r != null) return r;
        if (skeleton != null) return skeleton.find(userID);
        return null;
    }

    @Override
    public int animate(int time) {
        int v = super.animate(time);
        if (skeleton != null) {
            int sv = skeleton.animate(time);
            if (sv < v) v = sv;
        }
        return v;
    }
}
