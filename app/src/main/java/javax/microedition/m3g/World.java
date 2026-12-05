package javax.microedition.m3g;

public class World extends Group {
    private Camera activeCamera = null;
    private Background background = null;

    public World() {}

    @Override
    protected Object3D createDuplicate() {
        World w = new World();
        copyGroupTo(w);
        w.activeCamera = this.activeCamera;
        w.background = this.background;
        return w;
    }

    public void setActiveCamera(Camera camera) {
        this.activeCamera = camera;
    }

    public Camera getActiveCamera() {
        return activeCamera;
    }

    public void setBackground(Background background) {
        this.background = background;
    }

    public Background getBackground() {
        return background;
    }

    @Override
    public Object3D find(int userID) {
        Object3D r = super.find(userID);
        if (r != null) return r;
        if (background != null) {
            r = background.find(userID);
            if (r != null) return r;
        }
        return null;
    }
}
