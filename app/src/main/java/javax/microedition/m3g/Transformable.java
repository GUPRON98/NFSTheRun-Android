package javax.microedition.m3g;

public abstract class Transformable extends Object3D {
    protected float tx = 0f, ty = 0f, tz = 0f;
    protected float sx = 1f, sy = 1f, sz = 1f;
    protected float rotAngle = 0f, rotX = 0f, rotY = 0f, rotZ = 1f;
    protected final Transform customTransform = new Transform();
    protected boolean hasCustomTransform = false;

    protected void copyTransformableTo(Transformable dst) {
        dst.tx = tx; dst.ty = ty; dst.tz = tz;
        dst.sx = sx; dst.sy = sy; dst.sz = sz;
        dst.rotAngle = rotAngle; dst.rotX = rotX; dst.rotY = rotY; dst.rotZ = rotZ;
        dst.customTransform.set(customTransform);
        dst.hasCustomTransform = hasCustomTransform;
    }

    public void setTranslation(float x, float y, float z) {
        this.tx = x; this.ty = y; this.tz = z;
    }

    public void translate(float x, float y, float z) {
        this.tx += x; this.ty += y; this.tz += z;
    }

    public void getTranslation(float[] xyz) {
        if (xyz == null || xyz.length < 3) throw new IllegalArgumentException();
        xyz[0] = tx; xyz[1] = ty; xyz[2] = tz;
    }

    public void setScale(float sx, float sy, float sz) {
        this.sx = sx; this.sy = sy; this.sz = sz;
    }

    public void scale(float sx, float sy, float sz) {
        this.sx *= sx; this.sy *= sy; this.sz *= sz;
    }

    public void getScale(float[] xyz) {
        if (xyz == null || xyz.length < 3) throw new IllegalArgumentException();
        xyz[0] = sx; xyz[1] = sy; xyz[2] = sz;
    }

    public void setOrientation(float angle, float ax, float ay, float az) {
        this.rotAngle = angle;
        this.rotX = ax; this.rotY = ay; this.rotZ = az;
    }

    public void postRotate(float angle, float ax, float ay, float az) {
        Transform t = new Transform();
        t.postRotate(rotAngle, rotX, rotY, rotZ);
        t.postRotate(angle, ax, ay, az);
        // Extract axis-angle from rotation matrix
        float trace = t.m[0] + t.m[5] + t.m[10];
        float cosA = Math.max(-1f, Math.min(1f, (trace - 1f) * 0.5f));
        float a = (float) Math.toDegrees(Math.acos(cosA));
        float rx = t.m[9] - t.m[6];
        float ry = t.m[2] - t.m[8];
        float rz = t.m[4] - t.m[1];
        float len = (float) Math.sqrt(rx * rx + ry * ry + rz * rz);
        if (len > 1e-6f) {
            rotAngle = a;
            rotX = rx / len; rotY = ry / len; rotZ = rz / len;
        }
    }

    public void preRotate(float angle, float ax, float ay, float az) {
        Transform t = new Transform();
        t.postRotate(angle, ax, ay, az);
        t.postRotate(rotAngle, rotX, rotY, rotZ);
        float trace = t.m[0] + t.m[5] + t.m[10];
        float cosA = Math.max(-1f, Math.min(1f, (trace - 1f) * 0.5f));
        float a = (float) Math.toDegrees(Math.acos(cosA));
        float rx = t.m[9] - t.m[6];
        float ry = t.m[2] - t.m[8];
        float rz = t.m[4] - t.m[1];
        float len = (float) Math.sqrt(rx * rx + ry * ry + rz * rz);
        if (len > 1e-6f) {
            rotAngle = a;
            rotX = rx / len; rotY = ry / len; rotZ = rz / len;
        }
    }

    public void getOrientation(float[] angleAxis) {
        if (angleAxis == null || angleAxis.length < 4) throw new IllegalArgumentException();
        angleAxis[0] = rotAngle;
        angleAxis[1] = rotX;
        angleAxis[2] = rotY;
        angleAxis[3] = rotZ;
    }

    public void setTransform(Transform transform) {
        if (transform == null) {
            customTransform.setIdentity();
            hasCustomTransform = false;
        } else {
            customTransform.set(transform);
            hasCustomTransform = true;
        }
    }

    public void getTransform(Transform transform) {
        if (transform == null) throw new NullPointerException();
        if (hasCustomTransform) {
            transform.set(customTransform);
        } else {
            transform.setIdentity();
        }
    }

    public void getCompositeTransform(Transform transform) {
        transform.setIdentity();
        transform.postTranslate(tx, ty, tz);
        if (rotAngle != 0f) {
            transform.postRotate(rotAngle, rotX, rotY, rotZ);
        }
        transform.postScale(sx, sy, sz);
        if (hasCustomTransform) {
            transform.postMultiply(customTransform);
        }
    }

    @Override
    protected int applyAnimationTrack(AnimationTrack track, int time) {
        KeyframeSequence seq = track.getKeyframeSequence();
        AnimationController ctrl = track.getController();
        if (seq == null || (ctrl != null && !ctrl.isActive(time))) {
            return Integer.MAX_VALUE;
        }
        float seqTime = ctrl != null ? ctrl.getPosition(time) : time;
        float[] val = new float[4];
        seq.sample(seqTime, val);
        int prop = track.getTargetProperty();
        if (prop == AnimationTrack.TRANSLATION) {
            setTranslation(val[0], val[1], val[2]);
        } else if (prop == AnimationTrack.SCALE) {
            setScale(val[0], val[1], val[2]);
        } else if (prop == AnimationTrack.ORIENTATION) {
            // val is quaternion (x, y, z, w)
            float len = (float) Math.sqrt(val[0]*val[0] + val[1]*val[1] + val[2]*val[2] + val[3]*val[3]);
            if (len > 1e-6f) {
                float qx = val[0]/len, qy = val[1]/len, qz = val[2]/len, qw = Math.max(-1f, Math.min(1f, val[3]/len));
                float angle = (float) Math.toDegrees(2.0 * Math.acos(qw));
                float s = (float) Math.sqrt(Math.max(0f, 1f - qw * qw));
                if (s > 1e-6f) {
                    setOrientation(angle, qx / s, qy / s, qz / s);
                } else {
                    setOrientation(0f, 0f, 0f, 1f);
                }
            }
        }
        return 1;
    }
}
