package javax.microedition.m3g;

public class Texture2D extends Transformable {
    public static final int FILTER_BASE_LEVEL = 208;
    public static final int FILTER_LINEAR = 209;
    public static final int FILTER_NEAREST = 210;

    public static final int FUNC_ADD = 223;
    public static final int FUNC_BLEND = 224;
    public static final int FUNC_DECAL = 225;
    public static final int FUNC_MODULATE = 226;
    public static final int FUNC_REPLACE = 227;

    public static final int WRAP_CLAMP = 240;
    public static final int WRAP_REPEAT = 241;

    private Image2D image;
    private int blending = FUNC_MODULATE;
    private int blendColor = 0;
    private int wrapS = WRAP_REPEAT;
    private int wrapT = WRAP_REPEAT;
    private int levelFilter = FILTER_BASE_LEVEL;
    private int imageFilter = FILTER_NEAREST;

    public Texture2D(Image2D image) {
        this.image = image;
    }

    @Override
    protected Object3D createDuplicate() {
        Texture2D t = new Texture2D(image);
        copyTransformableTo(t);
        t.blending = blending;
        t.blendColor = blendColor;
        t.wrapS = wrapS;
        t.wrapT = wrapT;
        t.levelFilter = levelFilter;
        t.imageFilter = imageFilter;
        return t;
    }

    public void setImage(Image2D image) { this.image = image; }
    public Image2D getImage() { return image; }

    public void setBlending(int func) { this.blending = func; }
    public int getBlending() { return blending; }

    public void setBlendColor(int rgb) { this.blendColor = rgb; }
    public int getBlendColor() { return blendColor; }

    public void setWrapping(int wrapS, int wrapT) { this.wrapS = wrapS; this.wrapT = wrapT; }
    public int getWrappingS() { return wrapS; }
    public int getWrappingT() { return wrapT; }

    public void setFiltering(int levelFilter, int imageFilter) {
        this.levelFilter = levelFilter;
        this.imageFilter = imageFilter;
    }
    public int getLevelFilter() { return levelFilter; }
    public int getImageFilter() { return imageFilter; }
}
