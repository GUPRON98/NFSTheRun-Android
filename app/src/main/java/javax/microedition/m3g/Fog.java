package javax.microedition.m3g;

public class Fog extends Object3D {
    public static final int EXPONENTIAL = 80;
    public static final int LINEAR = 81;

    private int mode = LINEAR;
    private int color = 0;
    private float density = 1f;
    private float near = 0f;
    private float far = 1f;

    public Fog() {}

    @Override
    protected Object3D createDuplicate() {
        Fog f = new Fog();
        f.mode = mode; f.color = color; f.density = density; f.near = near; f.far = far;
        return f;
    }

    public void setMode(int mode) { this.mode = mode; }
    public int getMode() { return mode; }
    public void setColor(int rgb) { this.color = rgb; }
    public int getColor() { return color; }
    public void setDensity(float density) { this.density = density; }
    public float getDensity() { return density; }
    public void setLinear(float near, float far) { this.near = near; this.far = far; }
    public float getNearDistance() { return near; }
    public float getFarDistance() { return far; }
}
