.class public final Lb;
.super Ljava/lang/Object;


# instance fields
.field public a:Lak;

.field public b:I

.field public c:I

.field public d:I

.field public e:I

.field public f:I

.field public g:Ljavax/microedition/m3g/Node;

.field private h:I

.field private i:I


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method protected constructor <init>(Lak;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lb;->a:Lak;

    const/4 p1, -0x1

    iput p1, p0, Lb;->b:I

    const/16 p1, 0x28

    iput p1, p0, Lb;->c:I

    const/16 p1, 0x80

    iput p1, p0, Lb;->e:I

    const/4 p1, 0x1

    iput p1, p0, Lb;->f:I

    return-void
.end method


# virtual methods
.method public final a()I
    .locals 1

    iget v0, p0, Lb;->b:I

    return v0
.end method

.method public final a(I)V
    .locals 5

    iget v0, p0, Lb;->f:I

    and-int/lit8 v1, v0, 0x1

    if-nez v1, :cond_0

    return-void

    :cond_0
    and-int/lit8 v1, v0, 0x2

    if-nez v1, :cond_1

    return-void

    :cond_1
    iget v1, p0, Lb;->d:I

    iget v2, p0, Lb;->e:I

    mul-int p1, p1, v2

    shr-int/lit8 p1, p1, 0x7

    iget v2, p0, Lb;->h:I

    iget v3, p0, Lb;->i:I

    and-int/lit8 v4, v0, 0x8

    if-eqz v4, :cond_3

    sub-int/2addr v1, p1

    if-ge v1, v2, :cond_6

    and-int/lit8 v4, v0, 0x4

    if-eqz v4, :cond_2

    sub-int v4, v3, v2

    if-ge p1, v4, :cond_5

    add-int/2addr v1, v3

    goto :goto_0

    :cond_2
    and-int/lit8 v0, v0, -0x3

    goto :goto_1

    :cond_3
    add-int/2addr v1, p1

    if-le v1, v3, :cond_6

    and-int/lit8 v4, v0, 0x4

    if-eqz v4, :cond_4

    sub-int v4, v3, v2

    if-ge p1, v4, :cond_5

    sub-int/2addr v1, v3

    :goto_0
    add-int/2addr v2, v1

    goto :goto_1

    :cond_4
    and-int/lit8 v0, v0, -0x3

    :cond_5
    move v2, v3

    goto :goto_1

    :cond_6
    move v2, v1

    :goto_1
    iput v2, p0, Lb;->d:I

    iput v0, p0, Lb;->f:I

    iget-object p1, p0, Lb;->g:Ljavax/microedition/m3g/Node;

    if-eqz p1, :cond_7

    iget-object p1, p0, Lb;->g:Ljavax/microedition/m3g/Node;

    invoke-virtual {p1, v2}, Ljavax/microedition/m3g/Object3D;->animate(I)I

    :cond_7
    return-void
.end method

.method public final a(IZZ)V
    .locals 1

    iget p2, p0, Lb;->f:I

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_3

    iget-object p2, p0, Lb;->a:Lak;

    iget-object p2, p2, Lak;->a:[S

    array-length p2, p2

    if-ge p1, p2, :cond_3

    if-gez p1, :cond_0

    goto :goto_2

    :cond_0
    int-to-short p2, p1

    iput p2, p0, Lb;->b:I

    iget-object p2, p0, Lb;->a:Lak;

    iget-object p2, p2, Lak;->a:[S

    aget-short p2, p2, p1

    iget-object v0, p0, Lb;->a:Lak;

    iget-object v0, v0, Lak;->b:[S

    aget-short p1, v0, p1

    iget v0, p0, Lb;->c:I

    mul-int p2, p2, v0

    iput p2, p0, Lb;->h:I

    iget p2, p0, Lb;->c:I

    mul-int p1, p1, p2

    iput p1, p0, Lb;->i:I

    iget p1, p0, Lb;->f:I

    and-int/lit8 p1, p1, 0x8

    if-eqz p1, :cond_1

    iget p1, p0, Lb;->i:I

    goto :goto_0

    :cond_1
    iget p1, p0, Lb;->h:I

    :goto_0
    iput p1, p0, Lb;->d:I

    if-eqz p3, :cond_2

    const/4 p1, 0x7

    goto :goto_1

    :cond_2
    const/4 p1, 0x3

    :goto_1
    iget p2, p0, Lb;->f:I

    and-int/lit8 p2, p2, 0x8

    or-int/2addr p1, p2

    iput p1, p0, Lb;->f:I

    iget-object p1, p0, Lb;->g:Ljavax/microedition/m3g/Node;

    if-eqz p1, :cond_3

    iget-object p1, p0, Lb;->g:Ljavax/microedition/m3g/Node;

    iget p2, p0, Lb;->d:I

    invoke-virtual {p1, p2}, Ljavax/microedition/m3g/Object3D;->animate(I)I

    :cond_3
    :goto_2
    return-void
.end method

.method public final b()Z
    .locals 1

    iget v0, p0, Lb;->f:I

    and-int/lit8 v0, v0, 0x2

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public final c()I
    .locals 1

    iget v0, p0, Lb;->d:I

    return v0
.end method

.method public final d()I
    .locals 7

    iget v0, p0, Lb;->f:I

    and-int/lit8 v0, v0, 0x1

    if-nez v0, :cond_0

    const/4 v0, -0x1

    return v0

    :cond_0
    iget v0, p0, Lb;->d:I

    iget v1, p0, Lb;->c:I

    div-int/2addr v0, v1

    iget-object v1, p0, Lb;->a:Lak;

    iget v2, p0, Lb;->b:I

    invoke-virtual {v1, v2}, Lak;->a(I)I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    iget-object v4, p0, Lb;->a:Lak;

    iget v5, p0, Lb;->b:I

    invoke-virtual {v4, v5, v2}, Lak;->a(II)I

    move-result v4

    iget-object v5, p0, Lb;->a:Lak;

    iget v6, p0, Lb;->b:I

    invoke-virtual {v5, v6, v2}, Lak;->b(II)I

    move-result v5

    if-lt v0, v4, :cond_1

    if-gt v0, v5, :cond_1

    iget-object v4, p0, Lb;->a:Lak;

    iget v5, p0, Lb;->b:I

    invoke-virtual {v4, v5, v2}, Lak;->c(II)I

    move-result v4

    or-int/2addr v3, v4

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return v3
.end method

.method public final e()V
    .locals 1

    iget v0, p0, Lb;->f:I

    and-int/lit8 v0, v0, -0x3

    iput v0, p0, Lb;->f:I

    return-void
.end method

.method public final f()V
    .locals 2

    iget v0, p0, Lb;->h:I

    iput v0, p0, Lb;->d:I

    iget-object v0, p0, Lb;->g:Ljavax/microedition/m3g/Node;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lb;->g:Ljavax/microedition/m3g/Node;

    iget v1, p0, Lb;->d:I

    invoke-virtual {v0, v1}, Ljavax/microedition/m3g/Object3D;->animate(I)I

    :cond_0
    return-void
.end method

.method public final g()V
    .locals 2

    const/4 v0, 0x0

    iput v0, p0, Lb;->d:I

    iget-object v0, p0, Lb;->g:Ljavax/microedition/m3g/Node;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lb;->g:Ljavax/microedition/m3g/Node;

    iget v1, p0, Lb;->d:I

    invoke-virtual {v0, v1}, Ljavax/microedition/m3g/Object3D;->animate(I)I

    :cond_0
    return-void
.end method
