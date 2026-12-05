package javax.microedition.m3g;

import android.graphics.Bitmap;
import java.util.Arrays;
import javax.microedition.lcdui.Graphics;

public class Graphics3D {
    public static final int ANTIALIAS = 2;
    public static final int DITHER = 4;
    public static final int TRUE_COLOR = 8;
    public static final int OVERWRITE = 16;

    private static Graphics3D instance;

    private Graphics targetGraphics = null;
    private int vpX = 0, vpY = 0, vpW = 480, vpH = 800;
    private int[] colorBuf = new int[480 * 800];
    private float[] depthBuf = new float[480 * 800];

    private Camera camera = null;
    private final Transform camWorldInv = new Transform();
    private final Transform projMatrix = new Transform();
    private final Transform viewProj = new Transform();

    private float[] vPos = new float[4];
    private float[] vTex = new float[4];
    private int[] triIndices = new int[4096];

    private Graphics3D() {}

    public static synchronized Graphics3D getInstance() {
        if (instance == null) {
            instance = new Graphics3D();
        }
        return instance;
    }

    public void bindTarget(Object target) {
        bindTarget(target, true, 0);
    }

    public void bindTarget(Object target, boolean depthBuffer, int hints) {
        if (!(target instanceof Graphics)) {
            throw new IllegalArgumentException("Unsupported target: " + target);
        }
        this.targetGraphics = (Graphics) target;
        Bitmap bm = targetGraphics.getBitmap();
        if (bm != null) {
            int bw = bm.getWidth();
            int bh = bm.getHeight();
            if (vpW <= 0 || vpH <= 0) {
                setViewport(0, 0, bw, bh);
            }
            ensureBuffers(bw, bh);
            bm.getPixels(colorBuf, 0, bw, 0, 0, bw, bh);
        }
        Arrays.fill(depthBuf, 0, colorBuf.length, 1.0f);
    }

    public void releaseTarget() {
        if (targetGraphics != null) {
            Bitmap bm = targetGraphics.getBitmap();
            if (bm != null) {
                int bw = bm.getWidth();
                int bh = bm.getHeight();
                if (colorBuf.length >= bw * bh) {
                    bm.setPixels(colorBuf, 0, bw, 0, 0, bw, bh);
                }
            }
            targetGraphics = null;
        }
    }

    private void ensureBuffers(int w, int h) {
        int needed = w * h;
        if (colorBuf.length < needed) {
            colorBuf = new int[needed];
            depthBuf = new float[needed];
        }
    }

    public void setViewport(int x, int y, int width, int height) {
        this.vpX = x;
        this.vpY = y;
        this.vpW = Math.max(1, width);
        this.vpH = Math.max(1, height);
    }

    public int getViewportX() { return vpX; }
    public int getViewportY() { return vpY; }
    public int getViewportWidth() { return vpW; }
    public int getViewportHeight() { return vpH; }

    public void setCamera(Camera camera, Transform transform) {
        this.camera = camera;
        if (transform != null) {
            camWorldInv.set(transform);
            try { camWorldInv.invert(); } catch (ArithmeticException e) { camWorldInv.setIdentity(); }
        } else {
            camWorldInv.setIdentity();
        }
        if (camera != null) {
            camera.getProjection(projMatrix);
        } else {
            projMatrix.setIdentity();
        }
        viewProj.set(projMatrix);
        viewProj.postMultiply(camWorldInv);
    }

    public Camera getCamera(Transform transform) {
        if (transform != null) {
            transform.set(camWorldInv);
            try { transform.invert(); } catch (ArithmeticException ignored) {}
        }
        return camera;
    }

    public void clear(Background background) {
        if (targetGraphics == null) return;
        Bitmap bm = targetGraphics.getBitmap();
        if (bm == null) return;
        int bw = bm.getWidth();
        int bh = bm.getHeight();
        int x0 = Math.max(0, vpX);
        int y0 = Math.max(0, vpY);
        int x1 = Math.min(bw, vpX + vpW);
        int y1 = Math.min(bh, vpY + vpH);

        boolean clearColor = (background == null) || background.isColorClearEnabled();
        boolean clearDepth = (background == null) || background.isDepthClearEnabled();
        int col = (background != null) ? background.getColor() : 0xFF000000;
        if ((col & 0xFF000000) == 0) col |= 0xFF000000;

        Image2D bgImg = (background != null) ? background.getImage() : null;
        if (clearColor && bgImg != null) {
            int iw = bgImg.getWidth();
            int ih = bgImg.getHeight();
            int[] pix = bgImg.getPixels();
            int vw = Math.max(1, x1 - x0);
            int vh = Math.max(1, y1 - y0);
            for (int y = y0; y < y1; y++) {
                int row = y * bw;
                int sy = ((y - y0) * ih) / vh;
                if (sy < 0) sy = 0;
                if (sy >= ih) sy = ih - 1;
                for (int x = x0; x < x1; x++) {
                    int sx = ((x - x0) * iw) / vw;
                    if (sx < 0) sx = 0;
                    if (sx >= iw) sx = iw - 1;
                    colorBuf[row + x] = pix[sy * iw + sx] | 0xFF000000;
                }
                if (clearDepth) Arrays.fill(depthBuf, row + x0, row + x1, 1.0f);
            }
        } else {
            for (int y = y0; y < y1; y++) {
                int row = y * bw;
                if (clearColor) Arrays.fill(colorBuf, row + x0, row + x1, col);
                if (clearDepth) Arrays.fill(depthBuf, row + x0, row + x1, 1.0f);
            }
        }
    }

    public void render(World world) {
        if (world == null) return;
        clear(world.getBackground());
        Camera cam = world.getActiveCamera();
        if (cam != null) {
            Transform camT = new Transform();
            if (!cam.getTransformTo(world, camT)) {
                cam.getCompositeTransform(camT);
            }
            setCamera(cam, camT);
        }
        Transform id = new Transform();
        renderNode(world, id, 1.0f);
    }

    public void render(Node node, Transform transform) {
        if (node == null) return;
        Transform t = new Transform();
        if (transform != null) t.set(transform);
        renderNode(node, t, 1.0f);
    }

    private void renderNode(Node node, Transform parentWorld, float parentAlpha) {
        if (!node.isRenderingEnabled()) return;
        float alpha = parentAlpha * node.getAlphaFactor();
        if (alpha <= 0.001f) return;

        Transform local = new Transform();
        node.getCompositeTransform(local);
        Transform worldMat = new Transform(parentWorld);
        worldMat.postMultiply(local);

        if (node instanceof Group) {
            Group g = (Group) node;
            int count = g.getChildCount();
            for (int i = 0; i < count; i++) {
                renderNode(g.getChild(i), worldMat, alpha);
            }
        } else if (node instanceof Mesh) {
            Mesh mesh = (Mesh) node;
            VertexBuffer vb = mesh.getVertexBuffer();
            if (vb != null) {
                int subs = mesh.getSubmeshCount();
                for (int i = 0; i < subs; i++) {
                    render(vb, mesh.getIndexBuffer(i), mesh.getAppearance(i), worldMat);
                }
            }
        } else if (node instanceof Sprite3D) {
            renderSprite((Sprite3D) node, worldMat, alpha);
        }
    }

    private void renderSprite(Sprite3D sp, Transform worldMat, float alpha) {
        Image2D img = sp.getImage();
        if (img == null || targetGraphics == null) return;
        Bitmap bm = targetGraphics.getBitmap();
        if (bm == null) return;
        int bw = bm.getWidth();
        int bh = bm.getHeight();

        Transform mvp = new Transform(viewProj);
        mvp.postMultiply(worldMat);

        float[] p = new float[]{0f, 0f, 0f, 1f};
        mvp.transform(p);
        if (p[3] <= 0.001f) return;
        float invW = 1f / p[3];
        float ndcX = p[0] * invW;
        float ndcY = p[1] * invW;
        float ndcZ = p[2] * invW;
        if (ndcZ < -1f || ndcZ > 1f) return;

        float sx = vpX + (ndcX * 0.5f + 0.5f) * vpW;
        float sy = vpY + (0.5f - ndcY * 0.5f) * vpH;
        float depth = ndcZ * 0.5f + 0.5f;

        int sw = sp.getCropWidth();
        int sh = sp.getCropHeight();
        if (sp.isScaled()) {
            float[] pRight = new float[]{0.5f, 0.5f, 0f, 1f};
            mvp.transform(pRight);
            if (pRight[3] > 0.001f) {
                float rx = vpX + (pRight[0] / pRight[3] * 0.5f + 0.5f) * vpW;
                sw = Math.max(2, Math.round(Math.abs(rx - sx) * 2f));
                sh = sw * sp.getCropHeight() / Math.max(1, sp.getCropWidth());
            }
        }

        int x0 = Math.round(sx - sw * 0.5f);
        int y0 = Math.round(sy - sh * 0.5f);
        int iw = img.getWidth();
        int ih = img.getHeight();
        int[] pix = img.getPixels();
        int cx = sp.getCropX();
        int cy = sp.getCropY();
        int cw = sp.getCropWidth();
        int ch = sp.getCropHeight();

        for (int dy = 0; dy < sh; dy++) {
            int py = y0 + dy;
            if (py < Math.max(0, vpY) || py >= Math.min(bh, vpY + vpH)) continue;
            int ty = cy + (dy * ch) / Math.max(1, sh);
            if (ty < 0 || ty >= ih) continue;
            for (int dx = 0; dx < sw; dx++) {
                int px = x0 + dx;
                if (px < Math.max(0, vpX) || px >= Math.min(bw, vpX + vpW)) continue;
                int tx = cx + (dx * cw) / Math.max(1, sw);
                if (tx < 0 || tx >= iw) continue;
                int c = pix[ty * iw + tx];
                int a = (c >>> 24);
                if (a < 8) continue;
                int idx = py * bw + px;
                if (depth <= depthBuf[idx]) {
                    colorBuf[idx] = blendPixel(colorBuf[idx], c, CompositingMode.ALPHA);
                }
            }
        }
    }

    public void render(VertexBuffer vb, IndexBuffer ib, Appearance app, Transform transform) {
        render(vb, ib, app, transform, -1);
    }

    // Reusable scratch arrays for near-plane clipping (up to 4 vertices x 6 floats: cx, cy, cz, cw, u, v)
    private final float[] clipIn = new float[3 * 6];
    private final float[] clipOut = new float[4 * 6];

    private void rasterizeTriangle(
            float cx0, float cy0, float cz0, float cw0, float u0, float v0,
            float cx1, float cy1, float cz1, float cw1, float u1, float v1,
            float cx2, float cy2, float cz2, float cw2, float u2, float v2,
            int bw, int clipMinX, int clipMinY, int clipMaxX, int clipMaxY,
            int culling, int winding, boolean depthTest, boolean depthWrite,
            int blendMode, int flatColor, boolean hasTex,
            int[] texPix, int texW, int texH, boolean repeatS, boolean repeatT) {

        if (cw0 <= 0.001f || cw1 <= 0.001f || cw2 <= 0.001f) return;

        float iw0 = 1f / cw0, iw1 = 1f / cw1, iw2 = 1f / cw2;
        float x0 = vpX + (cx0 * iw0 * 0.5f + 0.5f) * vpW;
        float y0 = vpY + (0.5f - cy0 * iw0 * 0.5f) * vpH;
        float z0 = cz0 * iw0 * 0.5f + 0.5f;

        float x1 = vpX + (cx1 * iw1 * 0.5f + 0.5f) * vpW;
        float y1 = vpY + (0.5f - cy1 * iw1 * 0.5f) * vpH;
        float z1 = cz1 * iw1 * 0.5f + 0.5f;

        float x2 = vpX + (cx2 * iw2 * 0.5f + 0.5f) * vpW;
        float y2 = vpY + (0.5f - cy2 * iw2 * 0.5f) * vpH;
        float z2 = cz2 * iw2 * 0.5f + 0.5f;

        float area = (x1 - x0) * (y2 - y0) - (y1 - y0) * (x2 - x0);
        if (Math.abs(area) < 0.05f) return;
        if (culling != PolygonMode.CULL_NONE) {
            boolean isFront = (winding == PolygonMode.WINDING_CCW) ? (area < 0f) : (area > 0f);
            if (culling == PolygonMode.CULL_BACK && !isFront) return;
            if (culling == PolygonMode.CULL_FRONT && isFront) return;
        }

        int minX = Math.max(clipMinX, (int) Math.floor(Math.min(x0, Math.min(x1, x2))));
        int maxX = Math.min(clipMaxX, (int) Math.ceil(Math.max(x0, Math.max(x1, x2))));
        int minY = Math.max(clipMinY, (int) Math.floor(Math.min(y0, Math.min(y1, y2))));
        int maxY = Math.min(clipMaxY, (int) Math.ceil(Math.max(y0, Math.max(y1, y2))));
        if (minX > maxX || minY > maxY) return;

        float invArea = 1f / area;
        for (int py = minY; py <= maxY; py++) {
            float fy = py + 0.5f;
            int rowOff = py * bw;
            for (int px = minX; px <= maxX; px++) {
                float fx = px + 0.5f;
                float e0 = (x1 - x0) * (fy - y0) - (y1 - y0) * (fx - x0);
                float e1 = (x2 - x1) * (fy - y1) - (y2 - y1) * (fx - x1);
                float e2 = (x0 - x2) * (fy - y2) - (y0 - y2) * (fx - x2);
                if (area < 0f) {
                    if (e0 > 0f || e1 > 0f || e2 > 0f) continue;
                } else {
                    if (e0 < 0f || e1 < 0f || e2 < 0f) continue;
                }

                float b0 = e1 * invArea;
                float b1 = e2 * invArea;
                float b2 = 1f - b0 - b1;
                float z = b0 * z0 + b1 * z1 + b2 * z2;
                if (z < 0f || z > 1f) continue;

                int idx = rowOff + px;
                if (depthTest && z > depthBuf[idx]) continue;

                int srcCol = flatColor;
                if (hasTex && texPix != null) {
                    float wInv = b0 * iw0 + b1 * iw1 + b2 * iw2;
                    float u, v;
                    if (wInv > 1e-6f) {
                        u = (b0 * u0 * iw0 + b1 * u1 * iw1 + b2 * u2 * iw2) / wInv;
                        v = (b0 * v0 * iw0 + b1 * v1 * iw1 + b2 * v2 * iw2) / wInv;
                    } else {
                        u = b0 * u0 + b1 * u1 + b2 * u2;
                        v = b0 * v0 + b1 * v1 + b2 * v2;
                    }
                    int tx = sampleCoord(u, texW, repeatS);
                    int ty = sampleCoord(v, texH, repeatT);
                    srcCol = texPix[ty * texW + tx];
                }

                if (blendMode == CompositingMode.ALPHA && (srcCol >>> 24) < 8) continue;
                if (depthWrite) depthBuf[idx] = z;
                colorBuf[idx] = (blendMode == CompositingMode.REPLACE)
                        ? (srcCol | 0xFF000000)
                        : blendPixel(colorBuf[idx], srcCol, blendMode);
            }
        }
    }

    public void render(VertexBuffer vb, IndexBuffer ib, Appearance app, Transform transform, int scope) {
        if (vb == null || ib == null || targetGraphics == null) return;
        Bitmap bm = targetGraphics.getBitmap();
        if (bm == null) return;
        int bw = bm.getWidth();
        int bh = bm.getHeight();

        float[] posSB = new float[4];
        VertexArray posArr = vb.getPositions(posSB);
        if (posArr == null) return;
        int vCount = posArr.getVertexCount();
        if (vCount <= 0) return;

        Transform mvp = new Transform(viewProj);
        if (transform != null) mvp.postMultiply(transform);

        if (vPos.length < vCount * 4) vPos = new float[vCount * 4];
        float pScale = posSB[0];
        float pBx = posSB[1], pBy = posSB[2], pBz = posSB[3];
        float[] tmp = new float[4];
        for (int i = 0; i < vCount; i++) {
            posArr.getVertexFloat(i, tmp);
            float x = tmp[0] * pScale + pBx;
            float y = tmp[1] * pScale + pBy;
            float z = (posArr.getComponentCount() >= 3 ? tmp[2] : 0f) * pScale + pBz;
            float[] m = mvp.m;
            int i4 = i * 4;
            vPos[i4]     = m[0] * x + m[1] * y + m[2] * z + m[3];
            vPos[i4 + 1] = m[4] * x + m[5] * y + m[6] * z + m[7];
            vPos[i4 + 2] = m[8] * x + m[9] * y + m[10] * z + m[11];
            vPos[i4 + 3] = m[12] * x + m[13] * y + m[14] * z + m[15];
        }

        // Texture setup
        Texture2D tex = (app != null) ? app.getTexture(0) : null;
        Image2D texImg = (tex != null) ? tex.getImage() : null;
        int[] texPix = (texImg != null) ? texImg.getPixels() : null;
        int texW = (texImg != null) ? texImg.getWidth() : 0;
        int texH = (texImg != null) ? texImg.getHeight() : 0;
        boolean repeatS = (tex == null) || (tex.getWrappingS() == Texture2D.WRAP_REPEAT);
        boolean repeatT = (tex == null) || (tex.getWrappingT() == Texture2D.WRAP_REPEAT);

        float[] texSB = new float[4];
        VertexArray texArr = (texPix != null) ? vb.getTexCoords(0, texSB) : null;
        if (texArr != null) {
            if (vTex.length < vCount * 2) vTex = new float[vCount * 2];
            float ts = texSB[0], tb0 = texSB[1], tb1 = texSB[2];
            for (int i = 0; i < vCount; i++) {
                texArr.getVertexFloat(i, tmp);
                vTex[i * 2] = tmp[0] * ts + tb0;
                vTex[i * 2 + 1] = (texArr.getComponentCount() >= 2 ? tmp[1] : 0f) * ts + tb1;
            }
        }

        int defaultColor = vb.getDefaultColor();
        VertexArray colArr = vb.getColors();

        CompositingMode cm = (app != null) ? app.getCompositingMode() : null;
        int blendMode = (cm != null) ? cm.getBlending() : CompositingMode.REPLACE;
        boolean depthTest = (cm == null) || cm.isDepthTestEnabled();
        boolean depthWrite = (cm == null) || cm.isDepthWriteEnabled();

        PolygonMode pm = (app != null) ? app.getPolygonMode() : null;
        int culling = (pm != null) ? pm.getCulling() : PolygonMode.CULL_BACK;
        int winding = (pm != null) ? pm.getWinding() : PolygonMode.WINDING_CCW;

        int idxCount = ib.getIndexCount();
        if (triIndices.length < idxCount) triIndices = new int[idxCount];
        ib.getIndices(triIndices);

        int clipMinX = Math.max(0, vpX);
        int clipMinY = Math.max(0, vpY);
        int clipMaxX = Math.min(bw - 1, vpX + vpW - 1);
        int clipMaxY = Math.min(bh - 1, vpY + vpH - 1);

        boolean hasTex = (texArr != null && texPix != null);
        for (int i = 0; i + 2 < idxCount; i += 3) {
            int i0 = triIndices[i], i1 = triIndices[i + 1], i2 = triIndices[i + 2];
            int p0 = i0 * 4, p1 = i1 * 4, p2 = i2 * 4;
            float cx0 = vPos[p0], cy0 = vPos[p0 + 1], cz0 = vPos[p0 + 2], cw0 = vPos[p0 + 3];
            float cx1 = vPos[p1], cy1 = vPos[p1 + 1], cz1 = vPos[p1 + 2], cw1 = vPos[p1 + 3];
            float cx2 = vPos[p2], cy2 = vPos[p2 + 1], cz2 = vPos[p2 + 2], cw2 = vPos[p2 + 3];

            float d0 = cz0 + cw0;
            float d1 = cz1 + cw1;
            float d2 = cz2 + cw2;
            if (d0 < 0f && d1 < 0f && d2 < 0f) continue;
            if (cw0 <= 0.001f && cw1 <= 0.001f && cw2 <= 0.001f) continue;

            float u0 = 0, v0 = 0, u1 = 0, v1 = 0, u2 = 0, v2 = 0;
            if (texArr != null) {
                u0 = vTex[i0 * 2]; v0 = vTex[i0 * 2 + 1];
                u1 = vTex[i1 * 2]; v1 = vTex[i1 * 2 + 1];
                u2 = vTex[i2 * 2]; v2 = vTex[i2 * 2 + 1];
            }

            int flatColor = defaultColor;
            if (colArr != null) {
                int r = colArr.getVertexUnsignedByte(i0, 0);
                int g = colArr.getVertexUnsignedByte(i0, 1);
                int b = colArr.getVertexUnsignedByte(i0, 2);
                int a = colArr.getComponentCount() >= 4 ? colArr.getVertexUnsignedByte(i0, 3) : 255;
                flatColor = (a << 24) | (r << 16) | (g << 8) | b;
            }

            if (d0 >= 0f && d1 >= 0f && d2 >= 0f && cw0 > 0.001f && cw1 > 0.001f && cw2 > 0.001f) {
                rasterizeTriangle(
                        cx0, cy0, cz0, cw0, u0, v0,
                        cx1, cy1, cz1, cw1, u1, v1,
                        cx2, cy2, cz2, cw2, u2, v2,
                        bw, clipMinX, clipMinY, clipMaxX, clipMaxY,
                        culling, winding, depthTest, depthWrite,
                        blendMode, flatColor, hasTex, texPix, texW, texH, repeatS, repeatT);
                continue;
            }

            // Sutherland-Hodgman clip against near plane (cz + cw >= 0)
            clipIn[0]  = cx0; clipIn[1]  = cy0; clipIn[2]  = cz0; clipIn[3]  = cw0; clipIn[4]  = u0; clipIn[5]  = v0;
            clipIn[6]  = cx1; clipIn[7]  = cy1; clipIn[8]  = cz1; clipIn[9]  = cw1; clipIn[10] = u1; clipIn[11] = v1;
            clipIn[12] = cx2; clipIn[13] = cy2; clipIn[14] = cz2; clipIn[15] = cw2; clipIn[16] = u2; clipIn[17] = v2;

            int outCount = 0;
            for (int e = 0; e < 3; e++) {
                int aOff = e * 6;
                int bOff = ((e + 1) % 3) * 6;
                float da = clipIn[aOff + 2] + clipIn[aOff + 3];
                float db = clipIn[bOff + 2] + clipIn[bOff + 3];
                boolean inA = da >= 0f;
                boolean inB = db >= 0f;
                if (inA) {
                    int o = outCount * 6;
                    for (int k = 0; k < 6; k++) clipOut[o + k] = clipIn[aOff + k];
                    outCount++;
                }
                if (inA != inB && outCount < 4) {
                    float t = da / (da - db);
                    int o = outCount * 6;
                    for (int k = 0; k < 6; k++) {
                        clipOut[o + k] = clipIn[aOff + k] + t * (clipIn[bOff + k] - clipIn[aOff + k]);
                    }
                    outCount++;
                }
            }

            if (outCount >= 3) {
                rasterizeTriangle(
                        clipOut[0], clipOut[1], clipOut[2], clipOut[3], clipOut[4], clipOut[5],
                        clipOut[6], clipOut[7], clipOut[8], clipOut[9], clipOut[10], clipOut[11],
                        clipOut[12], clipOut[13], clipOut[14], clipOut[15], clipOut[16], clipOut[17],
                        bw, clipMinX, clipMinY, clipMaxX, clipMaxY,
                        culling, winding, depthTest, depthWrite,
                        blendMode, flatColor, hasTex, texPix, texW, texH, repeatS, repeatT);
                if (outCount == 4) {
                    rasterizeTriangle(
                            clipOut[0], clipOut[1], clipOut[2], clipOut[3], clipOut[4], clipOut[5],
                            clipOut[12], clipOut[13], clipOut[14], clipOut[15], clipOut[16], clipOut[17],
                            clipOut[18], clipOut[19], clipOut[20], clipOut[21], clipOut[22], clipOut[23],
                            bw, clipMinX, clipMinY, clipMaxX, clipMaxY,
                            culling, winding, depthTest, depthWrite,
                            blendMode, flatColor, hasTex, texPix, texW, texH, repeatS, repeatT);
                }
            }
        }
    }

    private static int sampleCoord(float c, int size, boolean repeat) {
        if (repeat) {
            c = c - (float) Math.floor(c);
        } else {
            if (c < 0f) c = 0f;
            else if (c > 1f) c = 1f;
        }
        int p = (int) (c * (size - 1));
        return Math.max(0, Math.min(size - 1, p));
    }

    private static int blendPixel(int dst, int src, int mode) {
        if (mode == CompositingMode.REPLACE) return src | 0xFF000000;
        int sa = (src >>> 24) & 0xFF;
        int sr = (src >>> 16) & 0xFF;
        int sg = (src >>> 8) & 0xFF;
        int sb = src & 0xFF;

        int dr = (dst >>> 16) & 0xFF;
        int dg = (dst >>> 8) & 0xFF;
        int db = dst & 0xFF;

        if (mode == CompositingMode.ALPHA) {
            int inv = 255 - sa;
            int r = (sr * sa + dr * inv) >> 8;
            int g = (sg * sa + dg * inv) >> 8;
            int b = (sb * sa + db * inv) >> 8;
            return 0xFF000000 | (r << 16) | (g << 8) | b;
        } else if (mode == CompositingMode.ALPHA_ADD) {
            int r = Math.min(255, dr + ((sr * sa) >> 8));
            int g = Math.min(255, dg + ((sg * sa) >> 8));
            int b = Math.min(255, db + ((sb * sa) >> 8));
            return 0xFF000000 | (r << 16) | (g << 8) | b;
        } else if (mode == CompositingMode.MODULATE) {
            int r = (dr * sr) >> 8;
            int g = (dg * sg) >> 8;
            int b = (db * sb) >> 8;
            return 0xFF000000 | (r << 16) | (g << 8) | b;
        }
        return src | 0xFF000000;
    }
}
