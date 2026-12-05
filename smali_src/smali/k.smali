.class public final Lk;
.super Ljava/lang/Object;


# static fields
.field private static s:[I

.field private static t:[I

.field private static u:[I

.field private static v:[I

.field private static w:[I

.field private static x:[I


# instance fields
.field private a:[I

.field private b:[I

.field private c:[I

.field private d:[I

.field private e:[I

.field private f:[I

.field private g:[B

.field private h:[B

.field private i:[B

.field private j:I

.field private k:I

.field private l:[I

.field private m:[I

.field private n:[[I

.field private o:[[I

.field private p:[[I

.field private q:[B

.field private r:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/4 v0, 0x3

    new-array v1, v0, [I

    sput-object v1, Lk;->s:[I

    new-array v1, v0, [I

    sput-object v1, Lk;->t:[I

    new-array v1, v0, [I

    sput-object v1, Lk;->u:[I

    new-array v1, v0, [I

    sput-object v1, Lk;->v:[I

    new-array v1, v0, [I

    sput-object v1, Lk;->w:[I

    new-array v0, v0, [I

    sput-object v0, Lk;->x:[I

    return-void
.end method

.method public constructor <init>()V
    .locals 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x1e

    new-array v1, v0, [I

    iput-object v1, p0, Lk;->l:[I

    new-array v1, v0, [I

    iput-object v1, p0, Lk;->m:[I

    const/4 v1, 0x2

    new-array v2, v1, [I

    const/4 v3, 0x1

    const/4 v4, 0x3

    aput v4, v2, v3

    const/4 v5, 0x0

    aput v0, v2, v5

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v6, v2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [[I

    iput-object v2, p0, Lk;->n:[[I

    new-array v2, v1, [I

    aput v4, v2, v3

    aput v0, v2, v5

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v6, v2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [[I

    iput-object v2, p0, Lk;->o:[[I

    new-array v1, v1, [I

    aput v4, v1, v3

    aput v0, v1, v5

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v2, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [[I

    iput-object v1, p0, Lk;->p:[[I

    new-array v0, v0, [B

    iput-object v0, p0, Lk;->q:[B

    invoke-virtual {p0}, Lk;->a()V

    return-void
.end method

.method private l(I)V
    .locals 5

    iget-object v0, p0, Lk;->q:[B

    aget-byte v0, v0, p1

    and-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_0

    iget-object v0, p0, Lk;->l:[I

    iget-object v1, p0, Lk;->m:[I

    aget v1, v1, p1

    iget-object v2, p0, Lk;->n:[[I

    aget-object v2, v2, p1

    iget-object v3, p0, Lk;->o:[[I

    aget-object v3, v3, p1

    const/4 v4, 0x0

    invoke-virtual {p0, v1, v2, v3, v4}, Lk;->a(I[I[I[I)I

    move-result v1

    aput v1, v0, p1

    iget-object v0, p0, Lk;->q:[B

    aget-byte v1, v0, p1

    and-int/lit8 v1, v1, -0x2

    int-to-byte v1, v1

    aput-byte v1, v0, p1

    :cond_0
    return-void
.end method


# virtual methods
.method public final a(I)I
    .locals 1

    iget-object v0, p0, Lk;->f:[I

    aget p1, v0, p1

    return p1
.end method

.method public final a(I[I[I[I)I
    .locals 31

    move-object/from16 v0, p0

    invoke-virtual/range {p0 .. p1}, Lk;->k(I)I

    move-result v1

    add-int/lit8 v2, v1, 0x1

    iget v3, v0, Lk;->k:I

    const/4 v4, 0x0

    if-lt v2, v3, :cond_0

    const/4 v2, 0x0

    :cond_0
    mul-int/lit8 v3, v1, 0x3

    const/4 v5, 0x3

    mul-int/lit8 v2, v2, 0x3

    iget-object v6, v0, Lk;->f:[I

    aget v6, v6, v1

    sub-int v6, p1, v6

    iget-object v7, v0, Lk;->e:[I

    aget v7, v7, v1

    invoke-static {v6, v7}, Lam;->a(II)I

    move-result v6

    iget-object v7, v0, Lk;->b:[I

    sget-object v8, Lk;->s:[I

    sget-object v9, Lk;->t:[I

    sget-object v10, Lk;->u:[I

    sget-object v11, Lk;->v:[I

    iget-object v12, v0, Lk;->d:[I

    aget v12, v12, v1

    aget v13, v7, v2

    invoke-static {v13, v12}, Lam;->a(II)I

    move-result v13

    aput v13, v8, v4

    add-int/lit8 v13, v2, 0x1

    aget v13, v7, v13

    invoke-static {v13, v12}, Lam;->a(II)I

    move-result v13

    const/4 v14, 0x1

    aput v13, v8, v14

    add-int/lit8 v13, v2, 0x2

    aget v7, v7, v13

    invoke-static {v7, v12}, Lam;->a(II)I

    move-result v7

    const/4 v12, 0x2

    aput v7, v8, v12

    iget-object v7, v0, Lk;->a:[I

    invoke-static {v7, v2, v10, v4, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v2, v0, Lk;->a:[I

    invoke-static {v2, v3, v9, v4, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v2, v0, Lk;->c:[I

    invoke-static {v2, v3, v11, v4, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    if-eqz p2, :cond_1

    aget v3, v9, v4

    aget v7, v9, v14

    aget v13, v9, v12

    aget v15, v10, v4

    aget v16, v10, v14

    aget v17, v10, v12

    const/16 p1, 0x10

    aget v2, v11, v4

    const/16 p4, 0x0

    aget v4, v11, v14

    const/16 v18, 0x3

    aget v5, v11, v12

    aget v19, v8, p4

    aget v20, v8, v14

    aget v21, v8, v12

    shl-int/lit8 v22, v3, 0x1

    mul-int/lit8 v23, v15, -0x2

    add-int v22, v22, v23

    add-int v22, v22, v2

    const/16 v23, 0x2

    add-int v12, v22, v19

    shl-int/lit8 v22, v7, 0x1

    mul-int/lit8 v24, v16, -0x2

    add-int v22, v22, v24

    add-int v22, v22, v4

    const/16 v24, 0x1

    add-int v14, v22, v20

    shl-int/lit8 v22, v13, 0x1

    mul-int/lit8 v25, v17, -0x2

    add-int v22, v22, v25

    add-int v22, v22, v5

    add-int v0, v22, v21

    mul-int/lit8 v22, v3, -0x3

    mul-int/lit8 v15, v15, 0x3

    add-int v22, v22, v15

    mul-int/lit8 v15, v2, -0x2

    add-int v22, v22, v15

    sub-int v15, v22, v19

    mul-int/lit8 v19, v7, -0x3

    mul-int/lit8 v16, v16, 0x3

    add-int v19, v19, v16

    mul-int/lit8 v16, v4, -0x2

    add-int v19, v19, v16

    move/from16 v16, v1

    sub-int v1, v19, v20

    mul-int/lit8 v19, v13, -0x3

    mul-int/lit8 v17, v17, 0x3

    add-int v19, v19, v17

    mul-int/lit8 v17, v5, -0x2

    add-int v19, v19, v17

    move/from16 v17, v3

    sub-int v3, v19, v21

    move/from16 v18, v7

    invoke-static {v6, v6}, Lam;->a(II)I

    move-result v7

    move-object/from16 v19, v8

    int-to-long v7, v7

    move-object/from16 v20, v9

    long-to-int v9, v7

    invoke-static {v6, v9}, Lam;->a(II)I

    move-result v9

    move-wide/from16 v21, v7

    int-to-long v7, v9

    move-wide/from16 v25, v7

    int-to-long v7, v6

    move-wide/from16 v27, v7

    int-to-long v7, v12

    mul-long v7, v7, v25

    move-wide/from16 v29, v7

    int-to-long v7, v15

    mul-long v7, v7, v21

    add-long v7, v29, v7

    move-wide/from16 v29, v7

    int-to-long v7, v2

    mul-long v7, v7, v27

    add-long v7, v29, v7

    shr-long v7, v7, p1

    long-to-int v2, v7

    add-int v2, v2, v17

    aput v2, p2, p4

    int-to-long v7, v14

    mul-long v7, v7, v25

    int-to-long v1, v1

    mul-long v1, v1, v21

    add-long/2addr v7, v1

    int-to-long v1, v4

    mul-long v1, v1, v27

    add-long/2addr v7, v1

    shr-long v1, v7, p1

    long-to-int v2, v1

    add-int v2, v2, v18

    aput v2, p2, v24

    int-to-long v0, v0

    mul-long v7, v25, v0

    int-to-long v0, v3

    mul-long v0, v0, v21

    add-long/2addr v7, v0

    int-to-long v0, v5

    mul-long v0, v0, v27

    add-long/2addr v7, v0

    shr-long v0, v7, p1

    long-to-int v1, v0

    add-int/2addr v1, v13

    aput v1, p2, v23

    goto :goto_0

    :cond_1
    move/from16 v16, v1

    move-object/from16 v19, v8

    move-object/from16 v20, v9

    const/16 p1, 0x10

    const/16 p4, 0x0

    const/16 v23, 0x2

    const/16 v24, 0x1

    :goto_0
    if-eqz p3, :cond_2

    aget v0, v20, p4

    aget v1, v20, v24

    aget v2, v20, v23

    aget v3, v10, p4

    aget v4, v10, v24

    aget v5, v10, v23

    aget v7, v11, p4

    aget v8, v11, v24

    aget v9, v11, v23

    aget v10, v19, p4

    aget v11, v19, v24

    aget v12, v19, v23

    mul-int/lit8 v13, v0, 0x6

    mul-int/lit8 v14, v3, -0x6

    add-int/2addr v13, v14

    mul-int/lit8 v14, v7, 0x3

    add-int/2addr v13, v14

    mul-int/lit8 v14, v10, 0x3

    add-int/2addr v13, v14

    mul-int/lit8 v14, v1, 0x6

    mul-int/lit8 v15, v4, -0x6

    add-int/2addr v14, v15

    mul-int/lit8 v15, v8, 0x3

    add-int/2addr v14, v15

    mul-int/lit8 v15, v11, 0x3

    add-int/2addr v14, v15

    mul-int/lit8 v15, v2, 0x6

    mul-int/lit8 v17, v5, -0x6

    add-int v15, v15, v17

    mul-int/lit8 v17, v9, 0x3

    add-int v15, v15, v17

    mul-int/lit8 v17, v12, 0x3

    add-int v15, v15, v17

    mul-int/lit8 v0, v0, -0x6

    mul-int/lit8 v3, v3, 0x6

    add-int/2addr v0, v3

    mul-int/lit8 v3, v7, -0x4

    add-int/2addr v0, v3

    mul-int/lit8 v10, v10, -0x2

    add-int/2addr v0, v10

    mul-int/lit8 v1, v1, -0x6

    mul-int/lit8 v4, v4, 0x6

    add-int/2addr v1, v4

    mul-int/lit8 v3, v8, -0x4

    add-int/2addr v1, v3

    mul-int/lit8 v11, v11, -0x2

    add-int/2addr v1, v11

    mul-int/lit8 v2, v2, -0x6

    mul-int/lit8 v5, v5, 0x6

    add-int/2addr v2, v5

    mul-int/lit8 v3, v9, -0x4

    add-int/2addr v2, v3

    mul-int/lit8 v12, v12, -0x2

    add-int/2addr v2, v12

    invoke-static {v6, v6}, Lam;->a(II)I

    move-result v3

    int-to-long v3, v3

    int-to-long v5, v6

    int-to-long v10, v13

    mul-long v10, v10, v3

    int-to-long v12, v0

    mul-long v12, v12, v5

    add-long/2addr v10, v12

    shr-long v10, v10, p1

    long-to-int v0, v10

    add-int/2addr v0, v7

    aput v0, p3, p4

    int-to-long v10, v14

    mul-long v10, v10, v3

    int-to-long v0, v1

    mul-long v0, v0, v5

    add-long/2addr v10, v0

    shr-long v0, v10, p1

    long-to-int v1, v0

    add-int/2addr v1, v8

    aput v1, p3, v24

    int-to-long v0, v15

    mul-long v3, v3, v0

    int-to-long v0, v2

    mul-long v5, v5, v0

    add-long/2addr v3, v5

    shr-long v0, v3, p1

    long-to-int v1, v0

    add-int/2addr v1, v9

    aput v1, p3, v23

    :cond_2
    return v16
.end method

.method public final a()V
    .locals 2

    const/16 v0, 0x5dc

    new-array v1, v0, [I

    iput-object v1, p0, Lk;->a:[I

    new-array v1, v0, [I

    iput-object v1, p0, Lk;->b:[I

    new-array v0, v0, [I

    iput-object v0, p0, Lk;->c:[I

    const/16 v0, 0x1f4

    new-array v1, v0, [I

    iput-object v1, p0, Lk;->d:[I

    new-array v1, v0, [I

    iput-object v1, p0, Lk;->e:[I

    new-array v1, v0, [I

    iput-object v1, p0, Lk;->f:[I

    new-array v1, v0, [B

    iput-object v1, p0, Lk;->g:[B

    new-array v1, v0, [B

    iput-object v1, p0, Lk;->h:[B

    new-array v0, v0, [B

    iput-object v0, p0, Lk;->i:[B

    const/4 v0, 0x0

    iput v0, p0, Lk;->k:I

    return-void
.end method

.method public final a(II)V
    .locals 1

    invoke-virtual {p0, p2}, Lk;->g(I)I

    move-result p2

    iget-object v0, p0, Lk;->m:[I

    aget v0, v0, p1

    if-eq v0, p2, :cond_0

    iget-object v0, p0, Lk;->m:[I

    aput p2, v0, p1

    iget-object p2, p0, Lk;->q:[B

    aget-byte v0, p2, p1

    or-int/lit8 v0, v0, 0x1

    int-to-byte v0, v0

    aput-byte v0, p2, p1

    :cond_0
    return-void
.end method

.method public final a(IIIIII)V
    .locals 10

    iget-object v0, p0, Lk;->a:[I

    iget-object v1, p0, Lk;->d:[I

    iget-object v2, p0, Lk;->e:[I

    iget v3, p0, Lk;->k:I

    const/4 v4, 0x0

    const/4 v5, 0x2

    const/4 v6, 0x1

    if-nez v3, :cond_0

    iput v4, p0, Lk;->j:I

    goto :goto_0

    :cond_0
    iget v3, p0, Lk;->k:I

    sub-int/2addr v3, v6

    mul-int/lit8 v7, v3, 0x3

    sget-object v8, Lk;->s:[I

    aget v9, v0, v7

    sub-int/2addr v9, p1

    aput v9, v8, v4

    add-int/lit8 v4, v7, 0x1

    aget v4, v0, v4

    sub-int/2addr v4, p2

    aput v4, v8, v6

    add-int/2addr v7, v5

    aget v4, v0, v7

    sub-int/2addr v4, p3

    aput v4, v8, v5

    invoke-static {v8}, Lam;->a([I)I

    move-result v4

    invoke-static {v4}, Lam;->i(I)I

    move-result v4

    aput v4, v1, v3

    const/high16 v1, 0x10000

    invoke-static {v1, v4}, Lam;->b(II)I

    move-result v1

    aput v1, v2, v3

    iget v1, p0, Lk;->j:I

    add-int/2addr v1, v4

    iput v1, p0, Lk;->j:I

    :goto_0
    iget v1, p0, Lk;->k:I

    mul-int/lit8 v2, v1, 0x3

    aput p1, v0, v2

    add-int/lit8 p1, v2, 0x1

    aput p2, v0, p1

    add-int/2addr v2, v5

    aput p3, v0, v2

    iget-object p1, p0, Lk;->g:[B

    int-to-byte p2, p4

    aput-byte p2, p1, v1

    iget-object p1, p0, Lk;->h:[B

    int-to-byte p2, p5

    aput-byte p2, p1, v1

    iget-object p1, p0, Lk;->i:[B

    move/from16 p2, p6

    int-to-byte p2, p2

    aput-byte p2, p1, v1

    iget-object p1, p0, Lk;->f:[I

    iget p2, p0, Lk;->j:I

    aput p2, p1, v1

    iget p1, p0, Lk;->k:I

    add-int/2addr p1, v6

    iput p1, p0, Lk;->k:I

    return-void
.end method

.method public final a(I[I)V
    .locals 3

    const/4 v0, 0x3

    mul-int/lit8 p1, p1, 0x3

    iget-object v1, p0, Lk;->a:[I

    const/4 v2, 0x0

    invoke-static {v1, p1, p2, v2, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void
.end method

.method public final a(ZZ)V
    .locals 17

    move-object/from16 v0, p0

    iget-object v1, v0, Lk;->a:[I

    iget-object v2, v0, Lk;->b:[I

    iget-object v3, v0, Lk;->c:[I

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz p2, :cond_2

    const/4 v6, 0x0

    :goto_0
    iget v7, v0, Lk;->k:I

    if-ge v6, v7, :cond_0

    iget v7, v0, Lk;->k:I

    add-int/lit8 v8, v6, 0x1

    sub-int/2addr v7, v8

    if-ge v6, v7, :cond_0

    iget-object v9, v0, Lk;->d:[I

    aget v9, v9, v6

    iget-object v10, v0, Lk;->d:[I

    iget-object v11, v0, Lk;->d:[I

    aget v11, v11, v7

    aput v11, v10, v6

    iget-object v10, v0, Lk;->d:[I

    aput v9, v10, v7

    iget-object v9, v0, Lk;->e:[I

    aget v9, v9, v6

    iget-object v10, v0, Lk;->e:[I

    iget-object v11, v0, Lk;->e:[I

    aget v11, v11, v7

    aput v11, v10, v6

    iget-object v10, v0, Lk;->e:[I

    aput v9, v10, v7

    mul-int/lit8 v9, v6, 0x3

    aget v10, v1, v9

    add-int/lit8 v11, v9, 0x1

    aget v12, v1, v11

    add-int/lit8 v13, v9, 0x2

    aget v14, v1, v13

    mul-int/lit8 v15, v7, 0x3

    aget v16, v1, v15

    aput v16, v1, v9

    add-int/lit8 v9, v15, 0x1

    aget v16, v1, v9

    aput v16, v1, v11

    add-int/lit8 v11, v15, 0x2

    aget v16, v1, v11

    aput v16, v1, v13

    aput v10, v1, v15

    aput v12, v1, v9

    aput v14, v1, v11

    iget-object v9, v0, Lk;->g:[B

    aget-byte v9, v9, v6

    iget-object v10, v0, Lk;->g:[B

    iget-object v11, v0, Lk;->g:[B

    aget-byte v11, v11, v7

    aput-byte v11, v10, v6

    iget-object v10, v0, Lk;->g:[B

    aput-byte v9, v10, v7

    iget-object v9, v0, Lk;->h:[B

    aget-byte v9, v9, v6

    iget-object v10, v0, Lk;->h:[B

    iget-object v11, v0, Lk;->h:[B

    aget-byte v11, v11, v7

    aput-byte v11, v10, v6

    iget-object v10, v0, Lk;->h:[B

    aput-byte v9, v10, v7

    iget-object v9, v0, Lk;->i:[B

    aget-byte v9, v9, v6

    iget-object v10, v0, Lk;->i:[B

    iget-object v11, v0, Lk;->i:[B

    aget-byte v11, v11, v7

    aput-byte v11, v10, v6

    iget-object v10, v0, Lk;->i:[B

    aput-byte v9, v10, v7

    iget-object v9, v0, Lk;->f:[I

    aget v9, v9, v6

    iget-object v10, v0, Lk;->f:[I

    iget v11, v0, Lk;->j:I

    iget-object v12, v0, Lk;->f:[I

    aget v12, v12, v7

    sub-int/2addr v11, v12

    aput v11, v10, v6

    iget-object v6, v0, Lk;->f:[I

    iget v10, v0, Lk;->j:I

    sub-int/2addr v10, v9

    aput v10, v6, v7

    move v6, v8

    goto/16 :goto_0

    :cond_0
    iget-object v6, v0, Lk;->g:[B

    aget-byte v6, v6, v4

    const/4 v7, 0x1

    :goto_1
    iget v8, v0, Lk;->k:I

    if-ge v7, v8, :cond_1

    iget-object v8, v0, Lk;->d:[I

    add-int/lit8 v9, v7, -0x1

    iget-object v10, v0, Lk;->d:[I

    aget v10, v10, v7

    aput v10, v8, v9

    iget-object v8, v0, Lk;->e:[I

    iget-object v10, v0, Lk;->e:[I

    aget v10, v10, v7

    aput v10, v8, v9

    iget-object v8, v0, Lk;->g:[B

    iget-object v10, v0, Lk;->g:[B

    aget-byte v10, v10, v7

    aput-byte v10, v8, v9

    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :cond_1
    iget-object v7, v0, Lk;->g:[B

    iget v8, v0, Lk;->k:I

    sub-int/2addr v8, v5

    aput-byte v6, v7, v8

    :cond_2
    sget-object v6, Lk;->s:[I

    sget-object v7, Lk;->t:[I

    sget-object v8, Lk;->u:[I

    const/4 v9, 0x1

    :cond_3
    add-int/lit8 v10, v9, 0x1

    iget v11, v0, Lk;->k:I

    rem-int v11, v10, v11

    add-int/lit8 v12, v9, -0x1

    iget v13, v0, Lk;->k:I

    add-int/2addr v12, v13

    iget v13, v0, Lk;->k:I

    rem-int/2addr v12, v13

    mul-int/lit8 v13, v9, 0x3

    const/4 v14, 0x3

    mul-int/lit8 v11, v11, 0x3

    mul-int/lit8 v12, v12, 0x3

    const/16 p2, 0x2

    if-nez p1, :cond_5

    iget v15, v0, Lk;->k:I

    sub-int/2addr v15, v5

    if-eq v9, v15, :cond_4

    goto :goto_2

    :cond_4
    aput v4, v6, v4

    aput v4, v7, v5

    aput v4, v8, p2

    goto :goto_3

    :cond_5
    :goto_2
    aget v15, v1, v11

    aget v16, v1, v13

    sub-int v15, v15, v16

    aput v15, v6, v4

    add-int/lit8 v15, v11, 0x1

    aget v15, v1, v15

    add-int/lit8 v16, v13, 0x1

    aget v16, v1, v16

    sub-int v15, v15, v16

    aput v15, v6, v5

    add-int/lit8 v11, v11, 0x2

    aget v11, v1, v11

    add-int/lit8 v15, v13, 0x2

    aget v15, v1, v15

    sub-int/2addr v11, v15

    aput v11, v6, p2

    invoke-static {v6}, Lam;->c([I)V

    :goto_3
    if-nez p1, :cond_7

    if-eqz v9, :cond_6

    goto :goto_4

    :cond_6
    aput v4, v7, v4

    aput v4, v7, v5

    aput v4, v7, p2

    goto :goto_5

    :cond_7
    :goto_4
    aget v9, v1, v12

    aget v11, v1, v13

    sub-int/2addr v9, v11

    aput v9, v7, v4

    add-int/lit8 v9, v12, 0x1

    aget v9, v1, v9

    add-int/lit8 v11, v13, 0x1

    aget v11, v1, v11

    sub-int/2addr v9, v11

    aput v9, v7, v5

    add-int/lit8 v12, v12, 0x2

    aget v9, v1, v12

    add-int/lit8 v11, v13, 0x2

    aget v11, v1, v11

    sub-int/2addr v9, v11

    aput v9, v7, p2

    invoke-static {v7}, Lam;->c([I)V

    :goto_5
    aget v9, v6, v4

    aget v11, v7, v4

    sub-int/2addr v9, v11

    aput v9, v8, v4

    aget v9, v6, v5

    aget v11, v7, v5

    sub-int/2addr v9, v11

    aput v9, v8, v5

    aget v9, v6, p2

    aget v11, v7, p2

    sub-int/2addr v9, v11

    aput v9, v8, p2

    invoke-static {v8}, Lam;->c([I)V

    invoke-static {v8, v4, v2, v13, v14}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget v9, v0, Lk;->k:I

    rem-int v9, v10, v9

    if-ne v9, v5, :cond_3

    if-eqz p1, :cond_8

    iget v7, v0, Lk;->k:I

    sub-int/2addr v7, v5

    mul-int/lit8 v8, v7, 0x3

    aget v9, v1, v4

    aget v10, v1, v8

    sub-int/2addr v9, v10

    aput v9, v6, v4

    aget v9, v1, v5

    add-int/lit8 v10, v8, 0x1

    aget v10, v1, v10

    sub-int/2addr v9, v10

    aput v9, v6, v5

    aget v5, v1, p2

    add-int/lit8 v8, v8, 0x2

    aget v1, v1, v8

    sub-int/2addr v5, v1

    aput v5, v6, p2

    invoke-static {v6}, Lam;->a([I)I

    move-result v1

    invoke-static {v1}, Lam;->i(I)I

    move-result v1

    iget-object v5, v0, Lk;->d:[I

    aput v1, v5, v7

    iget-object v5, v0, Lk;->e:[I

    const/high16 v6, 0x10000

    invoke-static {v6, v1}, Lam;->b(II)I

    move-result v6

    aput v6, v5, v7

    iget v5, v0, Lk;->j:I

    add-int/2addr v5, v1

    iput v5, v0, Lk;->j:I

    :cond_8
    :goto_6
    iget v1, v0, Lk;->k:I

    if-ge v4, v1, :cond_9

    mul-int/lit8 v1, v4, 0x3

    iget-object v5, v0, Lk;->d:[I

    aget v5, v5, v4

    aget v6, v2, v1

    invoke-static {v6, v5}, Lam;->a(II)I

    move-result v6

    aput v6, v3, v1

    add-int/lit8 v6, v1, 0x1

    aget v7, v2, v6

    invoke-static {v7, v5}, Lam;->a(II)I

    move-result v7

    aput v7, v3, v6

    add-int/lit8 v1, v1, 0x2

    aget v6, v2, v1

    invoke-static {v6, v5}, Lam;->a(II)I

    move-result v5

    aput v5, v3, v1

    add-int/lit8 v4, v4, 0x1

    goto :goto_6

    :cond_9
    return-void
.end method

.method public final a([IIIIZ)V
    .locals 9

    iget-object v0, p0, Lk;->i:[B

    iget v1, p0, Lk;->k:I

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    aget-byte v0, v0, v1

    add-int/2addr v0, v2

    if-eqz p5, :cond_0

    add-int/lit8 p5, p4, -0x1

    if-gez p5, :cond_1

    add-int/lit8 p5, v0, -0x1

    goto :goto_0

    :cond_0
    add-int/lit8 p5, p4, 0x1

    if-lt p5, v0, :cond_1

    sub-int/2addr p5, v0

    :cond_1
    :goto_0
    invoke-virtual {p0, p4}, Lk;->b(I)I

    move-result p4

    invoke-virtual {p0, p5}, Lk;->b(I)I

    move-result p5

    if-nez p5, :cond_2

    iget p5, p0, Lk;->j:I

    :cond_2
    sget-object v0, Lk;->w:[I

    sget-object v1, Lk;->x:[I

    :cond_3
    const/4 v3, 0x0

    invoke-virtual {p0, p4, v0, v3, v3}, Lk;->a(I[I[I[I)I

    invoke-virtual {p0, p5, v1, v3, v3}, Lk;->a(I[I[I[I)I

    const/4 v4, 0x0

    aget v5, v0, v4

    sub-int/2addr v5, p2

    const/4 v6, 0x2

    aget v7, v0, v6

    sub-int/2addr v7, p3

    invoke-static {v5, v7}, Lam;->c(II)I

    move-result v5

    aget v7, v1, v4

    sub-int/2addr v7, p2

    aget v8, v1, v6

    sub-int/2addr v8, p3

    invoke-static {v7, v8}, Lam;->c(II)I

    move-result v7

    add-int v8, p5, p4

    shr-int/2addr v8, v2

    if-ge v5, v7, :cond_4

    move p5, v8

    goto :goto_1

    :cond_4
    move p4, v8

    :goto_1
    sub-int v5, p4, p5

    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result v5

    const/16 v7, 0x41

    if-gt v5, v7, :cond_3

    add-int/2addr p5, p4

    shr-int/lit8 p4, p5, 0x1

    aput p4, p1, v2

    invoke-virtual {p0, p4, v0, v1, v3}, Lk;->a(I[I[I[I)I

    aget p4, v0, v4

    sub-int/2addr p4, p2

    aget p2, v0, v6

    sub-int/2addr p2, p3

    invoke-static {p4, p2}, Lam;->d(II)I

    move-result p3

    aget p5, v1, v6

    invoke-static {p4, p5}, Lam;->a(II)I

    move-result p4

    aget p5, v1, v4

    invoke-static {p2, p5}, Lam;->a(II)I

    move-result p2

    sub-int/2addr p4, p2

    if-gez p4, :cond_5

    neg-int p3, p3

    :cond_5
    aput p3, p1, v4

    return-void
.end method

.method public final b()I
    .locals 1

    iget v0, p0, Lk;->j:I

    return v0
.end method

.method public final b(I)I
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    iget v2, p0, Lk;->k:I

    if-ge v1, v2, :cond_1

    iget-object v2, p0, Lk;->i:[B

    aget-byte v2, v2, v1

    if-ne v2, p1, :cond_0

    iget-object p1, p0, Lk;->f:[I

    aget p1, p1, v1

    return p1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method public final b(II)I
    .locals 1

    iget-object v0, p0, Lk;->m:[I

    aget p1, v0, p1

    iget-object v0, p0, Lk;->m:[I

    aget p2, v0, p2

    sub-int/2addr p2, p1

    iget p1, p0, Lk;->j:I

    shr-int/lit8 p1, p1, 0x1

    iget v0, p0, Lk;->j:I

    if-le p2, p1, :cond_0

    sub-int/2addr p2, v0

    goto :goto_0

    :cond_0
    neg-int p1, v0

    shr-int/lit8 p1, p1, 0x1

    if-ge p2, p1, :cond_1

    iget p1, p0, Lk;->j:I

    add-int/2addr p2, p1

    :cond_1
    :goto_0
    return p2
.end method

.method public final c()I
    .locals 1

    iget v0, p0, Lk;->k:I

    return v0
.end method

.method public final c(I)I
    .locals 1

    iget-object v0, p0, Lk;->g:[B

    aget-byte p1, v0, p1

    return p1
.end method

.method public final c(II)I
    .locals 1

    sub-int/2addr p2, p1

    iget p1, p0, Lk;->j:I

    shr-int/lit8 p1, p1, 0x1

    iget v0, p0, Lk;->j:I

    if-le p2, p1, :cond_0

    sub-int/2addr p2, v0

    goto :goto_0

    :cond_0
    neg-int p1, v0

    shr-int/lit8 p1, p1, 0x1

    if-ge p2, p1, :cond_1

    iget p1, p0, Lk;->j:I

    add-int/2addr p2, p1

    :cond_1
    :goto_0
    return p2
.end method

.method public final d()I
    .locals 5

    iget v0, p0, Lk;->r:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lk;->r:I

    iget-object v1, p0, Lk;->l:[I

    const/4 v2, 0x0

    aput v2, v1, v0

    iget-object v1, p0, Lk;->m:[I

    aput v2, v1, v0

    iget-object v1, p0, Lk;->n:[[I

    aget-object v1, v1, v0

    aput v2, v1, v2

    iget-object v1, p0, Lk;->n:[[I

    aget-object v1, v1, v0

    const/4 v3, 0x1

    aput v2, v1, v3

    iget-object v1, p0, Lk;->n:[[I

    aget-object v1, v1, v0

    const/4 v4, 0x2

    aput v2, v1, v4

    iget-object v1, p0, Lk;->o:[[I

    aget-object v1, v1, v0

    aput v2, v1, v2

    iget-object v1, p0, Lk;->o:[[I

    aget-object v1, v1, v0

    aput v2, v1, v3

    iget-object v1, p0, Lk;->o:[[I

    aget-object v1, v1, v0

    aput v2, v1, v4

    iget-object v1, p0, Lk;->p:[[I

    aget-object v1, v1, v0

    aput v2, v1, v2

    iget-object v1, p0, Lk;->p:[[I

    aget-object v1, v1, v0

    aput v2, v1, v3

    iget-object v1, p0, Lk;->p:[[I

    aget-object v1, v1, v0

    aput v2, v1, v4

    iget-object v1, p0, Lk;->q:[B

    aput-byte v3, v1, v0

    return v0
.end method

.method public final d(I)I
    .locals 1

    iget-object v0, p0, Lk;->h:[B

    aget-byte p1, v0, p1

    return p1
.end method

.method public final d(II)V
    .locals 1

    iget-object v0, p0, Lk;->m:[I

    aget v0, v0, p1

    add-int/2addr v0, p2

    invoke-virtual {p0, p1, v0}, Lk;->a(II)V

    return-void
.end method

.method public final e(I)I
    .locals 1

    iget-object v0, p0, Lk;->i:[B

    aget-byte p1, v0, p1

    return p1
.end method

.method public final f(I)I
    .locals 1

    invoke-direct {p0, p1}, Lk;->l(I)V

    iget-object v0, p0, Lk;->l:[I

    aget p1, v0, p1

    return p1
.end method

.method public final g(I)I
    .locals 1

    iget v0, p0, Lk;->j:I

    if-le p1, v0, :cond_0

    iget v0, p0, Lk;->j:I

    sub-int/2addr p1, v0

    :cond_0
    if-gez p1, :cond_1

    iget v0, p0, Lk;->j:I

    add-int/2addr p1, v0

    :cond_1
    return p1
.end method

.method public final h(I)I
    .locals 1

    iget-object v0, p0, Lk;->m:[I

    aget p1, v0, p1

    return p1
.end method

.method public final i(I)[I
    .locals 1

    invoke-direct {p0, p1}, Lk;->l(I)V

    iget-object v0, p0, Lk;->n:[[I

    aget-object p1, v0, p1

    return-object p1
.end method

.method public final j(I)[I
    .locals 1

    invoke-direct {p0, p1}, Lk;->l(I)V

    iget-object v0, p0, Lk;->o:[[I

    aget-object p1, v0, p1

    return-object p1
.end method

.method public final k(I)I
    .locals 6

    iget-object v0, p0, Lk;->d:[I

    iget v1, p0, Lk;->k:I

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    const/4 v4, 0x0

    :cond_0
    aget v5, v0, v4

    add-int/2addr v5, v3

    if-ge v5, p1, :cond_1

    aget v5, v0, v4

    add-int/2addr v3, v5

    add-int/lit8 v4, v4, 0x1

    if-ne v4, v1, :cond_0

    goto :goto_0

    :cond_1
    return v4
.end method
