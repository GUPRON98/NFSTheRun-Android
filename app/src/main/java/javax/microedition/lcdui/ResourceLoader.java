package javax.microedition.lcdui;

import android.content.Context;
import java.io.InputStream;
import java.io.IOException;
import java.io.File;
import java.io.FileInputStream;

public class ResourceLoader {
    public static Context appContext;

    public static InputStream open(String path) {
        if (path == null) return null;
        if (path.startsWith("/")) {
            path = path.substring(1);
        }
        InputStream is = null;
        if (appContext != null) {
            try {
                is = appContext.getAssets().open(path);
            } catch (IOException ignored) {}
        }
        if (is == null) {
            File f = new File("/data/data/com.termux/files/home/NFSTheRun-Android/app/src/main/assets/" + path);
            if (f.exists()) {
                try {
                    return new FileInputStream(f);
                } catch (Exception ignored) {}
            }
        }
        if (is == null) {
            is = ResourceLoader.class.getClassLoader().getResourceAsStream(path);
        }
        if (is == null) {
            is = ResourceLoader.class.getResourceAsStream("/" + path);
        }
        if (is == null) {
            android.util.Log.w("M3G", "ResourceLoader MISS: " + path);
        }
        return is;
    }

    public static byte[] loadBytes(String path) throws IOException {
        InputStream is = open(path);
        if (is == null) return null;
        try {
            java.io.ByteArrayOutputStream out = new java.io.ByteArrayOutputStream();
            byte[] buf = new byte[4096];
            int n;
            while ((n = is.read(buf)) >= 0) {
                if (n > 0) out.write(buf, 0, n);
            }
            return out.toByteArray();
        } finally {
            try { is.close(); } catch (Exception ignored) {}
        }
    }
}
