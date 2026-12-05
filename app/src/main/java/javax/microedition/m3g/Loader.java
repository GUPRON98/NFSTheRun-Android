package javax.microedition.m3g;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.zip.Inflater;

import javax.microedition.lcdui.ResourceLoader;

public class Loader {
    private static final byte[] M3G_MAGIC = {
        (byte) 0xAB, 0x4A, 0x53, 0x52, 0x31, 0x38, 0x34, (byte) 0xBB,
        0x0D, 0x0A, 0x1A, 0x0A
    };

    private final ArrayList<Object3D> objects = new ArrayList<>();
    private final ArrayList<Object3D> rootObjects = new ArrayList<>();
    private final java.util.HashSet<Integer> referencedIndices = new java.util.HashSet<>();

    private Loader() {
        objects.add(null); // index 0 is null
    }

    public static Object3D[] load(String name) throws IOException {
        if (name == null) throw new NullPointerException();
        android.util.Log.i("M3G", "Loader.load: " + name);
        byte[] data = ResourceLoader.loadBytes(name);
        if (data == null) {
            android.util.Log.e("M3G", "Loader.load NOT FOUND: " + name);
            throw new IOException("M3G resource not found: " + name);
        }
        try {
            Object3D[] res = load(data, 0);
            android.util.Log.i("M3G", "Loader.load OK: " + name + " roots=" + res.length);
            return res;
        } catch (Throwable t) {
            android.util.Log.e("M3G", "Loader.load FAILED: " + name, t);
            if (t instanceof IOException) throw (IOException) t;
            throw new IOException("M3G load error: " + t, t);
        }
    }

    public static Object3D[] load(byte[] data, int offset) throws IOException {
        if (data == null) throw new NullPointerException();
        Loader loader = new Loader();
        loader.parse(data, offset);
        return loader.rootObjects.toArray(new Object3D[0]);
    }

    private void parse(byte[] data, int offset) throws IOException {
        if (offset + 12 > data.length) throw new IOException("M3G too short");
        for (int i = 0; i < 12; i++) {
            if (data[offset + i] != M3G_MAGIC[i]) {
                throw new IOException("Invalid M3G magic");
            }
        }
        int pos = offset + 12;
        while (pos + 9 <= data.length) {
            int compScheme = data[pos] & 0xFF;
            int totalLen = readInt32LE(data, pos + 1);
            int uncompLen = readInt32LE(data, pos + 5);
            if (totalLen < 13 || pos + totalLen > data.length) break;

            int payloadStart = pos + 9;
            int payloadLen = totalLen - 13;
            byte[] sectionBytes;
            if (compScheme == 0) {
                sectionBytes = new byte[payloadLen];
                System.arraycopy(data, payloadStart, sectionBytes, 0, payloadLen);
            } else if (compScheme == 1) {
                sectionBytes = inflateZlib(data, payloadStart, payloadLen, uncompLen);
            } else {
                throw new IOException("Unsupported M3G compression: " + compScheme);
            }

            parseSection(sectionBytes);
            pos += totalLen;
        }
        for (int i = 1; i < objects.size(); i++) {
            Object3D obj = objects.get(i);
            if (obj != null && !referencedIndices.contains(i)) {
                rootObjects.add(obj);
            }
        }
    }

    private static byte[] inflateZlib(byte[] src, int off, int len, int expectedLen) throws IOException {
        Inflater inf = new Inflater();
        inf.setInput(src, off, len);
        ByteArrayOutputStream out = new ByteArrayOutputStream(Math.max(256, expectedLen));
        byte[] buf = new byte[4096];
        try {
            while (!inf.finished()) {
                int n = inf.inflate(buf);
                if (n == 0) {
                    if (inf.needsInput() || inf.needsDictionary()) break;
                } else {
                    out.write(buf, 0, n);
                }
            }
        } catch (Exception e) {
            throw new IOException("M3G zlib inflate error", e);
        } finally {
            inf.end();
        }
        return out.toByteArray();
    }

    private void parseSection(byte[] sec) throws IOException {
        int p = 0;
        while (p + 5 <= sec.length) {
            int type = sec[p] & 0xFF;
            int len = readInt32LE(sec, p + 1);
            p += 5;
            if (p + len > sec.length) break;
            Reader r = new Reader(sec, p, len);
            Object3D obj = readObject(type, r);
            objects.add(obj);
            p += len;
        }
    }

    private static boolean isRootCandidate(Object3D obj) {
        return (obj instanceof World)
            || (obj instanceof Group && ((Node) obj).getParent() == null)
            || (obj instanceof Mesh && ((Node) obj).getParent() == null)
            || (obj instanceof Camera && ((Node) obj).getParent() == null)
            || (obj instanceof Image2D)
            || (obj instanceof Texture2D);
    }

    private Object3D getObj(int index) {
        if (index <= 0 || index >= objects.size()) return null;
        referencedIndices.add(index);
        return objects.get(index);
    }

    private Object3D readObject(int type, Reader r) throws IOException {
        if (type == 0) {
            // Header object (not added as Object3D, placeholder null)
            return null;
        }
        if (type == 255) {
            // External reference
            return null;
        }
        // Common Object3D fields: userID, animationTracks, userParameterCount
        int userID = r.readInt32();
        int trackCount = r.readInt32();
        AnimationTrack[] tracks = new AnimationTrack[trackCount];
        for (int i = 0; i < trackCount; i++) {
            tracks[i] = (AnimationTrack) getObj(r.readInt32());
        }
        int paramCount = r.readInt32();
        for (int i = 0; i < paramCount; i++) {
            r.readInt32(); // paramID
            int paramLen = r.readInt32();
            r.skip(paramLen);
        }

        Object3D obj = null;
        switch (type) {
            case 1: { // AnimationController
                AnimationController ac = new AnimationController();
                float speed = r.readFloat32();
                float weight = r.readFloat32();
                int activeStart = r.readInt32();
                int activeEnd = r.readInt32();
                float refSeqTime = r.readFloat32();
                int refWorldTime = r.readInt32();
                ac.setActiveInterval(activeStart, activeEnd);
                ac.setWeight(weight);
                ac.setPosition(refSeqTime, refWorldTime);
                ac.setSpeed(speed, refWorldTime);
                obj = ac;
                break;
            }
            case 2: { // AnimationTrack
                KeyframeSequence seq = (KeyframeSequence) getObj(r.readInt32());
                AnimationController ctrl = (AnimationController) getObj(r.readInt32());
                int prop = r.readInt32();
                if (seq != null) {
                    AnimationTrack at = new AnimationTrack(seq, prop);
                    at.setController(ctrl);
                    obj = at;
                }
                break;
            }
            case 3: { // Appearance
                Appearance app = new Appearance();
                app.setLayer(r.readByte());
                app.setCompositingMode((CompositingMode) getObj(r.readInt32()));
                app.setFog((Fog) getObj(r.readInt32()));
                app.setPolygonMode((PolygonMode) getObj(r.readInt32()));
                app.setMaterial((Material) getObj(r.readInt32()));
                int texCount = r.readInt32();
                for (int i = 0; i < texCount; i++) {
                    Texture2D tex = (Texture2D) getObj(r.readInt32());
                    if (i < 4) app.setTexture(i, tex);
                }
                obj = app;
                break;
            }
            case 4: { // Background
                Background bg = new Background();
                bg.setColor(r.readColorRGBA());
                bg.setImage((Image2D) getObj(r.readInt32()));
                bg.setImageMode(r.readUByte(), r.readUByte());
                bg.setCrop(r.readInt32(), r.readInt32(), r.readInt32(), r.readInt32());
                bg.setColorClearEnable(r.readBoolean());
                bg.setDepthClearEnable(r.readBoolean());
                obj = bg;
                break;
            }
            case 5: { // Camera
                Camera cam = new Camera();
                readNodeFields(cam, r);
                int projType = r.readUByte();
                if (projType == Camera.GENERIC) {
                    float[] m = new float[16];
                    for (int i = 0; i < 16; i++) m[i] = r.readFloat32();
                    Transform t = new Transform();
                    t.set(m);
                    cam.setGeneric(t);
                } else {
                    float fovy = r.readFloat32();
                    float aspect = r.readFloat32();
                    float near = r.readFloat32();
                    float far = r.readFloat32();
                    if (projType == Camera.PARALLEL) cam.setParallel(fovy, aspect, near, far);
                    else cam.setPerspective(fovy, aspect, near, far);
                }
                obj = cam;
                break;
            }
            case 6: { // CompositingMode
                CompositingMode cm = new CompositingMode();
                cm.setDepthTestEnable(r.readBoolean());
                cm.setDepthWriteEnable(r.readBoolean());
                cm.setColorWriteEnable(r.readBoolean());
                cm.setAlphaWriteEnable(r.readBoolean());
                cm.setBlending(r.readUByte());
                cm.setAlphaThreshold((r.readUByte()) / 255f);
                cm.setDepthOffset(r.readFloat32(), r.readFloat32());
                obj = cm;
                break;
            }
            case 7: { // Fog
                Fog fog = new Fog();
                fog.setColor(r.readColorRGB());
                int mode = r.readUByte();
                fog.setMode(mode);
                if (mode == Fog.EXPONENTIAL) fog.setDensity(r.readFloat32());
                else fog.setLinear(r.readFloat32(), r.readFloat32());
                obj = fog;
                break;
            }
            case 8: { // PolygonMode
                PolygonMode pm = new PolygonMode();
                pm.setCulling(r.readUByte());
                pm.setShading(r.readUByte());
                pm.setWinding(r.readUByte());
                pm.setTwoSidedLightingEnable(r.readBoolean());
                pm.setLocalCameraLightingEnable(r.readBoolean());
                pm.setPerspectiveCorrectionEnable(r.readBoolean());
                obj = pm;
                break;
            }
            case 9: { // Group
                Group g = new Group();
                readGroupFields(g, r);
                obj = g;
                break;
            }
            case 10: { // Image2D
                int fmt = r.readUByte();
                boolean mutable = r.readBoolean();
                int w = r.readInt32();
                int h = r.readInt32();
                if (!mutable) {
                    int palLen = r.readInt32();
                    byte[] pal = palLen > 0 ? r.readBytes(palLen) : null;
                    int pixLen = r.readInt32();
                    byte[] pix = r.readBytes(pixLen);
                    obj = (pal != null) ? new Image2D(fmt, w, h, pix, pal) : new Image2D(fmt, w, h, pix);
                } else {
                    obj = new Image2D(fmt, w, h);
                }
                break;
            }
            case 11: { // TriangleStripArray
                int enc = r.readUByte();
                int startIndex = 0;
                int[] indices = null;
                if (enc == 0) startIndex = r.readInt32();
                else if (enc == 1) startIndex = r.readUByte();
                else if (enc == 2) startIndex = r.readUShort();
                else if (enc == 128) {
                    int cnt = r.readInt32();
                    indices = new int[cnt];
                    for (int i = 0; i < cnt; i++) indices[i] = r.readInt32();
                } else if (enc == 129) {
                    int cnt = r.readInt32();
                    indices = new int[cnt];
                    for (int i = 0; i < cnt; i++) indices[i] = r.readUByte();
                } else if (enc == 130) {
                    int cnt = r.readInt32();
                    indices = new int[cnt];
                    for (int i = 0; i < cnt; i++) indices[i] = r.readUShort();
                }
                int stripCount = r.readInt32();
                int[] stripLengths = new int[stripCount];
                for (int i = 0; i < stripCount; i++) stripLengths[i] = r.readInt32();
                obj = (indices != null)
                        ? new TriangleStripArray(indices, stripLengths)
                        : new TriangleStripArray(startIndex, stripLengths);
                break;
            }
            case 12: { // Light
                Light l = new Light();
                readNodeFields(l, r);
                l.setAttenuation(r.readFloat32(), r.readFloat32(), r.readFloat32());
                l.setColor(r.readColorRGB());
                l.setMode(r.readUByte());
                l.setIntensity(r.readFloat32());
                l.setSpotAngle(r.readFloat32());
                l.setSpotExponent(r.readFloat32());
                obj = l;
                break;
            }
            case 13: { // Material
                Material m = new Material();
                m.setColor(Material.AMBIENT, r.readColorRGB());
                m.setColor(Material.DIFFUSE, r.readColorRGBA());
                m.setColor(Material.EMISSIVE, r.readColorRGB());
                m.setColor(Material.SPECULAR, r.readColorRGB());
                m.setShininess(r.readFloat32());
                m.setVertexColorTrackingEnable(r.readBoolean());
                obj = m;
                break;
            }
            case 14: // Mesh
            case 15: // MorphingMesh
            case 16: { // SkinnedMesh
                Mesh temp = new Mesh();
                readNodeFields(temp, r);
                VertexBuffer vb = (VertexBuffer) getObj(r.readInt32());
                int subCount = r.readInt32();
                IndexBuffer[] ibs = new IndexBuffer[subCount];
                Appearance[] apps = new Appearance[subCount];
                for (int i = 0; i < subCount; i++) {
                    ibs[i] = (IndexBuffer) getObj(r.readInt32());
                    apps[i] = (Appearance) getObj(r.readInt32());
                }
                if (type == 14) {
                    Mesh mesh = new Mesh(vb, ibs, apps);
                    temp.copyNodeTo(mesh);
                    obj = mesh;
                } else if (type == 15) {
                    int tc = r.readInt32();
                    VertexBuffer[] targets = new VertexBuffer[tc];
                    float[] wts = new float[tc];
                    for (int i = 0; i < tc; i++) {
                        targets[i] = (VertexBuffer) getObj(r.readInt32());
                        wts[i] = r.readFloat32();
                    }
                    MorphingMesh mm = new MorphingMesh(vb, targets, ibs, apps);
                    temp.copyNodeTo(mm);
                    mm.setWeights(wts);
                    obj = mm;
                } else {
                    Group skel = (Group) getObj(r.readInt32());
                    SkinnedMesh sm = new SkinnedMesh(vb, ibs, apps, skel);
                    temp.copyNodeTo(sm);
                    obj = sm;
                }
                break;
            }
            case 17: { // Texture2D
                Transformable tmp = new Transformable() {};
                readTransformableFields(tmp, r);
                Image2D img = (Image2D) getObj(r.readInt32());
                Texture2D tex = new Texture2D(img);
                tmp.copyTransformableTo(tex);
                tex.setBlendColor(r.readColorRGB());
                tex.setBlending(r.readUByte());
                tex.setWrapping(r.readUByte(), r.readUByte());
                tex.setFiltering(r.readUByte(), r.readUByte());
                obj = tex;
                break;
            }
            case 18: { // Sprite3D
                Node tmp = new Node() {};
                readNodeFields(tmp, r);
                Image2D img = (Image2D) getObj(r.readInt32());
                Appearance app = (Appearance) getObj(r.readInt32());
                boolean scaled = r.readBoolean();
                int cx = r.readInt32(), cy = r.readInt32(), cw = r.readInt32(), ch = r.readInt32();
                Sprite3D sp = new Sprite3D(scaled, img, app);
                tmp.copyNodeTo(sp);
                sp.setCrop(cx, cy, cw, ch);
                obj = sp;
                break;
            }
            case 19: { // KeyframeSequence
                int interp = r.readUByte();
                int repeat = r.readUByte();
                int enc = r.readUByte();
                int compCount = r.readInt32();
                int kfCount = r.readInt32();
                int duration = r.readInt32();
                int vFirst = r.readInt32();
                int vLast = r.readInt32();
                KeyframeSequence ks = new KeyframeSequence(kfCount, compCount, interp);
                ks.setRepeatMode(repeat);
                ks.setDuration(duration);
                ks.setValidRange(vFirst, vLast);
                float[] bias = new float[compCount];
                float[] scale = new float[compCount];
                if (enc != 0) {
                    for (int c = 0; c < compCount; c++) bias[c] = r.readFloat32();
                    for (int c = 0; c < compCount; c++) scale[c] = r.readFloat32();
                }
                float[] val = new float[compCount];
                for (int k = 0; k < kfCount; k++) {
                    int time = r.readInt32();
                    if (enc == 0) {
                        for (int c = 0; c < compCount; c++) val[c] = r.readFloat32();
                    } else if (enc == 1) {
                        for (int c = 0; c < compCount; c++) val[c] = bias[c] + scale[c] * (r.readUByte() / 255f);
                    } else {
                        for (int c = 0; c < compCount; c++) val[c] = bias[c] + scale[c] * (r.readUShort() / 65535f);
                    }
                    ks.setKeyframe(k, time, val);
                }
                obj = ks;
                break;
            }
            case 20: { // VertexArray
                int compSize = r.readUByte();
                int compCount = r.readUByte();
                int enc = r.readUByte();
                int vCount = r.readUShort();
                VertexArray va = new VertexArray(vCount, compCount, compSize);
                if (compSize == 1) {
                    byte[] vals = new byte[vCount * compCount];
                    if (enc == 0) {
                        for (int i = 0; i < vals.length; i++) vals[i] = r.readByte();
                    } else {
                        byte[] prev = new byte[compCount];
                        for (int v = 0; v < vCount; v++) {
                            for (int c = 0; c < compCount; c++) {
                                prev[c] = (byte) (prev[c] + r.readByte());
                                vals[v * compCount + c] = prev[c];
                            }
                        }
                    }
                    va.set(0, vCount, vals);
                } else {
                    short[] vals = new short[vCount * compCount];
                    if (enc == 0) {
                        for (int i = 0; i < vals.length; i++) vals[i] = r.readShort();
                    } else {
                        short[] prev = new short[compCount];
                        for (int v = 0; v < vCount; v++) {
                            for (int c = 0; c < compCount; c++) {
                                prev[c] = (short) (prev[c] + r.readShort());
                                vals[v * compCount + c] = prev[c];
                            }
                        }
                    }
                    va.set(0, vCount, vals);
                }
                obj = va;
                break;
            }
            case 21: { // VertexBuffer
                VertexBuffer vb = new VertexBuffer();
                vb.setDefaultColor(r.readColorRGBA());
                VertexArray pos = (VertexArray) getObj(r.readInt32());
                float[] posBias = new float[]{r.readFloat32(), r.readFloat32(), r.readFloat32()};
                float posScale = r.readFloat32();
                if (pos != null) vb.setPositions(pos, posScale, posBias);
                VertexArray norm = (VertexArray) getObj(r.readInt32());
                if (norm != null) vb.setNormals(norm);
                VertexArray col = (VertexArray) getObj(r.readInt32());
                if (col != null) vb.setColors(col);
                int tcCount = r.readInt32();
                for (int i = 0; i < tcCount; i++) {
                    VertexArray tc = (VertexArray) getObj(r.readInt32());
                    float[] tb = new float[]{r.readFloat32(), r.readFloat32(), r.readFloat32()};
                    float ts = r.readFloat32();
                    if (i < 4 && tc != null) vb.setTexCoords(i, tc, ts, tb);
                }
                obj = vb;
                break;
            }
            case 22: { // World
                World w = new World();
                readGroupFields(w, r);
                w.setActiveCamera((Camera) getObj(r.readInt32()));
                w.setBackground((Background) getObj(r.readInt32()));
                obj = w;
                break;
            }
        }

        if (obj != null) {
            obj.setUserID(userID);
            for (AnimationTrack t : tracks) {
                if (t != null) obj.addAnimationTrack(t);
            }
        }
        return obj;
    }

    private void readTransformableFields(Transformable t, Reader r) {
        boolean hasComp = r.readBoolean();
        if (hasComp) {
            t.setTranslation(r.readFloat32(), r.readFloat32(), r.readFloat32());
            t.setScale(r.readFloat32(), r.readFloat32(), r.readFloat32());
            t.setOrientation(r.readFloat32(), r.readFloat32(), r.readFloat32(), r.readFloat32());
        }
        boolean hasGen = r.readBoolean();
        if (hasGen) {
            float[] m = new float[16];
            for (int i = 0; i < 16; i++) m[i] = r.readFloat32();
            Transform tr = new Transform();
            tr.set(m);
            t.setTransform(tr);
        }
    }

    private void readNodeFields(Node n, Reader r) {
        readTransformableFields(n, r);
        n.setRenderingEnable(r.readBoolean());
        n.setPickingEnable(r.readBoolean());
        n.setAlphaFactor((r.readUByte()) / 255f);
        n.setScope(r.readInt32());
        boolean hasAlign = r.readBoolean();
        if (hasAlign) {
            r.readUByte(); r.readUByte();
            r.readInt32(); r.readInt32();
        }
    }

    private void readGroupFields(Group g, Reader r) {
        readNodeFields(g, r);
        int childCount = r.readInt32();
        for (int i = 0; i < childCount; i++) {
            Node child = (Node) getObj(r.readInt32());
            if (child != null) g.addChild(child);
        }
    }

    private static int readInt32LE(byte[] b, int o) {
        return (b[o] & 0xFF)
                | ((b[o + 1] & 0xFF) << 8)
                | ((b[o + 2] & 0xFF) << 16)
                | ((b[o + 3] & 0xFF) << 24);
    }

    private static final class Reader {
        private final byte[] d;
        private int p;
        private final int end;

        Reader(byte[] d, int off, int len) {
            this.d = d;
            this.p = off;
            this.end = off + len;
        }

        void skip(int n) { p = Math.min(end, p + n); }
        byte readByte() { return p < end ? d[p++] : 0; }
        int readUByte() { return p < end ? (d[p++] & 0xFF) : 0; }
        boolean readBoolean() { return readUByte() != 0; }

        short readShort() {
            int lo = readUByte();
            int hi = readUByte();
            return (short) ((hi << 8) | lo);
        }

        int readUShort() { return readShort() & 0xFFFF; }

        int readInt32() {
            int b0 = readUByte();
            int b1 = readUByte();
            int b2 = readUByte();
            int b3 = readUByte();
            return b0 | (b1 << 8) | (b2 << 16) | (b3 << 24);
        }

        float readFloat32() {
            return Float.intBitsToFloat(readInt32());
        }

        int readColorRGB() {
            int r = readUByte();
            int g = readUByte();
            int b = readUByte();
            return (r << 16) | (g << 8) | b;
        }

        int readColorRGBA() {
            int r = readUByte();
            int g = readUByte();
            int b = readUByte();
            int a = readUByte();
            return (a << 24) | (r << 16) | (g << 8) | b;
        }

        byte[] readBytes(int n) {
            int avail = Math.min(n, end - p);
            byte[] out = new byte[avail];
            System.arraycopy(d, p, out, 0, avail);
            p += avail;
            return out;
        }
    }
}
