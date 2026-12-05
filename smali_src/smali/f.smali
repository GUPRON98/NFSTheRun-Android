.class public final Lf;
.super Ljava/lang/Object;


# instance fields
.field a:I

.field private b:I

.field private c:I

.field private d:I


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Lf;->b:I

    iput v0, p0, Lf;->b:I

    const/4 v0, 0x0

    iput v0, p0, Lf;->c:I

    iput v0, p0, Lf;->d:I

    iput v0, p0, Lf;->a:I

    return-void
.end method


# virtual methods
.method public final a(II)V
    .locals 2

    and-int/lit8 v0, p2, 0x10

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget v0, p0, Lf;->b:I

    if-eq v0, p1, :cond_2

    :goto_0
    iput p1, p0, Lf;->b:I

    iget p1, p0, Lf;->a:I

    and-int/lit8 p1, p1, 0x8

    if-eqz p1, :cond_1

    iget p1, p0, Lf;->b:I

    invoke-static {p1}, Lah;->a(I)I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lf;->c:I

    goto :goto_1

    :cond_1
    iput v1, p0, Lf;->c:I

    :goto_1
    iput v1, p0, Lf;->d:I

    goto :goto_2

    :cond_2
    iget p1, p0, Lf;->c:I

    iget v0, p0, Lf;->b:I

    invoke-static {v0}, Lah;->a(I)I

    move-result v0

    if-lt p1, v0, :cond_3

    iput v1, p0, Lf;->c:I

    goto :goto_2

    :cond_3
    iget p1, p0, Lf;->c:I

    if-gez p1, :cond_4

    iget p1, p0, Lf;->b:I

    invoke-static {p1}, Lah;->a(I)I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lf;->c:I

    :cond_4
    :goto_2
    and-int/lit8 p1, p2, 0xc

    or-int/lit8 p1, p1, 0x3

    iput p1, p0, Lf;->a:I

    return-void
.end method

.method public final a(Ljavax/microedition/lcdui/Graphics;II)V
    .locals 2

    iget v0, p0, Lf;->b:I

    if-ltz v0, :cond_0

    iget v0, p0, Lf;->b:I

    iget v1, p0, Lf;->c:I

    invoke-static {p1, v0, v1, p2, p3}, Lah;->a(Ljavax/microedition/lcdui/Graphics;IIII)V

    :cond_0
    return-void
.end method

.method public final a()Z
    .locals 1

    iget v0, p0, Lf;->a:I

    and-int/lit8 v0, v0, 0x2

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public final a(I)Z
    .locals 4

    iget v0, p0, Lf;->a:I

    and-int/lit8 v0, v0, 0x2

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    iget v0, p0, Lf;->d:I

    add-int/2addr v0, p1

    iput v0, p0, Lf;->d:I

    iget p1, p0, Lf;->d:I

    iget v0, p0, Lf;->b:I

    iget v2, p0, Lf;->c:I

    invoke-static {v0, v2}, Lah;->b(II)S

    move-result v0

    if-le p1, v0, :cond_8

    iget p1, p0, Lf;->a:I

    and-int/lit8 p1, p1, 0x8

    iget v0, p0, Lf;->d:I

    const/4 v2, 0x1

    if-eqz p1, :cond_4

    iget p1, p0, Lf;->b:I

    iget v3, p0, Lf;->c:I

    invoke-static {p1, v3}, Lah;->b(II)S

    move-result p1

    sub-int/2addr v0, p1

    iput v0, p0, Lf;->d:I

    iget p1, p0, Lf;->d:I

    if-gez p1, :cond_1

    iput v1, p0, Lf;->d:I

    :cond_1
    iget p1, p0, Lf;->c:I

    sub-int/2addr p1, v2

    iput p1, p0, Lf;->c:I

    iget p1, p0, Lf;->c:I

    if-gtz p1, :cond_3

    iget p1, p0, Lf;->a:I

    and-int/lit8 p1, p1, 0x4

    if-eqz p1, :cond_2

    iget p1, p0, Lf;->b:I

    invoke-static {p1}, Lah;->a(I)I

    move-result p1

    sub-int/2addr p1, v2

    iput p1, p0, Lf;->c:I

    goto :goto_0

    :cond_2
    iput v1, p0, Lf;->c:I

    iget p1, p0, Lf;->a:I

    and-int/lit8 p1, p1, -0x3

    iput p1, p0, Lf;->a:I

    :cond_3
    :goto_0
    return v2

    :cond_4
    iget p1, p0, Lf;->b:I

    iget v3, p0, Lf;->c:I

    invoke-static {p1, v3}, Lah;->b(II)S

    move-result p1

    sub-int/2addr v0, p1

    iput v0, p0, Lf;->d:I

    iget p1, p0, Lf;->d:I

    if-gez p1, :cond_5

    iput v1, p0, Lf;->d:I

    :cond_5
    iget p1, p0, Lf;->c:I

    add-int/2addr p1, v2

    iput p1, p0, Lf;->c:I

    iget p1, p0, Lf;->c:I

    iget v0, p0, Lf;->b:I

    invoke-static {v0}, Lah;->a(I)I

    move-result v0

    if-lt p1, v0, :cond_7

    iget p1, p0, Lf;->a:I

    and-int/lit8 p1, p1, 0x4

    if-eqz p1, :cond_6

    iput v1, p0, Lf;->c:I

    goto :goto_1

    :cond_6
    iget p1, p0, Lf;->b:I

    invoke-static {p1}, Lah;->a(I)I

    move-result p1

    sub-int/2addr p1, v2

    iput p1, p0, Lf;->c:I

    iget p1, p0, Lf;->a:I

    and-int/lit8 p1, p1, -0x3

    iput p1, p0, Lf;->a:I

    :cond_7
    :goto_1
    return v2

    :cond_8
    return v1
.end method
