package javax.microedition.m3g;

public class KeyframeSequence extends Object3D {
    public static final int LINEAR = 176;
    public static final int SLERP = 177;
    public static final int SPLINE = 178;
    public static final int SQUAD = 179;
    public static final int STEP = 180;

    public static final int CONSTANT = 192;
    public static final int LOOP = 193;

    private final int numKeyframes;
    private final int numComponents;
    private final int interpolation;
    private int repeatMode = CONSTANT;
    private int duration = 0;
    private int validStart = 0;
    private int validEnd = 0;
    private final int[] times;
    private final float[][] values;

    public KeyframeSequence(int numKeyframes, int numComponents, int interpolation) {
        this.numKeyframes = numKeyframes;
        this.numComponents = numComponents;
        this.interpolation = interpolation;
        this.times = new int[numKeyframes];
        this.values = new float[numKeyframes][numComponents];
        this.validEnd = numKeyframes - 1;
    }

    @Override
    protected Object3D createDuplicate() {
        KeyframeSequence ks = new KeyframeSequence(numKeyframes, numComponents, interpolation);
        ks.repeatMode = repeatMode;
        ks.duration = duration;
        ks.validStart = validStart;
        ks.validEnd = validEnd;
        System.arraycopy(times, 0, ks.times, 0, numKeyframes);
        for (int i = 0; i < numKeyframes; i++) {
            System.arraycopy(values[i], 0, ks.values[i], 0, numComponents);
        }
        return ks;
    }

    public void setKeyframe(int index, int time, float[] value) {
        times[index] = time;
        System.arraycopy(value, 0, values[index], 0, numComponents);
    }

    public void setRepeatMode(int mode) { this.repeatMode = mode; }
    public int getRepeatMode() { return repeatMode; }

    public void setDuration(int duration) { this.duration = duration; }
    public int getDuration() { return duration; }

    public void setValidRange(int first, int last) { this.validStart = first; this.validEnd = last; }
    public int getValidRangeFirst() { return validStart; }
    public int getValidRangeLast() { return validEnd; }

    public int getKeyframeCount() { return numKeyframes; }
    public int getComponentCount() { return numComponents; }
    public int getInterpolationType() { return interpolation; }

    public int getKeyframe(int index, float[] value) {
        if (value != null) {
            System.arraycopy(values[index], 0, value, 0, Math.min(value.length, numComponents));
        }
        return times[index];
    }

    public void sample(float sequenceTime, float[] out) {
        if (numKeyframes <= 0) return;
        float t = sequenceTime;
        if (repeatMode == LOOP && duration > 0) {
            t = t % duration;
            if (t < 0) t += duration;
        }
        if (t <= times[validStart]) {
            System.arraycopy(values[validStart], 0, out, 0, numComponents);
            return;
        }
        if (t >= times[validEnd]) {
            System.arraycopy(values[validEnd], 0, out, 0, numComponents);
            return;
        }
        int idx = validStart;
        while (idx < validEnd && times[idx + 1] < t) {
            idx++;
        }
        int t0 = times[idx];
        int t1 = times[idx + 1];
        float alpha = (t1 > t0) ? (t - t0) / (t1 - t0) : 0f;
        if (interpolation == STEP) alpha = 0f;
        for (int c = 0; c < numComponents; c++) {
            out[c] = values[idx][c] + (values[idx + 1][c] - values[idx][c]) * alpha;
        }
    }
}
