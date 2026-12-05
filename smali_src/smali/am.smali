.class public abstract Lam;
.super Ljava/lang/Object;


# static fields
.field private static a:[I

.field private static final b:[I

.field private static final c:[I

.field private static final d:[I

.field private static final e:I

.field private static final f:I


# direct methods
.method static constructor <clinit>()V
    .locals 5

    const/4 v0, 0x2

    new-array v0, v0, [I

    sput-object v0, Lam;->a:[I

    const v0, 0x3216b

    const v1, 0x32115

    const v2, 0x322d5

    const v3, 0x3223f

    const v4, 0x321cc

    filled-new-array {v2, v3, v4, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lam;->b:[I

    const/16 v0, 0x2d4

    const/16 v1, 0x329

    const/16 v2, 0x10e

    const/16 v3, 0x200

    const/16 v4, 0x273

    filled-new-array {v2, v3, v4, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lam;->c:[I

    const/16 v0, 0x30

    new-array v1, v0, [I

    fill-array-data v1, :array_0

    sput-object v1, Lam;->d:[I

    sput v0, Lam;->e:I

    sget-object v0, Lam;->d:[I

    sget v1, Lam;->e:I

    add-int/lit8 v1, v1, -0x1

    aget v0, v0, v1

    sput v0, Lam;->f:I

    return-void

    :array_0
    .array-data 4
        0x0
        0x100
        0x16a
        0x1bb
        0x200
        0x23c
        0x273
        0x2a5
        0x2d4
        0x300
        0x32a
        0x351
        0x377
        0x39b
        0x3be
        0x3df
        0x400
        0x420
        0x43e
        0x45c
        0x479
        0x495
        0x4b1
        0x4cb
        0x4e6
        0x500
        0x519
        0x532
        0x54b
        0x562
        0x57a
        0x591
        0x5a8
        0x5bf
        0x5d5
        0x5eb
        0x600
        0x615
        0x62a
        0x63f
        0x653
        0x667
        0x67b
        0x68f
        0x6a2
        0x6b5
        0x6c8
        0x6db
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a([[I[I[I)B
    .locals 9

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    array-length v4, p0

    const/4 v5, 0x1

    if-ge v1, v4, :cond_3

    aget-object v4, p0, v1

    aget v4, v4, v0

    aget-object v6, p0, v1

    const/4 v7, 0x2

    aget v6, v6, v7

    sget-object v7, Lam;->a:[I

    aget v8, p2, v0

    sub-int/2addr v4, v8

    aput v4, v7, v0

    sget-object v4, Lam;->a:[I

    aget v7, p2, v5

    sub-int/2addr v6, v7

    aput v6, v4, v5

    sget-object v4, Lam;->a:[I

    invoke-static {p1, v4}, Lam;->b([I[I)I

    move-result v4

    if-lez v4, :cond_0

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_0
    if-gez v4, :cond_1

    add-int/lit8 v3, v3, 0x1

    :cond_1
    :goto_1
    if-lez v2, :cond_2

    if-lez v3, :cond_2

    return v0

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    if-lez v2, :cond_4

    return v5

    :cond_4
    const/4 p0, -0x1

    return p0
.end method

.method public static a(F)I
    .locals 1

    const/high16 v0, 0x47800000    # 65536.0f

    mul-float p0, p0, v0

    float-to-int p0, p0

    return p0
.end method

.method public static final a(I)I
    .locals 0

    if-lez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    if-gez p0, :cond_1

    const/4 p0, -0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public static final a(II)I
    .locals 2

    int-to-long v0, p0

    int-to-long p0, p1

    mul-long v0, v0, p0

    const/16 p0, 0x10

    shr-long p0, v0, p0

    long-to-int p1, p0

    return p1
.end method

.method public static final a(III)I
    .locals 0

    if-ge p2, p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    if-lt p2, p1, :cond_1

    const/high16 p0, 0x10000

    return p0

    :cond_1
    sub-int/2addr p2, p0

    sub-int/2addr p1, p0

    invoke-static {p2, p1}, Lam;->b(II)I

    move-result p0

    invoke-static {p0, p0}, Lam;->a(II)I

    move-result p1

    invoke-static {p1, p0}, Lam;->a(II)I

    move-result p0

    mul-int/lit8 p0, p0, -0x2

    mul-int/lit8 p1, p1, 0x3

    add-int/2addr p0, p1

    return p0
.end method

.method public static final a([I)I
    .locals 0

    invoke-static {p0, p0}, Lam;->c([I[I)I

    move-result p0

    return p0
.end method

.method public static a(II[II)V
    .locals 3

    invoke-static {p3}, Lam;->g(I)I

    move-result v0

    invoke-static {v0, p0}, Lam;->a(II)I

    move-result v0

    const v1, 0x19220

    sub-int v1, p3, v1

    invoke-static {v1}, Lam;->g(I)I

    move-result v2

    invoke-static {v2, p1}, Lam;->a(II)I

    move-result v2

    sub-int/2addr v0, v2

    const/4 v2, 0x0

    aput v0, p2, v2

    invoke-static {v1}, Lam;->g(I)I

    move-result v0

    invoke-static {v0, p0}, Lam;->a(II)I

    move-result p0

    invoke-static {p3}, Lam;->g(I)I

    move-result p3

    invoke-static {p3, p1}, Lam;->a(II)I

    move-result p1

    add-int/2addr p0, p1

    const/4 p1, 0x1

    aput p0, p2, p1

    return-void
.end method

.method public static a([I[I)V
    .locals 3

    const/4 v0, 0x1

    aget v1, p0, v0

    neg-int v1, v1

    const/4 v2, 0x0

    aput v1, p1, v2

    aget p0, p0, v2

    aput p0, p1, v0

    return-void
.end method

.method public static b(I)F
    .locals 1

    int-to-float p0, p0

    const/high16 v0, 0x37800000

    mul-float p0, p0, v0

    return p0
.end method

.method public static final b(II)I
    .locals 2

    int-to-long v0, p0

    const/16 p0, 0x10

    shl-long/2addr v0, p0

    int-to-long p0, p1

    div-long/2addr v0, p0

    long-to-int p0, v0

    return p0
.end method

.method public static final b(III)I
    .locals 0

    invoke-static {p0, p0}, Lam;->a(II)I

    move-result p0

    invoke-static {p2, p2}, Lam;->a(II)I

    move-result p2

    add-int/2addr p0, p2

    invoke-static {p0}, Lam;->i(I)I

    move-result p0

    invoke-static {p1, p0}, Lam;->g(II)I

    move-result p0

    return p0
.end method

.method private static b([I[I)I
    .locals 5

    const/4 v0, 0x0

    aget v1, p0, v0

    int-to-long v1, v1

    aget v0, p1, v0

    int-to-long v3, v0

    mul-long v1, v1, v3

    const/4 v0, 0x1

    aget p0, p0, v0

    int-to-long v3, p0

    aget p0, p1, v0

    int-to-long p0, p0

    mul-long v3, v3, p0

    add-long/2addr v1, v3

    const/16 p0, 0x10

    shr-long p0, v1, p0

    long-to-int p1, p0

    return p1
.end method

.method public static final b([I)V
    .locals 5

    invoke-static {p0, p0}, Lam;->b([I[I)I

    move-result v0

    invoke-static {v0}, Lam;->i(I)I

    move-result v0

    const/high16 v1, 0x10000

    const/4 v2, 0x0

    if-lez v0, :cond_0

    invoke-static {v1, v0}, Lam;->b(II)I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    aget v3, p0, v2

    invoke-static {v3, v0}, Lam;->a(II)I

    move-result v3

    aput v3, p0, v2

    const/4 v3, 0x1

    aget v4, p0, v3

    invoke-static {v4, v0}, Lam;->a(II)I

    move-result v0

    aput v0, p0, v3

    aget v0, p0, v2

    const/high16 v4, -0x10000

    if-nez v0, :cond_2

    aget v0, p0, v3

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    if-eq v0, v1, :cond_2

    aget v0, p0, v3

    if-gez v0, :cond_1

    const/high16 v1, -0x10000

    :cond_1
    aput v1, p0, v3

    return-void

    :cond_2
    aget v0, p0, v3

    if-nez v0, :cond_4

    aget v0, p0, v2

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    if-eq v0, v1, :cond_4

    aget v0, p0, v2

    if-gez v0, :cond_3

    const/high16 v1, -0x10000

    :cond_3
    aput v1, p0, v2

    :cond_4
    return-void
.end method

.method public static final c(I)I
    .locals 1

    const/16 v0, 0x478

    invoke-static {p0, v0}, Lam;->a(II)I

    move-result p0

    return p0
.end method

.method public static final c(II)I
    .locals 2

    int-to-long v0, p0

    mul-long v0, v0, v0

    int-to-long p0, p1

    mul-long p0, p0, p0

    add-long/2addr v0, p0

    const/16 p0, 0x10

    shr-long p0, v0, p0

    long-to-int p1, p0

    return p1
.end method

.method public static c(III)I
    .locals 0

    sub-int/2addr p1, p0

    invoke-static {p1, p2}, Lam;->a(II)I

    move-result p1

    add-int/2addr p0, p1

    return p0
.end method

.method private static c([I[I)I
    .locals 7

    const/4 v0, 0x0

    aget v1, p0, v0

    int-to-long v1, v1

    aget v0, p1, v0

    int-to-long v3, v0

    mul-long v1, v1, v3

    const/4 v0, 0x1

    aget v3, p0, v0

    int-to-long v3, v3

    aget v0, p1, v0

    int-to-long v5, v0

    mul-long v3, v3, v5

    add-long/2addr v1, v3

    const/4 v0, 0x2

    aget p0, p0, v0

    int-to-long v3, p0

    aget p0, p1, v0

    int-to-long p0, p0

    mul-long v3, v3, p0

    add-long/2addr v1, v3

    const/16 p0, 0x10

    shr-long p0, v1, p0

    long-to-int p1, p0

    return p1
.end method

.method public static final c([I)V
    .locals 6

    invoke-static {p0, p0}, Lam;->c([I[I)I

    move-result v0

    invoke-static {v0}, Lam;->i(I)I

    move-result v0

    const/high16 v1, 0x10000

    const/4 v2, 0x0

    if-lez v0, :cond_0

    invoke-static {v1, v0}, Lam;->b(II)I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    aget v3, p0, v2

    invoke-static {v3, v0}, Lam;->a(II)I

    move-result v3

    aput v3, p0, v2

    const/4 v3, 0x1

    aget v4, p0, v3

    invoke-static {v4, v0}, Lam;->a(II)I

    move-result v4

    aput v4, p0, v3

    const/4 v4, 0x2

    aget v5, p0, v4

    invoke-static {v5, v0}, Lam;->a(II)I

    move-result v0

    aput v0, p0, v4

    aget v0, p0, v2

    const/high16 v5, -0x10000

    if-nez v0, :cond_2

    aget v0, p0, v3

    if-nez v0, :cond_2

    aget v0, p0, v4

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    if-eq v0, v1, :cond_2

    aget v0, p0, v4

    if-gez v0, :cond_1

    const/high16 v1, -0x10000

    :cond_1
    aput v1, p0, v4

    return-void

    :cond_2
    aget v0, p0, v2

    if-nez v0, :cond_4

    aget v0, p0, v4

    if-nez v0, :cond_4

    aget v0, p0, v3

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    if-eq v0, v1, :cond_4

    aget v0, p0, v3

    if-gez v0, :cond_3

    const/high16 v1, -0x10000

    :cond_3
    aput v1, p0, v3

    return-void

    :cond_4
    aget v0, p0, v3

    if-nez v0, :cond_6

    aget v0, p0, v4

    if-nez v0, :cond_6

    aget v0, p0, v2

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    if-eq v0, v1, :cond_6

    aget v0, p0, v2

    if-gez v0, :cond_5

    const/high16 v1, -0x10000

    :cond_5
    aput v1, p0, v2

    :cond_6
    return-void
.end method

.method public static final d(I)I
    .locals 1

    const v0, 0x394bb8

    invoke-static {p0, v0}, Lam;->a(II)I

    move-result p0

    return p0
.end method

.method public static final d(II)I
    .locals 2

    int-to-long v0, p0

    int-to-long p0, p1

    mul-long v0, v0, v0

    mul-long p0, p0, p0

    add-long/2addr v0, p0

    const/16 p0, 0x10

    shr-long p0, v0, p0

    long-to-int p1, p0

    invoke-static {p1}, Lam;->i(I)I

    move-result p0

    return p0
.end method

.method public static final e(I)I
    .locals 3

    const v0, 0x3243f

    const/4 v1, 0x1

    const v2, 0x6487f

    if-le p0, v0, :cond_0

    div-int v0, p0, v2

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    mul-int v0, v0, v2

    sub-int/2addr p0, v0

    goto :goto_0

    :cond_0
    const v0, -0x3243f

    if-ge p0, v0, :cond_1

    neg-int v0, p0

    div-int/2addr v0, v2

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    mul-int v0, v0, v2

    add-int/2addr p0, v0

    :cond_1
    :goto_0
    return p0
.end method

.method public static e(II)I
    .locals 0

    sub-int/2addr p1, p0

    invoke-static {p1}, Lam;->e(I)I

    move-result p0

    return p0
.end method

.method public static final f(I)I
    .locals 3

    const/high16 v0, 0xb40000

    const/4 v1, 0x1

    const/high16 v2, 0x1680000

    if-le p0, v0, :cond_0

    div-int v0, p0, v2

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    mul-int v0, v0, v2

    sub-int/2addr p0, v0

    goto :goto_0

    :cond_0
    const/high16 v0, -0xb40000

    if-ge p0, v0, :cond_1

    neg-int v0, p0

    div-int/2addr v0, v2

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    mul-int v0, v0, v2

    add-int/2addr p0, v0

    :cond_1
    :goto_0
    return p0
.end method

.method public static final f(II)I
    .locals 0

    invoke-static {p0, p1}, Lam;->g(II)I

    move-result p0

    return p0
.end method

.method public static final g(I)I
    .locals 4

    const/4 v0, -0x1

    const/4 v1, 0x1

    if-ltz p0, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, -0x1

    :goto_0
    mul-int v2, v2, p0

    shl-int/lit8 p0, v2, 0x1

    const/16 v2, 0x517d

    invoke-static {p0, v2}, Lam;->a(II)I

    move-result p0

    const v2, 0x3ffff

    and-int/2addr p0, v2

    shr-int/lit8 v2, p0, 0x10

    and-int/lit8 v2, v2, 0x3

    const v3, 0xffff

    and-int/2addr p0, v3

    and-int/lit8 v3, v2, 0x1

    if-eqz v3, :cond_1

    const/high16 v3, 0x10000

    sub-int p0, v3, p0

    goto :goto_1

    :cond_1
    const/4 v0, 0x1

    :goto_1
    and-int/lit8 v2, v2, 0x2

    if-eqz v2, :cond_2

    neg-int v0, v0

    :cond_2
    const v2, 0x3243f

    invoke-static {p0, v2}, Lam;->a(II)I

    move-result p0

    shr-int/2addr p0, v1

    invoke-static {p0, p0}, Lam;->a(II)I

    move-result p0

    shl-int/lit8 v1, p0, 0x1

    const/high16 v2, 0x40000

    sub-int/2addr v2, v1

    invoke-static {p0, v1}, Lam;->a(II)I

    move-result v1

    const/16 v3, 0x1555

    invoke-static {v1, v3}, Lam;->a(II)I

    move-result v1

    add-int/2addr v2, v1

    invoke-static {p0, v1}, Lam;->a(II)I

    move-result v1

    const/16 v3, 0x889

    invoke-static {v1, v3}, Lam;->a(II)I

    move-result v1

    sub-int/2addr v2, v1

    invoke-static {p0, v1}, Lam;->a(II)I

    move-result p0

    const/16 v1, 0x492

    invoke-static {p0, v1}, Lam;->a(II)I

    move-result p0

    add-int/2addr v2, p0

    mul-int v2, v2, v0

    shr-int/lit8 p0, v2, 0x2

    return p0
.end method

.method private static g(II)I
    .locals 3

    const v0, 0x3243f

    if-nez p0, :cond_1

    if-gez p1, :cond_0

    return v0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    if-nez p1, :cond_3

    if-gez p0, :cond_2

    const p0, -0x19220

    return p0

    :cond_2
    const p0, 0x19220

    return p0

    :cond_3
    invoke-static {p0, p1}, Lam;->d(II)I

    move-result v1

    if-gez p1, :cond_4

    neg-int v2, p1

    goto :goto_0

    :cond_4
    move v2, p1

    :goto_0
    if-lez v1, :cond_5

    invoke-static {v2, v1}, Lam;->b(II)I

    move-result v2

    :cond_5
    invoke-static {v2}, Lam;->j(I)I

    move-result v1

    if-gez p0, :cond_6

    if-gez p1, :cond_6

    sub-int/2addr v1, v0

    goto :goto_1

    :cond_6
    if-gez p0, :cond_7

    if-lez p1, :cond_7

    neg-int v1, v1

    goto :goto_1

    :cond_7
    if-lez p0, :cond_8

    if-gez p1, :cond_8

    sub-int v1, v0, v1

    :cond_8
    :goto_1
    return v1
.end method

.method public static final h(I)I
    .locals 1

    const v0, 0x19220

    sub-int/2addr p0, v0

    invoke-static {p0}, Lam;->g(I)I

    move-result p0

    return p0
.end method

.method public static final i(I)I
    .locals 7

    const/4 v0, 0x0

    if-gez p0, :cond_0

    return v0

    :cond_0
    sget v1, Lam;->e:I

    if-ge p0, v1, :cond_1

    sget-object v0, Lam;->d:[I

    aget p0, v0, p0

    return p0

    :cond_1
    sget v1, Lam;->f:I

    const/high16 v2, 0x400000

    if-ge p0, v1, :cond_2

    shl-int/lit8 v1, p0, 0x2

    goto :goto_0

    :cond_2
    if-le p0, v2, :cond_3

    shr-int/lit8 v1, p0, 0x2

    goto :goto_0

    :cond_3
    move v1, p0

    :goto_0
    const v3, 0xfeb0

    if-le v1, v3, :cond_4

    const v3, 0x10108

    if-ge v1, v3, :cond_4

    const/high16 v0, 0x10000

    add-int/2addr v1, v0

    shr-int/lit8 v0, v1, 0x1

    goto :goto_3

    :cond_4
    shr-int/lit8 v3, v1, 0x3

    const/high16 v4, 0x20000

    add-int/2addr v3, v4

    const/high16 v4, 0x800000

    if-le v3, v4, :cond_5

    const/high16 v3, 0x800000

    :cond_5
    sget v4, Lam;->f:I

    add-int v5, v3, v4

    shr-int/lit8 v5, v5, 0x1

    :goto_1
    const/16 v6, 0xd

    if-ge v0, v6, :cond_7

    invoke-static {v5, v5}, Lam;->a(II)I

    move-result v6

    if-le v6, v1, :cond_6

    move v3, v5

    goto :goto_2

    :cond_6
    move v4, v5

    :goto_2
    add-int v5, v3, v4

    shr-int/lit8 v5, v5, 0x1

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_7
    move v0, v5

    :goto_3
    sget v1, Lam;->f:I

    if-ge p0, v1, :cond_8

    shr-int/lit8 v0, v0, 0x1

    goto :goto_4

    :cond_8
    if-le p0, v2, :cond_9

    shl-int/lit8 v0, v0, 0x1

    :cond_9
    :goto_4
    return v0
.end method

.method private static j(I)I
    .locals 9

    const/high16 v0, -0x10000

    if-gt p0, v0, :cond_0

    const p0, 0x3243f

    return p0

    :cond_0
    const v0, 0xffff

    add-int v1, p0, v0

    sget-object v2, Lam;->b:[I

    array-length v2, v2

    if-ge v1, v2, :cond_1

    sget-object p0, Lam;->b:[I

    aget p0, p0, v1

    return p0

    :cond_1
    const/high16 v1, 0x10000

    if-lt p0, v1, :cond_2

    const/4 p0, 0x0

    return p0

    :cond_2
    sub-int/2addr v0, p0

    sget-object v1, Lam;->c:[I

    array-length v1, v1

    if-ge v0, v1, :cond_3

    sget-object p0, Lam;->c:[I

    aget p0, p0, v0

    return p0

    :cond_3
    int-to-long v0, p0

    mul-long v0, v0, v0

    const v2, 0xb645

    const-wide v3, 0x100000000L

    const/16 v5, 0x10

    const-wide/32 v6, 0x8000

    const v8, 0x19220

    if-le p0, v2, :cond_4

    sub-long/2addr v3, v0

    add-long/2addr v3, v6

    shr-long v0, v3, v5

    long-to-int p0, v0

    invoke-static {p0}, Lam;->i(I)I

    move-result p0

    invoke-static {p0}, Lam;->j(I)I

    move-result p0

    sub-int/2addr v8, p0

    return v8

    :cond_4
    const v2, -0xb645

    if-ge p0, v2, :cond_5

    sub-long/2addr v3, v0

    add-long/2addr v3, v6

    shr-long v0, v3, v5

    long-to-int p0, v0

    invoke-static {p0}, Lam;->i(I)I

    move-result p0

    invoke-static {p0}, Lam;->j(I)I

    move-result p0

    add-int/2addr p0, v8

    return p0

    :cond_5
    add-long/2addr v0, v6

    shr-long/2addr v0, v5

    long-to-int v1, v0

    neg-int v0, p0

    invoke-static {p0, v1}, Lam;->a(II)I

    move-result p0

    const/16 v2, 0x2aab

    invoke-static {v2, p0}, Lam;->a(II)I

    move-result v2

    sub-int/2addr v0, v2

    invoke-static {p0, v1}, Lam;->a(II)I

    move-result p0

    const/16 v2, 0x1333

    invoke-static {v2, p0}, Lam;->a(II)I

    move-result v2

    sub-int/2addr v0, v2

    invoke-static {p0, v1}, Lam;->a(II)I

    move-result p0

    const/16 v1, 0xb6e

    invoke-static {v1, p0}, Lam;->a(II)I

    move-result p0

    sub-int/2addr v0, p0

    add-int/2addr v0, v8

    return v0
.end method
