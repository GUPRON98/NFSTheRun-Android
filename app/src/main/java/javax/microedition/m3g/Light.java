package javax.microedition.m3g;

public class Light extends Node {
    public static final int AMBIENT = 128;
    public static final int DIRECTIONAL = 129;
    public static final int OMNI = 130;
    public static final int SPOT = 131;

    private int mode = DIRECTIONAL;
    private int color = 0x00FFFFFF;
    private float intensity = 1f;
    private float constAtten = 1f, linAtten = 0f, quadAtten = 0f;
    private float spotAngle = 45f, spotExp = 0f;

    public Light() {}

    @Override
    protected Object3D createDuplicate() {
        Light l = new Light();
        copyNodeTo(l);
        l.mode = mode; l.color = color; l.intensity = intensity;
        l.constAtten = constAtten; l.linAtten = linAtten; l.quadAtten = quadAtten;
        l.spotAngle = spotAngle; l.spotExp = spotExp;
        return l;
    }

    public void setMode(int mode) { this.mode = mode; }
    public int getMode() { return mode; }
    public void setColor(int rgb) { this.color = rgb; }
    public int getColor() { return color; }
    public void setIntensity(float intensity) { this.intensity = intensity; }
    public float getIntensity() { return intensity; }
    public void setAttenuation(float constant, float linear, float quadratic) {
        this.constAtten = constant; this.linAtten = linear; this.quadAtten = quadratic;
    }
    public void setSpotAngle(float angle) { this.spotAngle = angle; }
    public void setSpotExponent(float exponent) { this.spotExp = exponent; }
}
