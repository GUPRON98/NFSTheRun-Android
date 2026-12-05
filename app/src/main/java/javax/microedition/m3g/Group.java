package javax.microedition.m3g;

import java.util.ArrayList;

public class Group extends Node {
    protected final ArrayList<Node> children = new ArrayList<>();

    public Group() {}

    protected void copyGroupTo(Group dst) {
        copyNodeTo(dst);
        for (int i = 0; i < children.size(); i++) {
            Node childCopy = (Node) children.get(i).duplicate();
            dst.addChild(childCopy);
        }
    }

    @Override
    protected Object3D createDuplicate() {
        Group g = new Group();
        copyGroupTo(g);
        return g;
    }

    public void addChild(Node child) {
        if (child == null) throw new NullPointerException();
        if (child == this || child.parent != null) {
            if (child.parent == this) return;
            throw new IllegalArgumentException("Child already has a parent");
        }
        children.add(child);
        child.parent = this;
    }

    public void removeChild(Node child) {
        if (child != null && children.remove(child)) {
            child.parent = null;
        }
    }

    public int getChildCount() {
        return children.size();
    }

    public Node getChild(int index) {
        return children.get(index);
    }

    @Override
    public Object3D find(int userID) {
        Object3D r = super.find(userID);
        if (r != null) return r;
        for (int i = 0; i < children.size(); i++) {
            r = children.get(i).find(userID);
            if (r != null) return r;
        }
        return null;
    }

    @Override
    public int animate(int time) {
        int minV = super.animate(time);
        for (int i = 0; i < children.size(); i++) {
            int v = children.get(i).animate(time);
            if (v < minV) minV = v;
        }
        return minV;
    }
}
