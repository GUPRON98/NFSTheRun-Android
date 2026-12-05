package javax.microedition.m3g;

public class Mesh extends Node {
    protected VertexBuffer vertices;
    protected IndexBuffer[] submeshes;
    protected Appearance[] appearances;

    public Mesh(VertexBuffer vertices, IndexBuffer[] submeshes, Appearance[] appearances) {
        this.vertices = vertices;
        this.submeshes = submeshes != null ? submeshes.clone() : new IndexBuffer[0];
        this.appearances = appearances != null ? appearances.clone() : new Appearance[this.submeshes.length];
    }

    public Mesh(VertexBuffer vertices, IndexBuffer submesh, Appearance appearance) {
        this.vertices = vertices;
        this.submeshes = new IndexBuffer[]{submesh};
        this.appearances = new Appearance[]{appearance};
    }

    protected Mesh() {}

    protected void copyMeshTo(Mesh dst) {
        copyNodeTo(dst);
        dst.vertices = vertices;
        dst.submeshes = submeshes != null ? submeshes.clone() : null;
        dst.appearances = appearances != null ? appearances.clone() : null;
    }

    @Override
    protected Object3D createDuplicate() {
        Mesh m = new Mesh();
        copyMeshTo(m);
        return m;
    }

    public VertexBuffer getVertexBuffer() { return vertices; }
    public int getSubmeshCount() { return submeshes != null ? submeshes.length : 0; }
    public IndexBuffer getIndexBuffer(int index) { return submeshes[index]; }
    public Appearance getAppearance(int index) { return appearances[index]; }
    public void setAppearance(int index, Appearance appearance) { appearances[index] = appearance; }
}
