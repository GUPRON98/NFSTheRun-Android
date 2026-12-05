package javax.microedition.m3g;

public abstract class Node extends Transformable {
    public static final int NONE = 144;
    public static final int ORIGIN = 145;
    public static final int X_AXIS = 146;
    public static final int Y_AXIS = 147;
    public static final int Z_AXIS = 148;

    protected Node parent = null;
    protected boolean renderingEnabled = true;
    protected boolean pickingEnabled = true;
    protected float alphaFactor = 1.0f;
    protected int scope = -1;

    protected void copyNodeTo(Node dst) {
        copyTransformableTo(dst);
        dst.renderingEnabled = renderingEnabled;
        dst.pickingEnabled = pickingEnabled;
        dst.alphaFactor = alphaFactor;
        dst.scope = scope;
    }

    public Node getParent() {
        return parent;
    }

    public void setRenderingEnable(boolean enable) {
        this.renderingEnabled = enable;
    }

    public boolean isRenderingEnabled() {
        return renderingEnabled;
    }

    public void setPickingEnable(boolean enable) {
        this.pickingEnabled = enable;
    }

    public boolean isPickingEnabled() {
        return pickingEnabled;
    }

    public void setAlphaFactor(float alphaFactor) {
        if (alphaFactor < 0f || alphaFactor > 1f) throw new IllegalArgumentException();
        this.alphaFactor = alphaFactor;
    }

    public float getAlphaFactor() {
        return alphaFactor;
    }

    public void setScope(int scope) {
        this.scope = scope;
    }

    public int getScope() {
        return scope;
    }

    public void setAlignment(Node zRef, int zTarget, Node yRef, int yTarget) {
        // Optional alignment stub
    }

    public void align(Node reference) {
    }

    public boolean getTransformTo(Node target, Transform transform) {
        if (target == null || transform == null) throw new NullPointerException();
        // Build chain from this to root, and from target to root
        java.util.ArrayList<Node> srcChain = new java.util.ArrayList<>();
        Node cur = this;
        while (cur != null) {
            srcChain.add(cur);
            cur = cur.parent;
        }
        java.util.ArrayList<Node> dstChain = new java.util.ArrayList<>();
        cur = target;
        while (cur != null) {
            dstChain.add(cur);
            cur = cur.parent;
        }
        if (srcChain.get(srcChain.size() - 1) != dstChain.get(dstChain.size() - 1)) {
            return false;
        }
        Transform tSrc = new Transform();
        Transform tmp = new Transform();
        for (int i = srcChain.size() - 2; i >= 0; i--) {
            srcChain.get(i).getCompositeTransform(tmp);
            tSrc.postMultiply(tmp);
        }
        Transform tDst = new Transform();
        for (int i = dstChain.size() - 2; i >= 0; i--) {
            dstChain.get(i).getCompositeTransform(tmp);
            tDst.postMultiply(tmp);
        }
        tDst.invert();
        tDst.postMultiply(tSrc);
        transform.set(tDst);
        return true;
    }

    @Override
    protected int applyAnimationTrack(AnimationTrack track, int time) {
        int prop = track.getTargetProperty();
        if (prop == AnimationTrack.ALPHA) {
            KeyframeSequence seq = track.getKeyframeSequence();
            AnimationController ctrl = track.getController();
            if (seq != null && (ctrl == null || ctrl.isActive(time))) {
                float[] val = new float[4];
                seq.sample(ctrl != null ? ctrl.getPosition(time) : time, val);
                setAlphaFactor(Math.max(0f, Math.min(1f, val[0])));
            }
            return 1;
        } else if (prop == AnimationTrack.VISIBILITY) {
            KeyframeSequence seq = track.getKeyframeSequence();
            AnimationController ctrl = track.getController();
            if (seq != null && (ctrl == null || ctrl.isActive(time))) {
                float[] val = new float[4];
                seq.sample(ctrl != null ? ctrl.getPosition(time) : time, val);
                setRenderingEnable(val[0] >= 0.5f);
            }
            return 1;
        }
        return super.applyAnimationTrack(track, time);
    }
}
