package javax.microedition.m3g;

public class Image2D extends Object3D {
    public static final int ALPHA = 96;
    public static final int LUMINANCE = 97;
    public static final int LUMINANCE_ALPHA = 98;
    public static final int RGB = 99;
    public static final int RGBA = 100;

    private final int format;
    private final int width;
    private final int height;
    private final int[] argbPixels;
    private boolean mutable = true;

    public Image2D(int format, int width, int height) {
        this.format = format;
        this.width = width;
        this.height = height;
        this.argbPixels = new int[Math.max(1, width * height)];
    }

    public Image2D(int format, int width, int height, byte[] image) {
        this(format, width, height);
        this.mutable = false;
        if (image != null) {
            set(0, 0, width, height, image);
        }
    }

    public Image2D(int format, int width, int height, byte[] image, byte[] palette) {
        this(format, width, height);
        this.mutable = false;
        if (image != null && palette != null) {
            int bpp = (format == RGBA || format == LUMINANCE_ALPHA) ? 4 : 3;
            for (int y = 0; y < height; y++) {
                for (int x = 0; x < width; x++) {
                    int idx = (image[y * width + x] & 0xFF) * bpp;
                    int r = palette[idx] & 0xFF;
                    int g = palette[idx + 1] & 0xFF;
                    int b = palette[idx + 2] & 0xFF;
                    int a = (bpp == 4) ? (palette[idx + 3] & 0xFF) : 255;
                    argbPixels[y * width + x] = (a << 24) | (r << 16) | (g << 8) | b;
                }
            }
        }
    }

    @Override
    protected Object3D createDuplicate() {
        Image2D copy = new Image2D(format, width, height);
        copy.mutable = this.mutable;
        System.arraycopy(argbPixels, 0, copy.argbPixels, 0, argbPixels.length);
        return copy;
    }

    public void set(int x, int y, int w, int h, byte[] image) {
        if (image == null) throw new NullPointerException();
        int bpp = getBytesPerPixel(format);
        for (int row = 0; row < h; row++) {
            int dy = y + row;
            if (dy < 0 || dy >= height) continue;
            for (int col = 0; col < w; col++) {
                int dx = x + col;
                if (dx < 0 || dx >= width) continue;
                int si = (row * w + col) * bpp;
                int argb = 0xFFFFFFFF;
                if (format == RGB && si + 2 < image.length) {
                    int r = image[si] & 0xFF;
                    int g = image[si + 1] & 0xFF;
                    int b = image[si + 2] & 0xFF;
                    argb = 0xFF000000 | (r << 16) | (g << 8) | b;
                } else if (format == RGBA && si + 3 < image.length) {
                    int r = image[si] & 0xFF;
                    int g = image[si + 1] & 0xFF;
                    int b = image[si + 2] & 0xFF;
                    int a = image[si + 3] & 0xFF;
                    argb = (a << 24) | (r << 16) | (g << 8) | b;
                } else if (format == LUMINANCE && si < image.length) {
                    int l = image[si] & 0xFF;
                    argb = 0xFF000000 | (l << 16) | (l << 8) | l;
                } else if (format == LUMINANCE_ALPHA && si + 1 < image.length) {
                    int l = image[si] & 0xFF;
                    int a = image[si + 1] & 0xFF;
                    argb = (a << 24) | (l << 16) | (l << 8) | l;
                } else if (format == ALPHA && si < image.length) {
                    int a = image[si] & 0xFF;
                    argb = (a << 24) | 0x00FFFFFF;
                }
                argbPixels[dy * width + dx] = argb;
            }
        }
    }

    private static int getBytesPerPixel(int fmt) {
        switch (fmt) {
            case ALPHA:
            case LUMINANCE: return 1;
            case LUMINANCE_ALPHA: return 2;
            case RGB: return 3;
            case RGBA: return 4;
            default: return 4;
        }
    }

    public int getFormat() { return format; }
    public int getWidth() { return width; }
    public int getHeight() { return height; }
    public boolean isMutable() { return mutable; }
    public int[] getPixels() { return argbPixels; }
}
