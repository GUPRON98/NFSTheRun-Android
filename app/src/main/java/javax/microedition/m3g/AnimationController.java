package javax.microedition.m3g;

public class AnimationController extends Object3D {
    private float speed = 1f;
    private float weight = 1f;
    private int activeStart = 0;
    private int activeEnd = 0;
    private int refWorldTime = 0;
    private float refSeqTime = 0f;

    public AnimationController() {}

    @Override
    protected Object3D createDuplicate() {
        AnimationController ac = new AnimationController();
        ac.speed = speed; ac.weight = weight;
        ac.activeStart = activeStart; ac.activeEnd = activeEnd;
        ac.refWorldTime = refWorldTime; ac.refSeqTime = refSeqTime;
        return ac;
    }

    public void setActiveInterval(int start, int end) { this.activeStart = start; this.activeEnd = end; }
    public int getActiveIntervalStart() { return activeStart; }
    public int getActiveIntervalEnd() { return activeEnd; }

    public boolean isActive(int worldTime) {
        if (activeStart == activeEnd) return true;
        return worldTime >= activeStart && worldTime < activeEnd;
    }

    public void setSpeed(float speed, int worldTime) {
        this.refSeqTime = getPosition(worldTime);
        this.refWorldTime = worldTime;
        this.speed = speed;
    }
    public float getSpeed() { return speed; }

    public void setPosition(float sequenceTime, int worldTime) {
        this.refSeqTime = sequenceTime;
        this.refWorldTime = worldTime;
    }

    public float getPosition(int worldTime) {
        return refSeqTime + speed * (worldTime - refWorldTime);
    }

    public void setWeight(float weight) { this.weight = weight; }
    public float getWeight() { return weight; }
    public int getRefWorldTime() { return refWorldTime; }
}
