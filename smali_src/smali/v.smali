.class public final Lv;
.super Ljava/lang/Object;

# interfaces
.implements Lm;
.implements Lq;


# instance fields
.field private c:[Ljava/lang/Object;

.field private d:[S

.field private e:Le;

.field private h:I

.field private i:[Le;

.field private j:Le;

.field private k:[Le;

.field private l:I


# direct methods
.method public constructor <init>()V
    .locals 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iget-object v0, p0, Lv;->i:[Le;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const/16 v0, 0xa

    new-array v2, v0, [Le;

    iput-object v2, p0, Lv;->i:[Le;

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    iget-object v3, p0, Lv;->i:[Le;

    new-instance v4, Le;

    invoke-direct {v4}, Le;-><init>()V

    aput-object v4, v3, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    const/16 v0, 0x19

    new-array v2, v0, [Le;

    iput-object v2, p0, Lv;->k:[Le;

    :goto_1
    if-ge v1, v0, :cond_1

    iget-object v2, p0, Lv;->k:[Le;

    new-instance v3, Le;

    const/16 v4, 0x3e8

    invoke-direct {v3, v4}, Le;-><init>(I)V

    aput-object v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_1
    return-void
.end method


# virtual methods
.method public final a(I)I
    .locals 1

    iget-object v0, p0, Lv;->c:[Ljava/lang/Object;

    aget-object p1, v0, p1

    invoke-static {p1}, Lw;->a(Ljava/lang/Object;)V

    invoke-static {}, Lw;->c()I

    move-result p1

    return p1
.end method

.method public final a(Le;I)I
    .locals 1

    iget-object v0, p0, Lv;->c:[Ljava/lang/Object;

    aget-object p2, v0, p2

    invoke-static {p2}, Lw;->a(Ljava/lang/Object;)V

    invoke-static {p1}, Lw;->a(Le;)I

    move-result p1

    return p1
.end method

.method public final a(Le;II)I
    .locals 1

    iget-object v0, p0, Lv;->c:[Ljava/lang/Object;

    aget-object p2, v0, p2

    invoke-static {p2}, Lw;->a(Ljava/lang/Object;)V

    invoke-virtual {p1}, Le;->a()Le;

    move-result-object p1

    iput-object p1, p0, Lv;->e:Le;

    iget-object p1, p0, Lv;->e:Le;

    iget-object p2, p0, Lv;->d:[S

    const/16 v0, 0x7c

    invoke-static {p1, p2, p3, v0}, Lw;->a(Le;[SIS)[S

    iget-object p1, p0, Lv;->d:[S

    const/4 p2, 0x0

    aget-short p1, p1, p2

    return p1
.end method

.method public final a(II)V
    .locals 8

    iget-object v0, p0, Lv;->c:[Ljava/lang/Object;

    const/4 v1, 0x2

    aget-object v0, v0, v1

    invoke-static {v0}, Lw;->a(Ljava/lang/Object;)V

    iget-object v1, p0, Lv;->e:Le;

    iget-object v2, p0, Lv;->d:[S

    iget-object v0, p0, Lv;->d:[S

    const/4 v3, 0x0

    aget-short v4, v0, v3

    const/4 v7, 0x4

    const/4 v3, 0x1

    move v5, p1

    move v6, p2

    invoke-static/range {v1 .. v7}, Lw;->a(Le;[SIIIII)V

    return-void
.end method

.method public final a(IIIII)V
    .locals 7

    const/4 v0, -0x1

    if-eq p1, v0, :cond_0

    invoke-virtual {p0, p1}, Lv;->b(I)Le;

    move-result-object v2

    iget-object p1, p0, Lv;->c:[Ljava/lang/Object;

    aget-object p1, p1, p2

    invoke-static {p1}, Lw;->a(Ljava/lang/Object;)V

    move-object v1, p0

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    invoke-virtual/range {v1 .. v6}, Lv;->a(Le;IIII)V

    :cond_0
    return-void
.end method

.method public final a(IIIIII)V
    .locals 7

    iget-object v0, p0, Lv;->c:[Ljava/lang/Object;

    aget-object p1, v0, p1

    invoke-static {p1}, Lw;->a(Ljava/lang/Object;)V

    and-int/lit8 p1, p4, 0x2

    if-eqz p1, :cond_0

    invoke-static {}, Lw;->c()I

    move-result p1

    invoke-static {}, Lw;->b()I

    move-result v0

    add-int/2addr p1, v0

    mul-int p1, p1, p6

    shr-int/lit8 p1, p1, 0x1

    sub-int/2addr p3, p1

    xor-int/lit8 p4, p4, 0x2

    :cond_0
    move v5, p3

    move v6, p4

    iget-object p1, p0, Lv;->d:[S

    const/4 p3, 0x0

    aget-short p1, p1, p3

    sub-int/2addr p1, p5

    invoke-static {p1, p6}, Ljava/lang/Math;->min(II)I

    move-result v3

    iget-object v0, p0, Lv;->e:Le;

    iget-object v1, p0, Lv;->d:[S

    add-int/lit8 v2, p5, 0x1

    move v4, p2

    invoke-static/range {v0 .. v6}, Lw;->a(Le;[SIIIII)V

    return-void
.end method

.method public final a(Le;)V
    .locals 1

    iget-object v0, p0, Lv;->j:Le;

    invoke-virtual {v0, p1}, Le;->a(Le;)Le;

    return-void
.end method

.method public final a(Le;IIII)V
    .locals 1

    if-eqz p1, :cond_1

    iget-object v0, p0, Lv;->c:[Ljava/lang/Object;

    aget-object p2, v0, p2

    invoke-static {p2}, Lw;->a(Ljava/lang/Object;)V

    and-int/lit8 p2, p5, 0x2

    if-eqz p2, :cond_0

    invoke-static {}, Lw;->c()I

    move-result p2

    invoke-static {}, Lw;->b()I

    move-result v0

    sub-int/2addr p2, v0

    shr-int/lit8 p2, p2, 0x1

    sub-int/2addr p4, p2

    and-int/lit8 p5, p5, -0x3

    :cond_0
    invoke-static {p1, p3, p4, p5}, Lw;->a(Le;III)V

    :cond_1
    return-void
.end method

.method public final a(Le;[SIIII)V
    .locals 7

    iget-object v0, p0, Lv;->c:[Ljava/lang/Object;

    aget-object p3, v0, p3

    invoke-static {p3}, Lw;->a(Ljava/lang/Object;)V

    const/4 p3, 0x0

    aget-short v3, p2, p3

    const/4 v2, 0x1

    move-object v0, p1

    move-object v1, p2

    move v4, p4

    move v5, p5

    move v6, p6

    invoke-static/range {v0 .. v6}, Lw;->a(Le;[SIIIII)V

    return-void
.end method

.method public final a()Z
    .locals 11

    invoke-static {}, Laf;->f()Laf;

    move-result-object v0

    invoke-virtual {v0}, Laf;->c()Lag;

    move-result-object v1

    const/16 v2, 0x6e

    invoke-virtual {v1, v2}, Lag;->d(I)[B

    move-result-object v2

    invoke-static {v2}, Lw;->a([B)I

    invoke-virtual {v0}, Laf;->D()I

    move-result v2

    const/4 v3, 0x0

    add-int/2addr v2, v3

    invoke-static {v2}, Lw;->c(I)I

    move-result v4

    const/4 v5, 0x1

    if-gez v4, :cond_0

    const/4 v4, 0x0

    const/4 v6, 0x1

    goto :goto_0

    :cond_0
    const/4 v6, 0x0

    :goto_0
    sget-object v7, Ls;->f_:[S

    array-length v7, v7

    new-array v8, v7, [Ljava/lang/Object;

    iput-object v8, p0, Lv;->c:[Ljava/lang/Object;

    :goto_1
    if-ge v3, v7, :cond_1

    sget-object v9, Ls;->b:[S

    aget-short v9, v9, v3

    invoke-static {v9}, Lag;->b(I)Ljavax/microedition/lcdui/Image;

    move-result-object v9

    sget-object v10, Ls;->f_:[S

    aget-short v10, v10, v3

    invoke-virtual {v1, v10}, Lag;->d(I)[B

    move-result-object v10

    invoke-static {v9, v10}, Lw;->a(Ljavax/microedition/lcdui/Image;[B)Ljava/lang/Object;

    move-result-object v9

    aput-object v9, v8, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_1
    invoke-static {}, Laf;->f()Laf;

    move-result-object v1

    invoke-virtual {v1, v4}, Laf;->h(I)V

    invoke-static {v4}, Lw;->b(I)Z

    invoke-static {v5}, Lw;->a(I)I

    const/4 v1, 0x2

    invoke-static {v1}, Lw;->a(I)I

    const/4 v1, 0x0

    iput-object v1, p0, Lv;->e:Le;

    invoke-virtual {v0, v2}, Laf;->h(I)V

    return v6
.end method

.method public final b()Le;
    .locals 3

    iget v0, p0, Lv;->l:I

    add-int/lit8 v0, v0, 0x1

    const/16 v1, 0x19

    const/4 v2, 0x0

    if-lt v0, v1, :cond_0

    const/4 v0, 0x0

    :cond_0
    iget-object v1, p0, Lv;->k:[Le;

    aget-object v1, v1, v0

    iput-object v1, p0, Lv;->j:Le;

    iget-object v1, p0, Lv;->j:Le;

    invoke-virtual {v1, v2}, Le;->c(I)V

    iput v0, p0, Lv;->l:I

    iget-object v0, p0, Lv;->j:Le;

    return-object v0
.end method

.method public final b(I)Le;
    .locals 3

    if-ltz p1, :cond_1

    iget-object v0, p0, Lv;->i:[Le;

    iget v1, p0, Lv;->h:I

    aget-object v0, v0, v1

    iget v1, p0, Lv;->h:I

    const/4 v2, 0x1

    add-int/2addr v1, v2

    rem-int/lit8 v1, v1, 0xa

    iput v1, p0, Lv;->h:I

    if-gt p1, v2, :cond_0

    invoke-static {}, Lw;->d()I

    move-result v1

    invoke-static {v1, p1, v0}, Lw;->a(IILe;)Le;

    move-result-object p1

    return-object p1

    :cond_0
    invoke-static {p1, v0}, Lw;->a(ILe;)Le;

    move-result-object p1

    return-object p1

    :cond_1
    new-instance p1, Le;

    const-string v0, ""

    invoke-direct {p1, v0}, Le;-><init>(Ljava/lang/String;)V

    return-object p1
.end method

.method public final c(I)I
    .locals 2

    iget-object v0, p0, Lv;->c:[Ljava/lang/Object;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-static {v0}, Lw;->a(Ljava/lang/Object;)V

    invoke-virtual {p0, p1}, Lv;->b(I)Le;

    move-result-object p1

    invoke-static {p1}, Lw;->a(Le;)I

    move-result p1

    return p1
.end method

.method public final c()V
    .locals 2

    const/16 v0, 0xff

    new-array v0, v0, [S

    iput-object v0, p0, Lv;->d:[S

    iget-object v0, p0, Lv;->d:[S

    const/4 v1, 0x0

    aput-short v1, v0, v1

    return-void
.end method

.method public final d(I)V
    .locals 1

    iget-object v0, p0, Lv;->j:Le;

    invoke-virtual {p0, p1}, Lv;->b(I)Le;

    move-result-object p1

    invoke-virtual {v0, p1}, Le;->a(Le;)Le;

    return-void
.end method

.method public final d()[Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lv;->c:[Ljava/lang/Object;

    return-object v0
.end method

.method public final e(I)V
    .locals 6

    iget-object v0, p0, Lv;->j:Le;

    invoke-virtual {v0}, Le;->b()I

    move-result v1

    if-nez p1, :cond_0

    add-int/lit8 p1, v1, 0x1

    invoke-virtual {v0, p1}, Le;->c(I)V

    const/16 p1, 0x30

    invoke-virtual {v0, v1, p1}, Le;->a(IC)V

    return-void

    :cond_0
    if-gez p1, :cond_1

    add-int/lit8 v2, v1, 0x1

    invoke-virtual {v0, v2}, Le;->c(I)V

    const/16 v3, 0x2d

    invoke-virtual {v0, v1, v3}, Le;->a(IC)V

    neg-int p1, p1

    move v1, v2

    :cond_1
    const v2, 0x3b9aca00

    const/4 v3, 0x0

    :goto_0
    if-lez v2, :cond_4

    div-int v4, p1, v2

    if-nez v4, :cond_2

    if-eqz v3, :cond_3

    :cond_2
    add-int/lit8 v3, v1, 0x1

    invoke-virtual {v0, v3}, Le;->c(I)V

    add-int/lit8 v5, v4, 0x30

    int-to-char v5, v5

    invoke-virtual {v0, v1, v5}, Le;->a(IC)V

    const/4 v1, 0x1

    move v1, v3

    const/4 v3, 0x1

    :cond_3
    mul-int v4, v4, v2

    sub-int/2addr p1, v4

    div-int/lit8 v2, v2, 0xa

    goto :goto_0

    :cond_4
    return-void
.end method
