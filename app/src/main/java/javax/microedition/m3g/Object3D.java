package javax.microedition.m3g;

import java.util.ArrayList;

public abstract class Object3D {
    protected int userID = 0;
    protected Object userObject = null;
    protected ArrayList<AnimationTrack> animationTracks = new ArrayList<>();

    public final Object3D duplicate() {
        Object3D copy = createDuplicate();
        copy.userID = this.userID;
        copy.userObject = this.userObject;
        for (int i = 0; i < animationTracks.size(); i++) {
            copy.animationTracks.add(animationTracks.get(i));
        }
        return copy;
    }

    protected Object3D createDuplicate() {
        throw new UnsupportedOperationException("duplicate not supported for " + getClass().getName());
    }

    public void addAnimationTrack(AnimationTrack animationTrack) {
        if (animationTrack == null) throw new NullPointerException();
        if (!animationTracks.contains(animationTrack)) {
            animationTracks.add(animationTrack);
        }
    }

    public void removeAnimationTrack(AnimationTrack animationTrack) {
        animationTracks.remove(animationTrack);
    }

    public AnimationTrack getAnimationTrack(int index) {
        return animationTracks.get(index);
    }

    public int getAnimationTrackCount() {
        return animationTracks.size();
    }

    public int animate(int time) {
        int minValidity = Integer.MAX_VALUE;
        for (int i = 0; i < animationTracks.size(); i++) {
            AnimationTrack track = animationTracks.get(i);
            int v = applyAnimationTrack(track, time);
            if (v < minValidity) minValidity = v;
        }
        return minValidity;
    }

    protected int applyAnimationTrack(AnimationTrack track, int time) {
        return Integer.MAX_VALUE;
    }

    public Object3D find(int userID) {
        if (this.userID == userID) return this;
        return null;
    }

    public int getReferences(Object3D[] references) {
        return 0;
    }

    public int getUserID() {
        return userID;
    }

    public void setUserID(int userID) {
        this.userID = userID;
    }

    public Object getUserObject() {
        return userObject;
    }

    public void setUserObject(Object userObject) {
        this.userObject = userObject;
    }
}
