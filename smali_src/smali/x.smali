.class final Lx;
.super Ljava/util/TimerTask;


# instance fields
.field private a:J

.field private final b:Laf;


# direct methods
.method constructor <init>(Laf;)V
    .locals 2

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    iput-object p1, p0, Lx;->b:Laf;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lx;->a:J

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    iget-object v0, p0, Lx;->b:Laf;

    invoke-static {v0}, Laf;->a(Laf;)Z

    move-result v0

    iget-object v1, p0, Lx;->b:Laf;

    if-nez v0, :cond_0

    invoke-static {v1}, Laf;->b(Laf;)Lcom/ea/nfs10/MonkeyApp;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/ea/nfs10/MonkeyApp;->destroyApp(Z)V

    return-void

    :cond_0
    invoke-static {v1}, Laf;->c(Laf;)Z

    move-result v0

    if-nez v0, :cond_2

    invoke-static {}, Laf;->aY()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lx;->b:Laf;

    iget-wide v2, v2, Laf;->J:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0xbb8

    cmp-long v4, v0, v2

    if-lez v4, :cond_1

    iget-object v0, p0, Lx;->b:Laf;

    invoke-static {v0}, Laf;->d(Laf;)Lh;

    move-result-object v0

    iget v0, v0, Lh;->g:I

    const/16 v1, 0x1c

    if-eq v0, v1, :cond_1

    iget-object v0, p0, Lx;->b:Laf;

    invoke-virtual {v0}, Laf;->k()V

    iget-object v0, p0, Lx;->b:Laf;

    invoke-virtual {v0}, Laf;->l()V

    :cond_1
    iget-object v0, p0, Lx;->b:Laf;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iput-wide v1, v0, Laf;->J:J

    invoke-static {}, Laf;->aZ()Z

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lx;->b:Laf;

    iget-wide v3, p0, Lx;->a:J

    sub-long v3, v0, v3

    long-to-int v4, v3

    invoke-virtual {v2, v4}, Laf;->a(I)V

    iput-wide v0, p0, Lx;->a:J

    iget-object v0, p0, Lx;->b:Laf;

    invoke-virtual {v0}, Ljavax/microedition/lcdui/Canvas;->repaint()V

    :cond_2
    return-void
.end method
