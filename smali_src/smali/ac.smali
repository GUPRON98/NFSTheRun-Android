.class public final Lac;
.super Ljava/lang/Object;


# static fields
.field private static final a:[I


# instance fields
.field private b:[I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x9

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lac;->a:[I

    return-void

    :array_0
    .array-data 4
        0x10000
        0x0
        0x0
        0x0
        0x10000
        0x0
        0x0
        0x0
        0x10000
    .end array-data
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x9

    new-array v0, v0, [I

    iput-object v0, p0, Lac;->b:[I

    invoke-virtual {p0}, Lac;->a()V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 4

    sget-object v0, Lac;->a:[I

    iget-object v1, p0, Lac;->b:[I

    const/16 v2, 0x9

    const/4 v3, 0x0

    invoke-static {v0, v3, v1, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void
.end method

.method public final a(I)V
    .locals 20

    if-nez p1, :cond_0

    return-void

    :cond_0
    invoke-static/range {p1 .. p1}, Lam;->h(I)I

    move-result v0

    invoke-static/range {p1 .. p1}, Lam;->g(I)I

    move-result v1

    move-object/from16 v2, p0

    iget-object v3, v2, Lac;->b:[I

    const/4 v4, 0x0

    aget v5, v3, v4

    int-to-long v5, v5

    const/4 v7, 0x1

    aget v8, v3, v7

    int-to-long v8, v8

    int-to-long v10, v1

    mul-long v12, v5, v10

    int-to-long v14, v0

    mul-long v16, v8, v14

    add-long v12, v12, v16

    const/16 v1, 0x10

    shr-long/2addr v12, v1

    long-to-int v13, v12

    aput v13, v3, v4

    neg-int v0, v0

    int-to-long v12, v0

    mul-long v5, v5, v12

    mul-long v8, v8, v10

    add-long/2addr v5, v8

    shr-long v4, v5, v1

    long-to-int v0, v4

    aput v0, v3, v7

    const/4 v0, 0x3

    aget v4, v3, v0

    int-to-long v4, v4

    const/4 v6, 0x4

    aget v7, v3, v6

    int-to-long v7, v7

    mul-long v16, v4, v10

    mul-long v18, v7, v14

    add-long v16, v16, v18

    const/16 p1, 0x10

    const/4 v9, 0x3

    shr-long v0, v16, p1

    long-to-int v1, v0

    aput v1, v3, v9

    mul-long v4, v4, v12

    mul-long v7, v7, v10

    add-long/2addr v4, v7

    shr-long v0, v4, p1

    long-to-int v1, v0

    aput v1, v3, v6

    const/4 v0, 0x6

    aget v1, v3, v0

    int-to-long v4, v1

    const/4 v1, 0x7

    aget v6, v3, v1

    int-to-long v6, v6

    mul-long v8, v4, v10

    mul-long v14, v14, v6

    add-long/2addr v8, v14

    shr-long v8, v8, p1

    long-to-int v9, v8

    aput v9, v3, v0

    mul-long v4, v4, v12

    mul-long v6, v6, v10

    add-long/2addr v4, v6

    shr-long v4, v4, p1

    long-to-int v0, v4

    aput v0, v3, v1

    return-void
.end method

.method public final a(II)V
    .locals 8

    iget-object v0, p0, Lac;->b:[I

    const/4 v1, 0x0

    aget v1, v0, v1

    int-to-long v1, v1

    int-to-long v3, p1

    mul-long v1, v1, v3

    const/4 p1, 0x1

    aget p1, v0, p1

    int-to-long v5, p1

    int-to-long p1, p2

    mul-long v5, v5, p1

    add-long/2addr v1, v5

    const/16 v5, 0x10

    shr-long/2addr v1, v5

    long-to-int v2, v1

    const/4 v1, 0x2

    aget v6, v0, v1

    add-int/2addr v2, v6

    aput v2, v0, v1

    const/4 v1, 0x3

    aget v1, v0, v1

    int-to-long v1, v1

    mul-long v1, v1, v3

    const/4 v6, 0x4

    aget v6, v0, v6

    int-to-long v6, v6

    mul-long v6, v6, p1

    add-long/2addr v1, v6

    shr-long/2addr v1, v5

    long-to-int v2, v1

    const/4 v1, 0x5

    aget v6, v0, v1

    add-int/2addr v2, v6

    aput v2, v0, v1

    const/4 v1, 0x6

    aget v1, v0, v1

    int-to-long v1, v1

    mul-long v1, v1, v3

    const/4 v3, 0x7

    aget v3, v0, v3

    int-to-long v3, v3

    mul-long v3, v3, p1

    add-long/2addr v1, v3

    shr-long p1, v1, v5

    long-to-int p2, p1

    const/16 p1, 0x8

    aget v1, v0, p1

    add-int/2addr p2, v1

    aput p2, v0, p1

    return-void
.end method

.method public final a(Lac;)V
    .locals 3

    iget-object p1, p1, Lac;->b:[I

    iget-object v0, p0, Lac;->b:[I

    const/16 v1, 0x9

    const/4 v2, 0x0

    invoke-static {p1, v2, v0, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void
.end method

.method public final a([SI)V
    .locals 26

    move-object/from16 v0, p0

    iget-object v1, v0, Lac;->b:[I

    const/4 v2, 0x0

    aget v3, v1, v2

    int-to-long v3, v3

    const/4 v5, 0x1

    aget v5, v1, v5

    int-to-long v5, v5

    const/4 v7, 0x2

    aget v8, v1, v7

    const/4 v9, 0x3

    aget v9, v1, v9

    int-to-long v9, v9

    const/4 v11, 0x4

    aget v11, v1, v11

    int-to-long v11, v11

    const/4 v13, 0x5

    aget v1, v1, v13

    move/from16 v14, p2

    const/4 v13, 0x0

    :goto_0
    if-ge v2, v14, :cond_0

    aget-short v15, p1, v13

    const/16 v16, 0x10

    shl-int/lit8 v15, v15, 0x10

    add-int/lit8 v17, v13, 0x1

    aget-short v18, p1, v17

    const/16 v19, 0x2

    shl-int/lit8 v7, v18, 0x10

    move/from16 v18, v1

    int-to-long v0, v15

    mul-long v20, v3, v0

    move-wide/from16 v22, v0

    int-to-long v0, v7

    mul-long v24, v5, v0

    add-long v20, v20, v24

    move-wide/from16 v24, v0

    shr-long v0, v20, v16

    long-to-int v1, v0

    add-int/2addr v1, v8

    shr-int/lit8 v0, v1, 0x10

    aput-short v0, p1, v13

    mul-long v0, v9, v22

    mul-long v20, v11, v24

    add-long v0, v0, v20

    shr-long v0, v0, v16

    long-to-int v1, v0

    add-int v1, v1, v18

    shr-int/lit8 v0, v1, 0x10

    aput-short v0, p1, v17

    add-int/lit8 v13, v13, 0x2

    add-int/lit8 v2, v2, 0x1

    move-object/from16 v0, p0

    move/from16 v1, v18

    const/4 v7, 0x2

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final b(II)V
    .locals 8

    iget-object v0, p0, Lac;->b:[I

    const/4 v1, 0x0

    aget v2, v0, v1

    int-to-long v2, v2

    int-to-long v4, p1

    mul-long v2, v2, v4

    const/16 p1, 0x10

    shr-long/2addr v2, p1

    long-to-int v3, v2

    aput v3, v0, v1

    const/4 v1, 0x1

    aget v2, v0, v1

    int-to-long v2, v2

    int-to-long v6, p2

    mul-long v2, v2, v6

    shr-long/2addr v2, p1

    long-to-int p2, v2

    aput p2, v0, v1

    const/4 p2, 0x3

    aget v1, v0, p2

    int-to-long v1, v1

    mul-long v1, v1, v4

    shr-long/2addr v1, p1

    long-to-int v2, v1

    aput v2, v0, p2

    const/4 p2, 0x4

    aget v1, v0, p2

    int-to-long v1, v1

    mul-long v1, v1, v6

    shr-long/2addr v1, p1

    long-to-int v2, v1

    aput v2, v0, p2

    const/4 p2, 0x6

    aget v1, v0, p2

    int-to-long v1, v1

    mul-long v1, v1, v4

    shr-long/2addr v1, p1

    long-to-int v2, v1

    aput v2, v0, p2

    const/4 p2, 0x7

    aget v1, v0, p2

    int-to-long v1, v1

    mul-long v1, v1, v6

    shr-long/2addr v1, p1

    long-to-int p1, v1

    aput p1, v0, p2

    return-void
.end method

.method public final b(Lac;)V
    .locals 48

    move-object/from16 v0, p0

    iget-object v1, v0, Lac;->b:[I

    move-object/from16 v2, p1

    iget-object v2, v2, Lac;->b:[I

    const/4 v3, 0x0

    aget v4, v1, v3

    int-to-long v4, v4

    const/4 v6, 0x1

    aget v7, v1, v6

    int-to-long v7, v7

    const/4 v9, 0x2

    aget v10, v1, v9

    int-to-long v10, v10

    const/4 v12, 0x3

    aget v13, v1, v12

    int-to-long v13, v13

    const/4 v15, 0x4

    const/16 p1, 0x0

    aget v3, v1, v15

    move-wide/from16 v17, v7

    const/16 v16, 0x1

    int-to-long v6, v3

    const/4 v3, 0x5

    aget v8, v1, v3

    move-wide/from16 v19, v4

    const/4 v5, 0x5

    int-to-long v3, v8

    const/4 v8, 0x6

    const/16 v21, 0x5

    aget v5, v1, v8

    const/16 v22, 0x2

    const/16 v23, 0x6

    int-to-long v8, v5

    const/16 v24, 0x7

    aget v5, v1, v24

    move-wide/from16 v26, v13

    const/16 v25, 0x3

    int-to-long v12, v5

    const/16 v5, 0x8

    aget v14, v1, v5

    move-wide/from16 v28, v6

    const/16 v7, 0x8

    int-to-long v5, v14

    aget v14, v2, p1

    const/16 v30, 0x8

    aget v7, v2, v16

    const/16 v31, 0x4

    aget v15, v2, v22

    aget v0, v2, v25

    move-object/from16 v32, v1

    aget v1, v2, v31

    move-object/from16 v33, v2

    aget v2, v33, v21

    move-wide/from16 v34, v3

    aget v3, v33, v23

    aget v4, v33, v24

    move-wide/from16 v36, v5

    aget v5, v33, v30

    move-wide/from16 v38, v8

    int-to-long v8, v14

    mul-long v40, v19, v8

    move-wide/from16 v42, v8

    int-to-long v8, v0

    mul-long v44, v17, v8

    add-long v40, v40, v44

    move-wide/from16 v44, v8

    int-to-long v8, v3

    mul-long v46, v10, v8

    add-long v40, v40, v46

    move v3, v1

    const/16 v6, 0x10

    shr-long v0, v40, v6

    long-to-int v1, v0

    aput v1, v32, p1

    int-to-long v0, v7

    mul-long v40, v19, v0

    const/16 p1, 0x10

    int-to-long v6, v3

    mul-long v46, v17, v6

    add-long v40, v40, v46

    int-to-long v3, v4

    mul-long v46, v10, v3

    add-long v40, v40, v46

    move-wide/from16 v46, v0

    shr-long v0, v40, p1

    long-to-int v1, v0

    aput v1, v32, v16

    int-to-long v0, v15

    mul-long v14, v19, v0

    move-wide/from16 v19, v0

    int-to-long v0, v2

    mul-long v16, v17, v0

    add-long v14, v14, v16

    move-wide/from16 v16, v0

    int-to-long v0, v5

    mul-long v10, v10, v0

    add-long/2addr v14, v10

    shr-long v10, v14, p1

    long-to-int v2, v10

    aput v2, v32, v22

    mul-long v10, v26, v42

    mul-long v14, v28, v44

    add-long/2addr v10, v14

    mul-long v14, v34, v8

    add-long/2addr v10, v14

    shr-long v10, v10, p1

    long-to-int v2, v10

    aput v2, v32, v25

    mul-long v10, v26, v46

    mul-long v14, v28, v6

    add-long/2addr v10, v14

    mul-long v14, v34, v3

    add-long/2addr v10, v14

    shr-long v10, v10, p1

    long-to-int v2, v10

    aput v2, v32, v31

    mul-long v10, v26, v19

    mul-long v14, v28, v16

    add-long/2addr v10, v14

    mul-long v14, v34, v0

    add-long/2addr v10, v14

    shr-long v10, v10, p1

    long-to-int v2, v10

    aput v2, v32, v21

    mul-long v10, v38, v42

    mul-long v14, v12, v44

    add-long/2addr v10, v14

    mul-long v8, v8, v36

    add-long/2addr v10, v8

    shr-long v8, v10, p1

    long-to-int v2, v8

    aput v2, v32, v23

    mul-long v8, v38, v46

    mul-long v6, v6, v12

    add-long/2addr v8, v6

    mul-long v5, v36, v3

    add-long/2addr v8, v5

    shr-long v2, v8, p1

    long-to-int v3, v2

    aput v3, v32, v24

    mul-long v8, v38, v19

    mul-long v12, v12, v16

    add-long/2addr v8, v12

    mul-long v5, v36, v0

    add-long/2addr v8, v5

    shr-long v0, v8, p1

    long-to-int v1, v0

    aput v1, v32, v30

    return-void
.end method
