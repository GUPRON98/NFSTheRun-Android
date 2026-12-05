package javax.microedition.m3g;

public class Sprite3D extends Node {
    private boolean scaled;
    private Image2D image;
    private Appearance appearance;
    private int cropX = 0, cropY = 0, cropW = 0, cropH = 0;

    public Sprite3D(boolean scaled, Image2D image, Appearance appearance) {
        if (image == null) throw new NullPointerException();
        this.scaled = scaled;
        this.image = image;
        this.appearance = appearance;
        this.cropW = image.getWidth();
        this.cropH = image.getHeight();
    }

    @Override
    protected Object3D createDuplicate() {
        Sprite3D s = new Sprite3D(scaled, image, appearance);
        copyNodeTo(s);
        s.cropX = cropX; s.cropY = cropY; s.cropW = cropW; s.cropH = cropH;
        return s;
    }

    public boolean isScaled() { return scaled; }
    public void setImage(Image2D image) {
        this.image = image;
        if (image != null) {
            this.cropX = 0; this.cropY = 0;
            this.cropW = image.getWidth(); this.cropH = image.getHeight();
        }
    }
    public Image2D getImage() { return image; }

    public void setAppearance(Appearance appearance) { this.appearance = appearance; }
    public Appearance getAppearance() { return appearance; }

    public void setCrop(int cropX, int cropY, int width, int height) {
        this.cropX = cropX; this.cropY = cropY; this.cropW = width; this.cropH = height;
    }
    public int getCropX() { return cropX; }
    public int getCropY() { return cropY; }
    public int getCropWidth() { return cropW; }
    public int getCropHeight() { return cropH; }
}
