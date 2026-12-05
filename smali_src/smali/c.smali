.class public final Lc;
.super Laj;


# direct methods
.method public constructor <init>(II)V
    .locals 0

    invoke-direct {p0, p1, p2}, Laj;-><init>(II)V

    return-void
.end method


# virtual methods
.method public final a(Ljavax/microedition/lcdui/Graphics;)V
    .locals 8

    invoke-static {}, Laf;->f()Laf;

    move-result-object v0

    const/16 v1, 0x48

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lah;->c(II)I

    move-result v3

    invoke-static {v1, v2}, Lah;->d(II)I

    move-result v4

    const/4 v5, 0x0

    :goto_0
    invoke-virtual {v0}, Laf;->n()I

    move-result v6

    if-gt v5, v6, :cond_1

    const/4 v6, 0x0

    :goto_1
    invoke-virtual {v0}, Laf;->o()I

    move-result v7

    if-gt v6, v7, :cond_0

    invoke-static {p1, v1, v2, v5, v6}, Lah;->a(Ljavax/microedition/lcdui/Graphics;IIII)V

    add-int/2addr v6, v4

    goto :goto_1

    :cond_0
    add-int/2addr v5, v3

    goto :goto_0

    :cond_1
    return-void
.end method
