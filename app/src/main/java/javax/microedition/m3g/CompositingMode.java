package javax.microedition.m3g;

public class CompositingMode extends Object3D {
    public static final int ALPHA = 64;
    public static final int ALPHA_ADD = 65;
    public static final int MODULATE = 66;
    public static final int MODULATE_X2 = 67;
    public static final int REPLACE = 68;

    private int blending = REPLACE;
    private float alphaThreshold = 0f;
    private boolean depthTestEnable = true;
    private boolean depthWriteEnable = true;
    private boolean colorWriteEnable = true;
    private boolean alphaWriteEnable = true;
    private float depthOffsetFactor = 0f;
    private float depthOffsetUnits = 0f;

    public CompositingMode() {}

    @Override
    protected Object3D createDuplicate() {
        CompositingMode cm = new CompositingMode();
        cm.blending = blending;
        cm.alphaThreshold = alphaThreshold;
        cm.depthTestEnable = depthTestEnable;
        cm.depthWriteEnable = depthWriteEnable;
        cm.colorWriteEnable = colorWriteEnable;
        cm.alphaWriteEnable = alphaWriteEnable;
        cm.depthOffsetFactor = depthOffsetFactor;
        cm.depthOffsetUnits = depthOffsetUnits;
        return cm;
    }

    public void setBlending(int mode) { this.blending = mode; }
    public int getBlending() { return blending; }

    public void setAlphaThreshold(float threshold) { this.alphaThreshold = threshold; }
    public float getAlphaThreshold() { return alphaThreshold; }

    public void setDepthTestEnable(boolean enable) { this.depthTestEnable = enable; }
    public boolean isDepthTestEnabled() { return depthTestEnable; }

    public void setDepthWriteEnable(boolean enable) { this.depthWriteEnable = enable; }
    public boolean isDepthWriteEnabled() { return depthWriteEnable; }

    public void setColorWriteEnable(boolean enable) { this.colorWriteEnable = enable; }
    public boolean isColorWriteEnabled() { return colorWriteEnable; }

    public void setAlphaWriteEnable(boolean enable) { this.alphaWriteEnable = enable; }
    public boolean isAlphaWriteEnabled() { return alphaWriteEnable; }

    public void setDepthOffset(float factor, float units) {
        this.depthOffsetFactor = factor;
        this.depthOffsetUnits = units;
    }
    public float getDepthOffsetFactor() { return depthOffsetFactor; }
    public float getDepthOffsetUnits() { return depthOffsetUnits; }
}
