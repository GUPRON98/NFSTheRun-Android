package javax.microedition.m3g;

public class Transform {
    // Row-major 4x4 matrix
    final float[] m = new float[16];

    public Transform() {
        setIdentity();
    }

    public Transform(Transform transform) {
        set(transform);
    }

    public void setIdentity() {
        for (int i = 0; i < 16; i++) m[i] = 0f;
        m[0] = m[5] = m[10] = m[15] = 1f;
    }

    public void set(Transform transform) {
        System.arraycopy(transform.m, 0, m, 0, 16);
    }

    public void set(float[] matrix) {
        if (matrix == null || matrix.length < 16) throw new IllegalArgumentException();
        System.arraycopy(matrix, 0, m, 0, 16);
    }

    public void get(float[] matrix) {
        if (matrix == null || matrix.length < 16) throw new IllegalArgumentException();
        System.arraycopy(m, 0, matrix, 0, 16);
    }

    public void postMultiply(Transform transform) {
        float[] a = this.m;
        float[] b = transform.m;
        float[] r = new float[16];
        for (int row = 0; row < 4; row++) {
            int r4 = row * 4;
            for (int col = 0; col < 4; col++) {
                r[r4 + col] = a[r4] * b[col]
                        + a[r4 + 1] * b[4 + col]
                        + a[r4 + 2] * b[8 + col]
                        + a[r4 + 3] * b[12 + col];
            }
        }
        System.arraycopy(r, 0, m, 0, 16);
    }

    public void postTranslate(float tx, float ty, float tz) {
        Transform t = new Transform();
        t.m[3] = tx;
        t.m[7] = ty;
        t.m[11] = tz;
        postMultiply(t);
    }

    public void postScale(float sx, float sy, float sz) {
        Transform t = new Transform();
        t.m[0] = sx;
        t.m[5] = sy;
        t.m[10] = sz;
        postMultiply(t);
    }

    public void postRotate(float angle, float ax, float ay, float az) {
        float len = (float) Math.sqrt(ax * ax + ay * ay + az * az);
        if (len < 1e-6f) return;
        float x = ax / len, y = ay / len, z = az / len;
        double rad = Math.toRadians(angle);
        float c = (float) Math.cos(rad);
        float s = (float) Math.sin(rad);
        float ic = 1f - c;

        Transform t = new Transform();
        t.m[0] = x * x * ic + c;
        t.m[1] = x * y * ic - z * s;
        t.m[2] = x * z * ic + y * s;
        t.m[4] = y * x * ic + z * s;
        t.m[5] = y * y * ic + c;
        t.m[6] = y * z * ic - x * s;
        t.m[8] = z * x * ic - y * s;
        t.m[9] = z * y * ic + x * s;
        t.m[10] = z * z * ic + c;
        postMultiply(t);
    }

    public void postRotateQuat(float qx, float qy, float qz, float qw) {
        float len = (float) Math.sqrt(qx * qx + qy * qy + qz * qz + qw * qw);
        if (len < 1e-6f) return;
        qx /= len; qy /= len; qz /= len; qw /= len;
        Transform t = new Transform();
        t.m[0] = 1f - 2f * (qy * qy + qz * qz);
        t.m[1] = 2f * (qx * qy - qz * qw);
        t.m[2] = 2f * (qx * qz + qy * qw);
        t.m[4] = 2f * (qx * qy + qz * qw);
        t.m[5] = 1f - 2f * (qx * qx + qz * qz);
        t.m[6] = 2f * (qy * qz - qx * qw);
        t.m[8] = 2f * (qx * qz - qy * qw);
        t.m[9] = 2f * (qy * qz + qx * qw);
        t.m[10] = 1f - 2f * (qx * qx + qy * qy);
        postMultiply(t);
    }

    public void transpose() {
        float[] t = new float[16];
        for (int r = 0; r < 4; r++) {
            for (int c = 0; c < 4; c++) {
                t[c * 4 + r] = m[r * 4 + c];
            }
        }
        System.arraycopy(t, 0, m, 0, 16);
    }

    public void invert() {
        float[] inv = new float[16];
        inv[0] = m[5] * m[10] * m[15] - m[5] * m[11] * m[14] - m[9] * m[6] * m[15]
                + m[9] * m[7] * m[14] + m[13] * m[6] * m[11] - m[13] * m[7] * m[10];
        inv[4] = -m[4] * m[10] * m[15] + m[4] * m[11] * m[14] + m[8] * m[6] * m[15]
                - m[8] * m[7] * m[14] - m[12] * m[6] * m[11] + m[12] * m[7] * m[10];
        inv[8] = m[4] * m[9] * m[15] - m[4] * m[11] * m[13] - m[8] * m[5] * m[15]
                + m[8] * m[7] * m[13] + m[12] * m[5] * m[11] - m[12] * m[7] * m[9];
        inv[12] = -m[4] * m[9] * m[14] + m[4] * m[10] * m[13] + m[8] * m[5] * m[14]
                - m[8] * m[6] * m[13] - m[12] * m[5] * m[10] + m[12] * m[6] * m[9];
        inv[1] = -m[1] * m[10] * m[15] + m[1] * m[11] * m[14] + m[9] * m[2] * m[15]
                - m[9] * m[3] * m[14] - m[13] * m[2] * m[11] + m[13] * m[3] * m[10];
        inv[5] = m[0] * m[10] * m[15] - m[0] * m[11] * m[14] - m[8] * m[2] * m[15]
                + m[8] * m[3] * m[14] + m[12] * m[2] * m[11] - m[12] * m[3] * m[10];
        inv[9] = -m[0] * m[9] * m[15] + m[0] * m[11] * m[13] + m[8] * m[1] * m[15]
                - m[8] * m[3] * m[13] - m[12] * m[1] * m[11] + m[12] * m[3] * m[9];
        inv[13] = m[0] * m[9] * m[14] - m[0] * m[10] * m[13] - m[8] * m[1] * m[14]
                + m[8] * m[2] * m[13] + m[12] * m[1] * m[10] - m[12] * m[2] * m[9];
        inv[2] = m[1] * m[6] * m[15] - m[1] * m[7] * m[14] - m[5] * m[2] * m[15]
                + m[5] * m[3] * m[14] + m[13] * m[2] * m[7] - m[13] * m[3] * m[6];
        inv[6] = -m[0] * m[6] * m[15] + m[0] * m[7] * m[14] + m[4] * m[2] * m[15]
                - m[4] * m[3] * m[14] - m[12] * m[2] * m[7] + m[12] * m[3] * m[6];
        inv[10] = m[0] * m[5] * m[15] - m[0] * m[7] * m[13] - m[4] * m[1] * m[15]
                + m[4] * m[3] * m[13] + m[12] * m[1] * m[7] - m[12] * m[3] * m[5];
        inv[14] = -m[0] * m[5] * m[14] + m[0] * m[6] * m[13] + m[4] * m[1] * m[14]
                - m[4] * m[2] * m[13] - m[12] * m[1] * m[6] + m[12] * m[2] * m[5];
        inv[3] = -m[1] * m[6] * m[11] + m[1] * m[7] * m[10] + m[5] * m[2] * m[11]
                - m[5] * m[3] * m[10] - m[9] * m[2] * m[7] + m[9] * m[3] * m[6];
        inv[7] = m[0] * m[6] * m[11] - m[0] * m[7] * m[10] - m[4] * m[2] * m[11]
                + m[4] * m[3] * m[10] + m[8] * m[2] * m[7] - m[8] * m[3] * m[6];
        inv[11] = -m[0] * m[5] * m[11] + m[0] * m[7] * m[9] + m[4] * m[1] * m[11]
                - m[4] * m[3] * m[9] - m[8] * m[1] * m[7] + m[8] * m[3] * m[5];
        inv[15] = m[0] * m[5] * m[10] - m[0] * m[6] * m[9] - m[4] * m[1] * m[10]
                + m[4] * m[2] * m[9] + m[8] * m[1] * m[6] - m[8] * m[2] * m[5];

        float det = m[0] * inv[0] + m[1] * inv[4] + m[2] * inv[8] + m[3] * inv[12];
        if (Math.abs(det) < 1e-12f) throw new ArithmeticException("Singular matrix");
        float invDet = 1.0f / det;
        for (int i = 0; i < 16; i++) m[i] = inv[i] * invDet;
    }

    public void transform(float[] vectors) {
        if (vectors == null || (vectors.length % 4) != 0) throw new IllegalArgumentException();
        for (int i = 0; i < vectors.length; i += 4) {
            float x = vectors[i], y = vectors[i + 1], z = vectors[i + 2], w = vectors[i + 3];
            vectors[i]     = m[0] * x + m[1] * y + m[2] * z + m[3] * w;
            vectors[i + 1] = m[4] * x + m[5] * y + m[6] * z + m[7] * w;
            vectors[i + 2] = m[8] * x + m[9] * y + m[10] * z + m[11] * w;
            vectors[i + 3] = m[12] * x + m[13] * y + m[14] * z + m[15] * w;
        }
    }

    public void transform(VertexArray in, float[] out, boolean W) {
        if (in == null || out == null) throw new NullPointerException();
        int count = in.getVertexCount();
        int comp = in.getComponentCount();
        float[] tmp = new float[4];
        for (int i = 0; i < count; i++) {
            in.getVertexFloat(i, tmp);
            if (comp < 3) tmp[2] = 0f;
            tmp[3] = W ? 1f : 0f;
            transform(tmp);
            System.arraycopy(tmp, 0, out, i * 4, 4);
        }
    }
}
