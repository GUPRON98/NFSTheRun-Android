package javax.microedition.m3g;

public class Camera extends Node {
    public static final int GENERIC = 48;
    public static final int PARALLEL = 49;
    public static final int PERSPECTIVE = 50;

    private int projectionType = GENERIC;
    private float fovy = 45f;
    private float aspectRatio = 1f;
    private float near = 1f;
    private float far = 1000f;
    private final Transform genericTransform = new Transform();

    public Camera() {}

    @Override
    protected Object3D createDuplicate() {
        Camera c = new Camera();
        copyNodeTo(c);
        c.projectionType = projectionType;
        c.fovy = fovy;
        c.aspectRatio = aspectRatio;
        c.near = near;
        c.far = far;
        c.genericTransform.set(genericTransform);
        return c;
    }

    public void setParallel(float fovy, float aspectRatio, float near, float far) {
        this.projectionType = PARALLEL;
        this.fovy = fovy;
        this.aspectRatio = aspectRatio;
        this.near = near;
        this.far = far;
    }

    public void setPerspective(float fovy, float aspectRatio, float near, float far) {
        this.projectionType = PERSPECTIVE;
        this.fovy = fovy;
        this.aspectRatio = aspectRatio;
        this.near = near;
        this.far = far;
    }

    public void setGeneric(Transform transform) {
        this.projectionType = GENERIC;
        this.genericTransform.set(transform);
    }

    public int getProjection(Transform transform) {
        if (transform != null) {
            if (projectionType == GENERIC) {
                transform.set(genericTransform);
            } else if (projectionType == PERSPECTIVE) {
                transform.setIdentity();
                float f = (float) (1.0 / Math.tan(Math.toRadians(fovy * 0.5)));
                float d = far - near;
                transform.m[0] = f / Math.max(1e-5f, aspectRatio);
                transform.m[5] = f;
                transform.m[10] = -(far + near) / d;
                transform.m[11] = -(2f * far * near) / d;
                transform.m[14] = -1f;
                transform.m[15] = 0f;
            } else if (projectionType == PARALLEL) {
                transform.setIdentity();
                float h = fovy;
                float w = h * aspectRatio;
                float d = far - near;
                transform.m[0] = 2f / Math.max(1e-5f, w);
                transform.m[5] = 2f / Math.max(1e-5f, h);
                transform.m[10] = -2f / d;
                transform.m[11] = -(far + near) / d;
            }
        }
        return projectionType;
    }

    public int getProjection(float[] params) {
        if (params != null && params.length >= 4) {
            params[0] = fovy;
            params[1] = aspectRatio;
            params[2] = near;
            params[3] = far;
        }
        return projectionType;
    }
}
