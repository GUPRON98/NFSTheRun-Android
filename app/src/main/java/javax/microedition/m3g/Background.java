package javax.microedition.m3g;

public class Background extends Object3D {
    public static final int BORDER = 32;
    public static final int REPEAT = 33;

    private int color = 0x00000000;
    private boolean colorClearEnable = true;
    private boolean depthClearEnable = true;
    private Image2D image = null;
    private int imageModeX = BORDER;
    private int imageModeY = BORDER;
    private int cropX = 0, cropY = 0, cropW = 0, cropH = 0;

    public Background() {}

    @Override
    protected Object3D createDuplicate() {
        Background b = new Background();
        b.color = color;
        b.colorClearEnable = colorClearEnable;
        b.depthClearEnable = depthClearEnable;
        b.image = image;
        b.imageModeX = imageModeX;
        b.imageModeY = imageModeY;
        b.cropX = cropX; b.cropY = cropY; b.cropW = cropW; b.cropH = cropH;
        return b;
    }

    public void setColor(int argb) { this.color = argb; }
    public int getColor() { return color; }

    public void setColorClearEnable(boolean enable) { this.colorClearEnable = enable; }
    public boolean isColorClearEnabled() { return colorClearEnable; }

    public void setDepthClearEnable(boolean enable) { this.depthClearEnable = enable; }
    public boolean isDepthClearEnabled() { return depthClearEnable; }

    public void setImage(Image2D image) { this.image = image; }
    public Image2D getImage() { return image; }

    public void setImageMode(int modeX, int modeY) { this.imageModeX = modeX; this.imageModeY = modeY; }
    public int getImageModeX() { return imageModeX; }
    public int getImageModeY() { return imageModeY; }

    public void setCrop(int cropX, int cropY, int width, int height) {
        this.cropX = cropX; this.cropY = cropY; this.cropW = width; this.cropH = height;
    }
}
