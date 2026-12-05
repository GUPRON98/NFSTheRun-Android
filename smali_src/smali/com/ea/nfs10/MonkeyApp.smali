.class public final Lcom/ea/nfs10/MonkeyApp;
.super Ljavax/microedition/midlet/MIDlet;


# static fields
.field private static c:Ljavax/microedition/lcdui/Display;


# instance fields
.field private a:Z

.field private b:Laf;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljavax/microedition/midlet/MIDlet;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/ea/nfs10/MonkeyApp;->a:Z

    iput-boolean v0, p0, Lcom/ea/nfs10/MonkeyApp;->a:Z

    invoke-static {p0}, Ljavax/microedition/lcdui/Display;->getDisplay(Ljavax/microedition/midlet/MIDlet;)Ljavax/microedition/lcdui/Display;

    move-result-object v0

    sput-object v0, Lcom/ea/nfs10/MonkeyApp;->c:Ljavax/microedition/lcdui/Display;

    invoke-static {p0}, Laf;->a(Lcom/ea/nfs10/MonkeyApp;)V

    invoke-static {}, Laf;->f()Laf;

    move-result-object v0

    iput-object v0, p0, Lcom/ea/nfs10/MonkeyApp;->b:Laf;

    return-void
.end method


# virtual methods
.method public final destroyApp(Z)V
    .locals 0

    iget-object p1, p0, Lcom/ea/nfs10/MonkeyApp;->b:Laf;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/ea/nfs10/MonkeyApp;->b:Laf;

    invoke-virtual {p1}, Laf;->h()V

    :cond_0
    invoke-virtual {p0}, Ljavax/microedition/midlet/MIDlet;->notifyDestroyed()V

    return-void
.end method

.method public final pauseApp()V
    .locals 1

    iget-object v0, p0, Lcom/ea/nfs10/MonkeyApp;->b:Laf;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/ea/nfs10/MonkeyApp;->b:Laf;

    invoke-virtual {v0}, Laf;->k()V

    :cond_0
    return-void
.end method

.method public final startApp()V
    .locals 3

    iget-object v0, p0, Lcom/ea/nfs10/MonkeyApp;->b:Laf;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljavax/microedition/lcdui/Canvas;->setFullScreenMode(Z)V

    sget-object v2, Lcom/ea/nfs10/MonkeyApp;->c:Ljavax/microedition/lcdui/Display;

    invoke-virtual {v2, v0}, Ljavax/microedition/lcdui/Display;->setCurrent(Ljavax/microedition/lcdui/Displayable;)V

    invoke-virtual {v0, v1}, Ljavax/microedition/lcdui/Canvas;->setFullScreenMode(Z)V

    iget-boolean v2, p0, Lcom/ea/nfs10/MonkeyApp;->a:Z

    if-nez v2, :cond_0

    invoke-virtual {v0}, Laf;->g()V

    iput-boolean v1, p0, Lcom/ea/nfs10/MonkeyApp;->a:Z

    invoke-virtual {v0}, Laf;->i()V

    :cond_0
    invoke-virtual {v0}, Laf;->m()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Laf;->l()V

    :cond_1
    return-void
.end method
