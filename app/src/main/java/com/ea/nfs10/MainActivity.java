package com.ea.nfs10;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.SharedPreferences;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Insets;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.Typeface;
import android.os.Build;
import android.os.Bundle;
import android.os.Vibrator;
import android.util.Log;
import android.view.DisplayCutout;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.SurfaceHolder;
import android.view.SurfaceView;
import android.view.View;
import android.view.Window;
import android.view.WindowInsets;
import android.view.WindowInsetsController;
import android.view.WindowManager;
import android.widget.Toast;

import java.util.HashMap;
import java.util.Map;

import javax.microedition.lcdui.ResourceLoader;
import javax.microedition.midlet.MIDlet;

public class MainActivity extends Activity {
    private static final String TAG = "NFSTheRun";
    private static final String PREFS_NAME = "NFS_PREFS_V1";

    private GameView gameView;
    private volatile MIDlet midlet;
    private volatile boolean midletStarted = false;
    private int displayMode = 1; // 1 = Fullscreen Stretch, 0 = Fit Aspect (480x800)
    private boolean showKeypad = false;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);

        requestWindowFeature(Window.FEATURE_NO_TITLE);
        getWindow().setFlags(WindowManager.LayoutParams.FLAG_FULLSCREEN,
                WindowManager.LayoutParams.FLAG_FULLSCREEN);
        getWindow().addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON);

        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) {
            getWindow().setDecorFitsSystemWindows(false);
        }
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.P) {
            WindowManager.LayoutParams lp = getWindow().getAttributes();
            lp.layoutInDisplayCutoutMode = Build.VERSION.SDK_INT >= Build.VERSION_CODES.R
                    ? WindowManager.LayoutParams.LAYOUT_IN_DISPLAY_CUTOUT_MODE_ALWAYS
                    : WindowManager.LayoutParams.LAYOUT_IN_DISPLAY_CUTOUT_MODE_SHORT_EDGES;
            getWindow().setAttributes(lp);
        }

        ResourceLoader.appContext = getApplicationContext();
        System.setProperty("microedition.locale", "en");
        System.setProperty("microedition.platform", "SamsungS8000");

        try {
            java.io.File rmsDir = new java.io.File(getFilesDir(), "rms");
            rmsDir.mkdirs();
        } catch (Exception ignored) {}

        SharedPreferences sp = getSharedPreferences(PREFS_NAME, MODE_PRIVATE);
        displayMode = sp.getInt("display_mode", 1);
        showKeypad = sp.getBoolean("show_keypad", false);

        gameView = new GameView(this);
        setContentView(gameView);
        hideSystemUI();

        new Thread(new Runnable() {
            @Override
            public void run() {
                try {
                    Log.i(TAG, "Initializing com.ea.nfs10.MonkeyApp...");
                    midlet = (MIDlet) Class.forName("com.ea.nfs10.MonkeyApp").getDeclaredConstructor().newInstance();
                    Log.i(TAG, "Starting MonkeyApp.startApp()...");
                    midlet.startApp();
                    midletStarted = true;
                    Log.i(TAG, "MonkeyApp started.");
                } catch (Throwable t) {
                    Log.e(TAG, "FATAL Exception during game startup", t);
                }
            }
        }, "NFSInitThread").start();
    }

    private void hideSystemUI() {
        try {
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) {
                WindowInsetsController controller = getWindow().getInsetsController();
                if (controller != null) {
                    controller.hide(WindowInsets.Type.statusBars() | WindowInsets.Type.navigationBars());
                    controller.setSystemBarsBehavior(WindowInsetsController.BEHAVIOR_SHOW_TRANSIENT_BARS_BY_SWIPE);
                }
            } else if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.KITKAT) {
                getWindow().getDecorView().setSystemUiVisibility(
                        View.SYSTEM_UI_FLAG_LAYOUT_STABLE
                                | View.SYSTEM_UI_FLAG_LAYOUT_HIDE_NAVIGATION
                                | View.SYSTEM_UI_FLAG_LAYOUT_FULLSCREEN
                                | View.SYSTEM_UI_FLAG_HIDE_NAVIGATION
                                | View.SYSTEM_UI_FLAG_FULLSCREEN
                                | View.SYSTEM_UI_FLAG_IMMERSIVE_STICKY);
            }
        } catch (Throwable ignored) {}
    }

    @Override
    public void onWindowFocusChanged(boolean hasFocus) {
        super.onWindowFocusChanged(hasFocus);
        if (hasFocus) hideSystemUI();
    }

    @Override
    protected void onPause() {
        super.onPause();
        if (midlet != null) {
            try { midlet.pauseApp(); } catch (Throwable ignored) {}
        }
    }

    @Override
    protected void onResume() {
        super.onResume();
        hideSystemUI();
        if (midletStarted && midlet != null) {
            new Thread(new Runnable() {
                @Override
                public void run() {
                    try { midlet.startApp(); } catch (Throwable ignored) {}
                }
            }).start();
        }
    }

    @Override
    protected void onDestroy() {
        super.onDestroy();
        if (midlet != null) {
            try { midlet.destroyApp(true); } catch (Throwable ignored) {}
        }
    }

    @Override
    public boolean onKeyDown(int keyCode, KeyEvent event) {
        javax.microedition.lcdui.Canvas c = javax.microedition.lcdui.Canvas.currentInstance;
        if (c != null) {
            int j2me = mapKey(keyCode);
            if (j2me != 0) {
                try { c.keyPressed(j2me); } catch (Throwable ignored) {}
                return true;
            }
        }
        return super.onKeyDown(keyCode, event);
    }

    @Override
    public boolean onKeyUp(int keyCode, KeyEvent event) {
        javax.microedition.lcdui.Canvas c = javax.microedition.lcdui.Canvas.currentInstance;
        if (c != null) {
            int j2me = mapKey(keyCode);
            if (j2me != 0) {
                try { c.keyReleased(j2me); } catch (Throwable ignored) {}
                return true;
            }
        }
        return super.onKeyUp(keyCode, event);
    }

    private static int mapKey(int keyCode) {
        switch (keyCode) {
            case KeyEvent.KEYCODE_DPAD_UP: return -1;
            case KeyEvent.KEYCODE_DPAD_DOWN: return -2;
            case KeyEvent.KEYCODE_DPAD_LEFT: return -3;
            case KeyEvent.KEYCODE_DPAD_RIGHT: return -4;
            case KeyEvent.KEYCODE_DPAD_CENTER:
            case KeyEvent.KEYCODE_ENTER: return -5;
            case KeyEvent.KEYCODE_MENU: return -6;
            case KeyEvent.KEYCODE_BACK: return -7;
            case KeyEvent.KEYCODE_0: return 48;
            case KeyEvent.KEYCODE_1: return 49;
            case KeyEvent.KEYCODE_2: return 50;
            case KeyEvent.KEYCODE_3: return 51;
            case KeyEvent.KEYCODE_4: return 52;
            case KeyEvent.KEYCODE_5: return 53;
            case KeyEvent.KEYCODE_6: return 54;
            case KeyEvent.KEYCODE_7: return 55;
            case KeyEvent.KEYCODE_8: return 56;
            case KeyEvent.KEYCODE_9: return 57;
            default: return 0;
        }
    }

    public void showMenuDialog() {
        runOnUiThread(new Runnable() {
            @Override
            public void run() {
                String[] options = new String[]{
                        "📐 Mode Tampilan: " + (displayMode == 1 ? "Layar Penuh (Stretch)" : "Aspek Asli (480x800)"),
                        "🎮 Keypad Virtual: " + (showKeypad ? "Aktif (D-Pad + OK)" : "Nonaktif (Full Touchscreen)"),
                        "🚪 Keluar Game"
                };
                AlertDialog.Builder builder = new AlertDialog.Builder(MainActivity.this, AlertDialog.THEME_DEVICE_DEFAULT_DARK);
                builder.setTitle("🏎️ NFS THE RUN");
                builder.setItems(options, new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface dialog, int which) {
                        if (which == 0) {
                            displayMode = (displayMode == 1) ? 0 : 1;
                            getSharedPreferences(PREFS_NAME, MODE_PRIVATE).edit().putInt("display_mode", displayMode).apply();
                            if (gameView != null) gameView.setDisplayMode(displayMode);
                            Toast.makeText(MainActivity.this, displayMode == 1 ? "Layar Penuh Aktif" : "Aspek Asli 480x800 Aktif", Toast.LENGTH_SHORT).show();
                        } else if (which == 1) {
                            showKeypad = !showKeypad;
                            getSharedPreferences(PREFS_NAME, MODE_PRIVATE).edit().putBoolean("show_keypad", showKeypad).apply();
                            if (gameView != null) gameView.setShowKeypad(showKeypad);
                            Toast.makeText(MainActivity.this, showKeypad ? "Keypad Virtual Aktif" : "Touchscreen Penuh", Toast.LENGTH_SHORT).show();
                        } else if (which == 2) {
                            finish();
                        }
                    }
                });
                builder.setNegativeButton("Tutup", null);
                builder.show();
            }
        });
    }

    private static class VBtn {
        final RectF rect = new RectF();
        final String label;
        final int keyCode;
        final int style;
        boolean pressed = false;

        VBtn(String label, int keyCode, int style) {
            this.label = label;
            this.keyCode = keyCode;
            this.style = style;
        }
    }

    private static class GameView extends SurfaceView implements SurfaceHolder.Callback, Runnable {
        private final MainActivity activity;
        private final SurfaceHolder holder;
        private Vibrator vibrator;
        private Thread renderThread;
        private volatile boolean running = false;

        private final Paint bitmapPaint = new Paint(Paint.FILTER_BITMAP_FLAG);
        private final Paint blackPaint = new Paint();
        private final Paint btnBgPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint btnBorderPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint textPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint padBgPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint padPressPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint padBorderPaint = new Paint(Paint.ANTI_ALIAS_FLAG);

        private final Rect srcRect = new Rect(0, 0, 240, 400);
        private final RectF rectGame = new RectF();
        private final RectF rectOpsiBtn = new RectF();

        private int displayMode;
        private boolean showKeypad;
        private float safeLeft = 0f, safeTop = 0f, safeRight = 0f, safeBottom = 0f;
        private int touchPointerId = -1;
        private final Map<Integer, VBtn> pointerMap = new HashMap<>();

        private final VBtn[] padButtons = new VBtn[]{
                new VBtn("▲", -1, 0),
                new VBtn("▼", -2, 0),
                new VBtn("◀", -3, 0),
                new VBtn("▶", -4, 0),
                new VBtn("OK/NITRO", -5, 1),
                new VBtn("OPT", -6, 2),
                new VBtn("BACK", -7, 2)
        };

        public GameView(MainActivity activity) {
            super(activity);
            this.activity = activity;
            this.holder = getHolder();
            this.holder.addCallback(this);

            SharedPreferences sp = activity.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE);
            this.displayMode = sp.getInt("display_mode", 1);
            this.showKeypad = sp.getBoolean("show_keypad", false);

            try {
                this.vibrator = (Vibrator) activity.getSystemService(Context.VIBRATOR_SERVICE);
            } catch (Throwable ignored) {}

            blackPaint.setColor(Color.BLACK);
            btnBgPaint.setColor(0xAA0F172A);
            btnBorderPaint.setStyle(Paint.Style.STROKE);
            btnBorderPaint.setStrokeWidth(2f);
            btnBorderPaint.setColor(0xCCF97316);

            textPaint.setColor(Color.WHITE);
            textPaint.setTypeface(Typeface.create(Typeface.DEFAULT, Typeface.BOLD));
            textPaint.setTextAlign(Paint.Align.CENTER);

            padBgPaint.setColor(0x991E293B);
            padPressPaint.setColor(0xDDF97316);
            padBorderPaint.setStyle(Paint.Style.STROKE);
            padBorderPaint.setStrokeWidth(2f);
            padBorderPaint.setColor(0xAAFB923C);

            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.P) {
                setOnApplyWindowInsetsListener(new View.OnApplyWindowInsetsListener() {
                    @Override
                    public WindowInsets onApplyWindowInsets(View v, WindowInsets insets) {
                        int l = 0, t = 0, r = 0, b = 0;
                        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) {
                            Insets cutout = insets.getInsetsIgnoringVisibility(WindowInsets.Type.displayCutout());
                            l = cutout.left; t = cutout.top; r = cutout.right; b = cutout.bottom;
                        } else {
                            DisplayCutout dc = insets.getDisplayCutout();
                            if (dc != null) {
                                l = dc.getSafeInsetLeft(); t = dc.getSafeInsetTop();
                                r = dc.getSafeInsetRight(); b = dc.getSafeInsetBottom();
                            }
                        }
                        if (l != safeLeft || t != safeTop || r != safeRight || b != safeBottom) {
                            safeLeft = l; safeTop = t; safeRight = r; safeBottom = b;
                            updateLayout(getWidth(), getHeight());
                        }
                        return insets;
                    }
                });
            }
        }

        public void setDisplayMode(int mode) {
            this.displayMode = mode;
            updateLayout(getWidth(), getHeight());
        }

        public void setShowKeypad(boolean show) {
            this.showKeypad = show;
            updateLayout(getWidth(), getHeight());
        }

        private void updateLayout(int w, int h) {
            if (w <= 0 || h <= 0) return;
            float density = getResources().getDisplayMetrics().density;

            if (displayMode == 1) {
                rectGame.set(0, 0, w, h);
            } else {
                float availW = Math.max(1f, w - safeLeft - safeRight);
                float availH = Math.max(1f, h - safeTop - safeBottom);
                float scale = Math.min(availW / 480f, availH / 800f);
                float dw = 480f * scale;
                float dh = 800f * scale;
                float dx = safeLeft + (availW - dw) / 2f;
                float dy = safeTop + (availH - dh) / 2f;
                rectGame.set(dx, dy, dx + dw, dy + dh);
            }

            float btnW = 64f * density;
            float btnH = 26f * density;
            float rEdge = w - safeRight - 10f * density;
            float tEdge = Math.max(safeTop + 8f * density, h * 0.145f);
            rectOpsiBtn.set(rEdge - btnW, tEdge, rEdge, tEdge + btnH);
            textPaint.setTextSize(11f * density);

            float padBottom = h - safeBottom - 16f * density;
            float dSize = 46f * density;
            float cx = safeLeft + 18f * density + dSize * 1.5f;
            float cy = padBottom - dSize * 1.5f;
            padButtons[0].rect.set(cx - dSize * 0.5f, cy - dSize * 1.5f, cx + dSize * 0.5f, cy - dSize * 0.5f);
            padButtons[1].rect.set(cx - dSize * 0.5f, cy + dSize * 0.5f, cx + dSize * 0.5f, cy + dSize * 1.5f);
            padButtons[2].rect.set(cx - dSize * 1.5f, cy - dSize * 0.5f, cx - dSize * 0.5f, cy + dSize * 0.5f);
            padButtons[3].rect.set(cx + dSize * 0.5f, cy - dSize * 0.5f, cx + dSize * 1.5f, cy + dSize * 0.5f);

            float okW = 92f * density;
            float okH = 48f * density;
            float okR = w - safeRight - 16f * density;
            padButtons[4].rect.set(okR - okW, cy - okH * 0.7f, okR, cy + okH * 0.3f);

            float softW = (okW - 6f * density) * 0.5f;
            float softH = 30f * density;
            float softY = padButtons[4].rect.bottom + 8f * density;
            padButtons[5].rect.set(padButtons[4].rect.left, softY, padButtons[4].rect.left + softW, softY + softH);
            padButtons[6].rect.set(padButtons[4].rect.right - softW, softY, padButtons[4].rect.right, softY + softH);
        }

        @Override
        public void surfaceCreated(SurfaceHolder holder) {
            running = true;
            renderThread = new Thread(this, "NFSRenderThread");
            renderThread.start();
        }

        @Override
        public void surfaceChanged(SurfaceHolder holder, int format, int width, int height) {
            updateLayout(width, height);
        }

        @Override
        public void surfaceDestroyed(SurfaceHolder holder) {
            running = false;
            try {
                if (renderThread != null) renderThread.join(300);
            } catch (InterruptedException ignored) {}
        }

        @Override
        public void run() {
            while (running) {
                Canvas c = null;
                try {
                    c = holder.lockCanvas();
                    if (c != null) {
                        c.drawRect(0, 0, getWidth(), getHeight(), blackPaint);
                        Bitmap bm = javax.microedition.lcdui.Canvas.displayBitmap;
                        if (bm != null) {
                            synchronized (javax.microedition.lcdui.Canvas.renderLock) {
                                srcRect.set(0, 0, bm.getWidth(), bm.getHeight());
                                c.drawBitmap(bm, srcRect, rectGame, bitmapPaint);
                            }
                        }
                        if (showKeypad) {
                            for (VBtn b : padButtons) {
                                c.drawRoundRect(b.rect, 14f, 14f, b.pressed ? padPressPaint : padBgPaint);
                                c.drawRoundRect(b.rect, 14f, 14f, padBorderPaint);
                                float ty = b.rect.centerY() - ((textPaint.descent() + textPaint.ascent()) / 2f);
                                c.drawText(b.label, b.rect.centerX(), ty, textPaint);
                            }
                        }
                        c.drawRoundRect(rectOpsiBtn, 12f, 12f, btnBgPaint);
                        c.drawRoundRect(rectOpsiBtn, 12f, 12f, btnBorderPaint);
                        float ty = rectOpsiBtn.centerY() - ((textPaint.descent() + textPaint.ascent()) / 2f);
                        c.drawText("⚙ OPSI", rectOpsiBtn.centerX(), ty, textPaint);
                    }
                } catch (Throwable t) {
                    Log.e(TAG, "Render error", t);
                } finally {
                    if (c != null) {
                        try { holder.unlockCanvasAndPost(c); } catch (Throwable ignored) {}
                    }
                }
                try { Thread.sleep(16); } catch (InterruptedException ignored) {}
            }
        }

        private VBtn findPadButton(float x, float y) {
            if (!showKeypad) return null;
            for (VBtn b : padButtons) {
                if (x >= b.rect.left - 8f && x <= b.rect.right + 8f &&
                    y >= b.rect.top - 8f && y <= b.rect.bottom + 8f) {
                    return b;
                }
            }
            return null;
        }

        private int mapX(float tx) {
            if (rectGame.width() <= 0) return 0;
            return Math.max(0, Math.min(239, Math.round((tx - rectGame.left) * 240f / rectGame.width())));
        }

        private int mapY(float ty) {
            if (rectGame.height() <= 0) return 0;
            return Math.max(0, Math.min(399, Math.round((ty - rectGame.top) * 400f / rectGame.height())));
        }

        @Override
        public boolean onTouchEvent(MotionEvent event) {
            int action = event.getActionMasked();
            int pointerIndex = event.getActionIndex();
            int pointerId = event.getPointerId(pointerIndex);
            float tx = event.getX(pointerIndex);
            float ty = event.getY(pointerIndex);

            if ((action == MotionEvent.ACTION_DOWN || action == MotionEvent.ACTION_POINTER_DOWN) &&
                    tx >= rectOpsiBtn.left - 8f && tx <= rectOpsiBtn.right + 8f &&
                    ty >= rectOpsiBtn.top - 8f && ty <= rectOpsiBtn.bottom + 8f) {
                if (vibrator != null) try { vibrator.vibrate(20); } catch (Throwable ignored) {}
                activity.showMenuDialog();
                return true;
            }

            javax.microedition.lcdui.Canvas c = javax.microedition.lcdui.Canvas.currentInstance;
            if (c == null) return true;

            try {
                if (action == MotionEvent.ACTION_DOWN || action == MotionEvent.ACTION_POINTER_DOWN) {
                    VBtn btn = findPadButton(tx, ty);
                    if (btn != null) {
                        btn.pressed = true;
                        pointerMap.put(pointerId, btn);
                        if (vibrator != null) try { vibrator.vibrate(15); } catch (Throwable ignored) {}
                        c.keyPressed(btn.keyCode);
                        return true;
                    }
                    touchPointerId = pointerId;
                    c.pointerPressed(mapX(tx), mapY(ty));
                } else if (action == MotionEvent.ACTION_MOVE) {
                    if (touchPointerId != -1) {
                        int idx = event.findPointerIndex(touchPointerId);
                        if (idx >= 0) {
                            c.pointerDragged(mapX(event.getX(idx)), mapY(event.getY(idx)));
                        }
                    }
                } else if (action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_POINTER_UP || action == MotionEvent.ACTION_CANCEL) {
                    VBtn btn = pointerMap.remove(pointerId);
                    if (btn != null) {
                        btn.pressed = false;
                        c.keyReleased(btn.keyCode);
                        return true;
                    }
                    if (pointerId == touchPointerId) {
                        touchPointerId = -1;
                        c.pointerReleased(mapX(tx), mapY(ty));
                    }
                }
            } catch (Throwable ignored) {}
            return true;
        }
    }
}
