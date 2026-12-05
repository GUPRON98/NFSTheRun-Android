.class public final Lh;
.super Ljava/lang/Object;


# instance fields
.field public a:[[I

.field public b:Lai;

.field public c:S

.field public d:I

.field public e:I

.field public f:Z

.field public g:I

.field private h:[I

.field private i:Lad;

.field private j:[S

.field private k:I

.field private l:I

.field private m:Ljavax/microedition/lcdui/Image;

.field private n:Z

.field private o:I

.field private p:I


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/io/DataInputStream;Lad;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lh;->h:[I

    iput-object v0, p0, Lh;->a:[[I

    iput-object v0, p0, Lh;->b:Lai;

    iput-object v0, p0, Lh;->i:Lad;

    const/4 v0, 0x0

    iput-short v0, p0, Lh;->c:S

    const/16 v1, 0x8

    new-array v1, v1, [S

    iput-object v1, p0, Lh;->j:[S

    const/4 v1, -0x1

    iput v1, p0, Lh;->k:I

    iput v1, p0, Lh;->l:I

    iput v1, p0, Lh;->e:I

    iput v0, p0, Lh;->g:I

    iput-object p2, p0, Lh;->i:Lad;

    iput v1, p0, Lh;->g:I

    iget-object p2, p0, Lh;->j:[S

    aput-short v1, p2, v0

    const/4 p2, 0x1

    iput-short p2, p0, Lh;->c:S

    iput v0, p0, Lh;->d:I

    invoke-direct {p0, p1}, Lh;->a(Ljava/io/DataInputStream;)V

    return-void
.end method

.method private static a(BBS)I
    .locals 0

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p1, p1, 0x8

    or-int/2addr p0, p1

    shl-int/lit8 p1, p2, 0x10

    or-int/2addr p0, p1

    return p0
.end method

.method private a(IZ)V
    .locals 7

    iget-object v0, p0, Lh;->a:[[I

    invoke-virtual {p0}, Lh;->g()I

    move-result v1

    aget-object v0, v0, v1

    const/4 v1, 0x0

    aget v2, v0, v1

    const/4 v3, 0x1

    aget v4, v0, v3

    :goto_0
    const/4 v5, 0x0

    :goto_1
    if-nez v5, :cond_5

    add-int/2addr v4, p1

    if-lt v4, v2, :cond_1

    if-lez p1, :cond_0

    if-eqz p2, :cond_0

    const/4 v4, 0x0

    goto :goto_2

    :cond_0
    return-void

    :cond_1
    if-gez v4, :cond_3

    if-gez p1, :cond_2

    if-eqz p2, :cond_2

    add-int/lit8 v4, v2, -0x1

    goto :goto_2

    :cond_2
    return-void

    :cond_3
    :goto_2
    iget-object v5, p0, Lh;->b:Lai;

    shl-int/lit8 v6, v4, 0x2

    add-int/lit8 v6, v6, 0x4

    aget v6, v0, v6

    invoke-virtual {v5, v6}, Lai;->o(I)Z

    move-result v5

    if-nez v5, :cond_4

    goto :goto_0

    :cond_4
    const/4 v5, 0x1

    goto :goto_1

    :cond_5
    if-eqz v5, :cond_6

    invoke-virtual {p0, v4}, Lh;->k(I)V

    :cond_6
    return-void
.end method

.method private a(Ljava/io/DataInputStream;)V
    .locals 14

    :try_start_0
    invoke-virtual {p1}, Ljava/io/DataInputStream;->readByte()B

    move-result v0

    mul-int/lit8 v0, v0, 0xb

    new-array v1, v0, [I

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v0, :cond_2

    invoke-static {p1}, Lh;->b(Ljava/io/DataInputStream;)S

    move-result v4

    aput v4, v1, v3

    add-int/lit8 v4, v3, 0x1

    invoke-static {p1}, Lh;->b(Ljava/io/DataInputStream;)S

    move-result v5

    aput v5, v1, v4

    invoke-virtual {p1}, Ljava/io/DataInputStream;->readByte()B

    move-result v4

    const/4 v5, 0x0

    :goto_1
    if-ge v5, v4, :cond_0

    invoke-virtual {p1}, Ljava/io/DataInputStream;->readByte()B

    move-result v6

    invoke-virtual {p1}, Ljava/io/DataInputStream;->readByte()B

    move-result v7

    invoke-static {p1}, Lh;->b(Ljava/io/DataInputStream;)S

    move-result v8

    add-int v9, v3, v5

    add-int/lit8 v9, v9, 0x5

    invoke-static {v6, v7, v8}, Lh;->a(BBS)I

    move-result v6

    aput v6, v1, v9

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_0
    :goto_2
    const/4 v5, 0x6

    if-ge v4, v5, :cond_1

    add-int v5, v3, v4

    add-int/lit8 v5, v5, 0x5

    invoke-static {v2, v2, v2}, Lh;->a(BBS)I

    move-result v6

    aput v6, v1, v5

    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :cond_1
    add-int/lit8 v3, v3, 0xb

    goto :goto_0

    :cond_2
    iput-object v1, p0, Lh;->h:[I

    invoke-virtual {p1}, Ljava/io/DataInputStream;->readByte()B

    move-result v0

    new-array v1, v0, [[I

    const/4 v3, 0x0

    :goto_3
    if-ge v3, v0, :cond_6

    invoke-virtual {p1}, Ljava/io/DataInputStream;->readByte()B

    move-result v4

    invoke-virtual {p1}, Ljava/io/DataInputStream;->readByte()B

    move-result v5

    int-to-short v5, v5

    shl-int/lit8 v6, v5, 0x2

    const/4 v7, 0x4

    add-int/2addr v6, v7

    new-array v8, v6, [I

    aput v5, v8, v2

    const/4 v5, 0x1

    aput v2, v8, v5

    const/4 v9, 0x2

    aput v4, v8, v9

    const/4 v4, 0x3

    aput v5, v8, v4

    :goto_4
    if-ge v7, v6, :cond_5

    invoke-static {p1}, Lh;->b(Ljava/io/DataInputStream;)S

    move-result v5

    aput v5, v8, v7

    invoke-virtual {p1}, Ljava/io/DataInputStream;->readByte()B

    move-result v5

    const/4 v9, 0x0

    :goto_5
    if-ge v9, v5, :cond_3

    invoke-virtual {p1}, Ljava/io/DataInputStream;->readByte()B

    move-result v10

    invoke-virtual {p1}, Ljava/io/DataInputStream;->readByte()B

    move-result v11

    invoke-static {p1}, Lh;->b(Ljava/io/DataInputStream;)S

    move-result v12

    add-int/lit8 v13, v7, 0x1

    add-int/2addr v13, v9

    invoke-static {v10, v11, v12}, Lh;->a(BBS)I

    move-result v10

    aput v10, v8, v13

    add-int/lit8 v9, v9, 0x1

    goto :goto_5

    :cond_3
    :goto_6
    if-ge v5, v4, :cond_4

    add-int/lit8 v9, v7, 0x1

    add-int/2addr v9, v5

    invoke-static {v2, v2, v2}, Lh;->a(BBS)I

    move-result v10

    aput v10, v8, v9

    add-int/lit8 v5, v5, 0x1

    goto :goto_6

    :cond_4
    add-int/lit8 v7, v7, 0x4

    goto :goto_4

    :cond_5
    aput-object v8, v1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    :cond_6
    iput-object v1, p0, Lh;->a:[[I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    const/4 p1, 0x0

    iput-object p1, p0, Lh;->h:[I

    iput-object p1, p0, Lh;->a:[[I

    return-void
.end method

.method private a(Ljavax/microedition/lcdui/Graphics;IIIII)V
    .locals 9

    invoke-virtual {p0, p2}, Lh;->h(I)I

    move-result v2

    invoke-direct {p0, p2}, Lh;->m(I)I

    move-result v7

    const/4 p3, -0x1

    if-eq v2, p3, :cond_1

    iget-object v0, p0, Lh;->i:Lad;

    iget p3, p0, Lh;->g:I

    if-eq p3, p2, :cond_0

    const/4 p2, 0x1

    const/4 v8, 0x1

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    const/4 v8, 0x0

    :goto_0
    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v1, p1

    move v5, p5

    move v6, p6

    invoke-virtual/range {v0 .. v8}, Lad;->a(Ljavax/microedition/lcdui/Graphics;IIIIIIZ)V

    :cond_1
    return-void
.end method

.method private static a(Lai;III)Z
    .locals 1

    int-to-byte p1, p1

    const/4 v0, 0x0

    packed-switch p1, :pswitch_data_0

    return v0

    :pswitch_0
    const/high16 p1, 0x80000

    const/4 v0, 0x2

    :goto_0
    invoke-virtual {p0, p2, p3, p1, v0}, Lai;->b(IIII)Z

    move-result p0

    return p0

    :pswitch_1
    const/16 p1, 0x1020

    const/4 v0, 0x1

    goto :goto_0

    :pswitch_2
    const/16 p1, 0x4100

    goto :goto_0

    :pswitch_3
    const/16 p1, 0x2004

    goto :goto_0

    :pswitch_4
    const p1, 0x10040

    goto :goto_0

    :pswitch_5
    const p1, 0x8010

    goto :goto_0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static b(Ljava/io/DataInputStream;)S
    .locals 0

    :try_start_0
    invoke-virtual {p0}, Ljava/io/DataInputStream;->readShort()S

    move-result p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    move-exception p0

    const/4 p0, -0x1

    return p0
.end method

.method private c(II)V
    .locals 1

    mul-int/lit8 p1, p1, 0xb

    add-int/lit8 p1, p1, 0x2

    if-ltz p1, :cond_0

    iget-object v0, p0, Lh;->h:[I

    array-length v0, v0

    if-ge p1, v0, :cond_0

    iget-object v0, p0, Lh;->h:[I

    aput p2, v0, p1

    :cond_0
    return-void
.end method

.method private d(II)V
    .locals 1

    mul-int/lit8 p1, p1, 0xb

    add-int/lit8 p1, p1, 0x3

    if-ltz p1, :cond_0

    iget-object v0, p0, Lh;->h:[I

    array-length v0, v0

    if-ge p1, v0, :cond_0

    iget-object v0, p0, Lh;->h:[I

    aput p2, v0, p1

    :cond_0
    return-void
.end method

.method private e(II)V
    .locals 3

    iget-object v0, p0, Lh;->h:[I

    mul-int/lit8 v1, p1, 0xb

    add-int/lit8 v1, v1, 0x4

    aput p2, v0, v1

    const/16 v0, 0xff

    iput v0, p0, Lh;->p:I

    invoke-virtual {p0, p1}, Lh;->h(I)I

    move-result v0

    const/16 v1, 0x1f4

    const/4 v2, 0x0

    packed-switch p2, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    return-void

    :pswitch_1
    invoke-direct {p0, p1, v2}, Lh;->c(II)V

    return-void

    :pswitch_2
    iget-object p2, p0, Lh;->i:Lad;

    invoke-virtual {p2, v0, v2}, Lad;->c(II)I

    move-result p2

    invoke-direct {p0, p1, p2}, Lh;->c(II)V

    return-void

    :pswitch_3
    iput v1, p0, Lh;->o:I

    iput v2, p0, Lh;->p:I

    return-void

    :pswitch_4
    iput v1, p0, Lh;->o:I

    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch -0x5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private h()V
    .locals 3

    iget-short v0, p0, Lh;->c:S

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    int-to-short v0, v0

    iput-short v0, p0, Lh;->c:S

    iget-short v0, p0, Lh;->c:S

    if-lez v0, :cond_0

    iget-object v0, p0, Lh;->j:[S

    iget-short v2, p0, Lh;->c:S

    sub-int/2addr v2, v1

    aget-short v0, v0, v2

    iput v0, p0, Lh;->g:I

    iget-object v0, p0, Lh;->b:Lai;

    iget v2, p0, Lh;->g:I

    invoke-virtual {v0, v2}, Lai;->g(I)V

    goto :goto_0

    :cond_0
    const/4 v0, -0x1

    iput v0, p0, Lh;->g:I

    :goto_0
    iput-boolean v1, p0, Lh;->n:Z

    return-void
.end method

.method private i()V
    .locals 3

    invoke-static {}, Lai;->N()V

    iget v0, p0, Lh;->g:I

    iput v0, p0, Lh;->e:I

    iget v0, p0, Lh;->k:I

    iget v1, p0, Lh;->d:I

    const/4 v2, 0x0

    iput v2, p0, Lh;->d:I

    packed-switch v1, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    iget v1, p0, Lh;->l:I

    invoke-static {v1, v0}, Laf;->b(II)V

    goto :goto_1

    :pswitch_1
    invoke-direct {p0}, Lh;->h()V

    :pswitch_2
    invoke-virtual {p0, v0}, Lh;->a(I)V

    :goto_0
    iget-object v1, p0, Lh;->b:Lai;

    invoke-virtual {v1, v0}, Lai;->f(I)V

    invoke-virtual {p0, v0}, Lh;->c(I)V

    return-void

    :pswitch_3
    invoke-direct {p0}, Lh;->h()V

    return-void

    :pswitch_4
    invoke-virtual {p0}, Lh;->a()V

    invoke-virtual {p0, v0}, Lh;->a(I)V

    iput v0, p0, Lh;->g:I

    iget-object v1, p0, Lh;->i:Lad;

    invoke-virtual {v1}, Lad;->b()V

    iget-object v1, p0, Lh;->i:Lad;

    invoke-virtual {v1}, Lad;->c()V

    goto :goto_0

    :goto_1
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_4
        :pswitch_2
        :pswitch_3
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private j()V
    .locals 6

    iget-object v0, p0, Lh;->h:[I

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    iget v3, p0, Lh;->g:I

    const/4 v4, 0x6

    if-ge v2, v4, :cond_1

    mul-int/lit8 v3, v3, 0xb

    add-int/lit8 v3, v3, 0x5

    add-int/2addr v3, v2

    aget v3, v0, v3

    int-to-byte v4, v3

    const/16 v5, 0x8

    if-ne v4, v5, :cond_0

    invoke-direct {p0, v3}, Lh;->q(I)V

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    invoke-direct {p0, v3}, Lh;->n(I)I

    move-result v0

    packed-switch v0, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    invoke-direct {p0, v3, v1}, Lh;->d(II)V

    invoke-direct {p0}, Lh;->k()V

    iget-object v0, p0, Lh;->b:Lai;

    invoke-virtual {v0}, Lai;->I()V

    goto :goto_1

    :pswitch_1
    invoke-direct {p0}, Lh;->i()V

    return-void

    :pswitch_2
    invoke-direct {p0, v3}, Lh;->l(I)V

    :goto_1
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private k()V
    .locals 2

    iget v0, p0, Lh;->g:I

    invoke-virtual {p0, v0}, Lh;->i(I)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    invoke-direct {p0, v1, v0}, Lh;->a(IZ)V

    invoke-direct {p0, v0, v0}, Lh;->a(IZ)V

    const/4 v0, 0x7

    invoke-direct {p0, v0}, Lh;->p(I)V

    :cond_0
    return-void
.end method

.method private l(I)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lh;->d(II)V

    iget-object v0, p0, Lh;->b:Lai;

    invoke-virtual {v0, p1}, Lai;->h(I)V

    invoke-direct {p0}, Lh;->k()V

    return-void
.end method

.method private m(I)I
    .locals 1

    mul-int/lit8 p1, p1, 0xb

    add-int/lit8 p1, p1, 0x2

    if-ltz p1, :cond_0

    iget-object v0, p0, Lh;->h:[I

    array-length v0, v0

    if-ge p1, v0, :cond_0

    iget-object v0, p0, Lh;->h:[I

    aget p1, v0, p1

    return p1

    :cond_0
    const/4 p1, -0x1

    return p1
.end method

.method private n(I)I
    .locals 1

    mul-int/lit8 p1, p1, 0xb

    add-int/lit8 p1, p1, 0x3

    if-ltz p1, :cond_0

    iget-object v0, p0, Lh;->h:[I

    array-length v0, v0

    if-ge p1, v0, :cond_0

    iget-object v0, p0, Lh;->h:[I

    aget p1, v0, p1

    return p1

    :cond_0
    const/4 p1, -0x1

    return p1
.end method

.method private o(I)I
    .locals 3

    invoke-virtual {p0}, Lh;->g()I

    move-result v0

    iget-object v1, p0, Lh;->a:[[I

    aget-object v1, v1, v0

    const/4 v2, 0x1

    aget v1, v1, v2

    shl-int/lit8 v1, v1, 0x2

    add-int/lit8 v1, v1, 0x4

    iget-object v2, p0, Lh;->a:[[I

    aget-object v0, v2, v0

    add-int/2addr v1, p1

    aget p1, v0, v1

    return p1
.end method

.method private p(I)V
    .locals 3

    const/4 p1, 0x0

    :cond_0
    :goto_0
    const/4 v0, 0x3

    if-ge p1, v0, :cond_1

    add-int/lit8 p1, p1, 0x1

    int-to-short v0, p1

    invoke-direct {p0, v0}, Lh;->o(I)I

    move-result v0

    int-to-byte v1, v0

    const/4 v2, 0x7

    if-ne v1, v2, :cond_0

    invoke-direct {p0, v0}, Lh;->q(I)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method private q(I)V
    .locals 6

    int-to-byte v0, p1

    shr-int/lit8 v1, p1, 0x8

    int-to-byte v1, v1

    shr-int/lit8 p1, p1, 0x10

    const/4 v2, 0x3

    const/4 v3, 0x1

    const/4 v4, 0x5

    if-ne v0, v4, :cond_0

    if-eq v1, v4, :cond_5

    const/16 v0, 0xc

    if-eq v1, v0, :cond_5

    invoke-static {}, Laf;->f()Laf;

    move-result-object v0

    invoke-virtual {v0, v3}, Laf;->d(I)V

    goto :goto_0

    :cond_0
    const/4 v4, 0x2

    const/4 v5, 0x6

    if-ne v0, v5, :cond_1

    invoke-static {}, Laf;->f()Laf;

    move-result-object v0

    invoke-virtual {v0, v4}, Laf;->d(I)V

    goto :goto_0

    :cond_1
    if-eq v0, v4, :cond_2

    if-ne v0, v3, :cond_3

    :cond_2
    if-eq v1, v3, :cond_4

    :cond_3
    if-ne v1, v5, :cond_5

    :cond_4
    invoke-static {}, Laf;->f()Laf;

    move-result-object v0

    invoke-virtual {v0, v2}, Laf;->d(I)V

    :cond_5
    :goto_0
    packed-switch v1, :pswitch_data_0

    iget-object v0, p0, Lh;->b:Lai;

    invoke-virtual {v0, v1, p1}, Lai;->a(IS)V

    return-void

    :pswitch_0
    invoke-virtual {p0, p1}, Lh;->g(I)V

    return-void

    :pswitch_1
    iput v2, p0, Lh;->d:I

    return-void

    :pswitch_2
    invoke-virtual {p0, p1}, Lh;->f(I)V

    return-void

    :pswitch_3
    invoke-virtual {p0, p1}, Lh;->e(I)V

    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method public final a()V
    .locals 1

    :goto_0
    iget-short v0, p0, Lh;->c:S

    if-lez v0, :cond_0

    invoke-direct {p0}, Lh;->h()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final a(I)V
    .locals 3

    iget-object v0, p0, Lh;->j:[S

    iget-short v1, p0, Lh;->c:S

    add-int/lit8 v2, v1, 0x1

    int-to-short v2, v2

    iput-short v2, p0, Lh;->c:S

    int-to-short v2, p1

    aput-short v2, v0, v1

    iput p1, p0, Lh;->g:I

    iget-object v0, p0, Lh;->b:Lai;

    invoke-virtual {v0, p1}, Lai;->g(I)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lh;->n:Z

    return-void
.end method

.method public final a(II)V
    .locals 1

    iget v0, p0, Lh;->d:I

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lh;->i()V

    :cond_0
    const/4 v0, 0x5

    iput v0, p0, Lh;->d:I

    iput p1, p0, Lh;->l:I

    iput p2, p0, Lh;->k:I

    return-void
.end method

.method public final a(I[I)V
    .locals 10

    invoke-virtual {p0}, Lh;->c()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Laf;->f()Laf;

    move-result-object v0

    invoke-virtual {v0}, Laf;->v()Lai;

    move-result-object v0

    iget-object v1, p0, Lh;->h:[I

    packed-switch p1, :pswitch_data_0

    goto/16 :goto_4

    :pswitch_0
    const/4 p1, 0x1

    aget v2, p2, p1

    const/4 v3, 0x0

    aget p2, p2, v3

    invoke-virtual {p0}, Lh;->g()I

    move-result v4

    const/4 v5, 0x3

    const/4 v6, -0x1

    if-eq v4, v6, :cond_2

    const/4 v7, 0x0

    :cond_1
    if-ge v7, v5, :cond_2

    add-int/lit8 v7, v7, 0x1

    int-to-short v8, v7

    invoke-direct {p0, v8}, Lh;->o(I)I

    move-result v8

    invoke-static {v0, v8, v2, p2}, Lh;->a(Lai;III)Z

    move-result v9

    if-eqz v9, :cond_1

    iget-object p1, p0, Lh;->b:Lai;

    invoke-virtual {p1}, Lai;->M()V

    invoke-direct {p0, v8}, Lh;->q(I)V

    return-void

    :cond_2
    const/4 v7, 0x0

    :goto_0
    const/4 v8, 0x6

    if-ge v7, v8, :cond_4

    iget v8, p0, Lh;->g:I

    mul-int/lit8 v8, v8, 0xb

    add-int/lit8 v8, v8, 0x5

    add-int/2addr v8, v7

    aget v8, v1, v8

    invoke-static {v0, v8, v2, p2}, Lh;->a(Lai;III)Z

    move-result v9

    if-eqz v9, :cond_3

    invoke-direct {p0, v8}, Lh;->q(I)V

    return-void

    :cond_3
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    :cond_4
    if-eq v4, v6, :cond_9

    iget-object v1, p0, Lh;->a:[[I

    aget-object v1, v1, v4

    const/4 v7, 0x2

    aget v1, v1, v7

    if-ne v1, v7, :cond_5

    const/16 v1, 0x4100

    const/16 v7, 0x2004

    goto :goto_1

    :cond_5
    const v1, 0x10040

    const v7, 0x8010

    :goto_1
    invoke-virtual {v0, v2, p2, v1, v3}, Lai;->b(IIII)Z

    move-result v1

    if-eqz v1, :cond_6

    const/4 v6, 0x1

    goto :goto_2

    :cond_6
    invoke-virtual {v0, v2, p2, v7, v3}, Lai;->b(IIII)Z

    move-result p2

    if-eqz p2, :cond_7

    goto :goto_2

    :cond_7
    const/4 v6, 0x0

    :goto_2
    if-eqz v6, :cond_9

    invoke-static {}, Laf;->f()Laf;

    move-result-object p2

    invoke-virtual {p2, v5}, Laf;->d(I)V

    iget-object p2, p0, Lh;->a:[[I

    aget-object p2, p2, v4

    aget p2, p2, v5

    if-ne p2, p1, :cond_8

    goto :goto_3

    :cond_8
    const/4 p1, 0x0

    :goto_3
    invoke-direct {p0, v6, p1}, Lh;->a(IZ)V

    :cond_9
    :goto_4
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final a(Ljavax/microedition/lcdui/Graphics;IIIIZ)V
    .locals 12

    const/4 v7, 0x0

    invoke-virtual {p1, v7}, Ljavax/microedition/lcdui/Graphics;->setColor(I)V

    invoke-static {}, Laf;->f()Laf;

    move-result-object v1

    invoke-virtual {v1}, Ljavax/microedition/lcdui/Displayable;->getWidth()I

    move-result v2

    invoke-virtual {v1}, Ljavax/microedition/lcdui/Displayable;->getHeight()I

    move-result v3

    invoke-virtual {p1, v7, v7, v2, v3}, Ljavax/microedition/lcdui/Graphics;->setClip(IIII)V

    if-eqz p6, :cond_0

    invoke-virtual {v1}, Ljavax/microedition/lcdui/Displayable;->getWidth()I

    move-result v2

    invoke-virtual {v1}, Ljavax/microedition/lcdui/Displayable;->getHeight()I

    move-result v1

    invoke-virtual {p1, v7, v7, v2, v1}, Ljavax/microedition/lcdui/Graphics;->fillRect(IIII)V

    :cond_0
    iget-short v8, p0, Lh;->c:S

    iget-object v9, p0, Lh;->j:[S

    iget-boolean v1, p0, Lh;->f:Z

    if-eqz v1, :cond_5

    iget-boolean v1, p0, Lh;->n:Z

    const/4 v10, 0x1

    if-eqz v1, :cond_3

    iget-short v1, p0, Lh;->c:S

    if-le v1, v10, :cond_3

    iget-object v1, p0, Lh;->m:Ljavax/microedition/lcdui/Image;

    if-nez v1, :cond_1

    invoke-static/range {p4 .. p5}, Ljavax/microedition/lcdui/Image;->createImage(II)Ljavax/microedition/lcdui/Image;

    move-result-object v1

    iput-object v1, p0, Lh;->m:Ljavax/microedition/lcdui/Image;

    :cond_1
    iget-object v1, p0, Lh;->m:Ljavax/microedition/lcdui/Image;

    invoke-virtual {v1}, Ljavax/microedition/lcdui/Image;->getGraphics()Ljavax/microedition/lcdui/Graphics;

    move-result-object v1

    invoke-static {v1}, Lw;->a(Ljavax/microedition/lcdui/Graphics;)V

    const/4 v11, 0x0

    :goto_0
    add-int/lit8 v2, v8, -0x1

    if-ge v11, v2, :cond_2

    aget-short v2, v9, v11

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v0, p0

    move/from16 v5, p4

    move/from16 v6, p5

    invoke-direct/range {v0 .. v6}, Lh;->a(Ljavax/microedition/lcdui/Graphics;IIIII)V

    add-int/lit8 v11, v11, 0x1

    goto :goto_0

    :cond_2
    invoke-static {p1}, Lw;->a(Ljavax/microedition/lcdui/Graphics;)V

    iput-boolean v7, p0, Lh;->n:Z

    :cond_3
    if-le v8, v10, :cond_4

    iget-object v1, p0, Lh;->m:Ljavax/microedition/lcdui/Image;

    invoke-virtual {p1, v1, v7, v7, v7}, Ljavax/microedition/lcdui/Graphics;->drawImage(Ljavax/microedition/lcdui/Image;III)V

    :cond_4
    sub-int/2addr v8, v10

    aget-short v2, v9, v8

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v0, p0

    move-object v1, p1

    move/from16 v5, p4

    move/from16 v6, p5

    invoke-direct/range {v0 .. v6}, Lh;->a(Ljavax/microedition/lcdui/Graphics;IIIII)V

    goto :goto_2

    :cond_5
    :goto_1
    if-ge v7, v8, :cond_6

    aget-short v2, v9, v7

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v0, p0

    move-object v1, p1

    move/from16 v5, p4

    move/from16 v6, p5

    invoke-direct/range {v0 .. v6}, Lh;->a(Ljavax/microedition/lcdui/Graphics;IIIII)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :cond_6
    :goto_2
    iget v2, p0, Lh;->p:I

    const/16 v3, 0xff

    if-ge v2, v3, :cond_7

    invoke-static {}, Laf;->f()Laf;

    move-result-object v2

    iget v3, p0, Lh;->p:I

    invoke-virtual {v2, p1, v3}, Laf;->a(Ljavax/microedition/lcdui/Graphics;I)V

    :cond_7
    return-void
.end method

.method public final b()V
    .locals 2

    iget v0, p0, Lh;->g:I

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lh;->d(II)V

    return-void
.end method

.method public final b(I)V
    .locals 6

    iget-object v0, p0, Lh;->i:Lad;

    invoke-virtual {v0, p1}, Lad;->a(I)V

    iget-object v0, p0, Lh;->i:Lad;

    invoke-virtual {v0, p1}, Lad;->b(I)V

    iget v0, p0, Lh;->g:I

    invoke-direct {p0, v0}, Lh;->n(I)I

    move-result v1

    const/4 v2, 0x4

    const/4 v3, 0x0

    const/4 v4, -0x1

    if-nez v1, :cond_5

    iget p1, p0, Lh;->d:I

    if-eqz p1, :cond_b

    iget-object p1, p0, Lh;->b:Lai;

    invoke-virtual {p1}, Lai;->L()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-direct {p0, v0, v2}, Lh;->d(II)V

    return-void

    :cond_0
    iget p1, p0, Lh;->d:I

    const/4 v1, 0x2

    if-ne p1, v1, :cond_1

    invoke-direct {p0}, Lh;->i()V

    return-void

    :cond_1
    invoke-virtual {p0, v0}, Lh;->h(I)I

    move-result p1

    iget-object v2, p0, Lh;->b:Lai;

    invoke-virtual {v2, v0}, Lai;->j(I)I

    move-result v2

    const/4 v5, -0x4

    if-eq v2, v5, :cond_3

    const/4 v5, -0x5

    if-eq v2, v5, :cond_3

    if-eq p1, v4, :cond_2

    iget-object v5, p0, Lh;->i:Lad;

    invoke-virtual {v5, p1, v3}, Lad;->c(II)I

    move-result p1

    if-ne p1, v4, :cond_3

    :cond_2
    const/4 v2, -0x1

    :cond_3
    if-ne v2, v4, :cond_4

    invoke-direct {p0}, Lh;->i()V

    return-void

    :cond_4
    invoke-direct {p0, v0, v1}, Lh;->d(II)V

    invoke-direct {p0, v0, v2}, Lh;->e(II)V

    return-void

    :cond_5
    if-eq v1, v2, :cond_b

    mul-int/lit8 v1, v0, 0xb

    add-int/2addr v1, v2

    if-ltz v1, :cond_6

    iget-object v2, p0, Lh;->h:[I

    array-length v2, v2

    if-ge v1, v2, :cond_6

    iget-object v2, p0, Lh;->h:[I

    aget v4, v2, v1

    :cond_6
    invoke-virtual {p0, v0}, Lh;->h(I)I

    move-result v1

    invoke-direct {p0, v0}, Lh;->m(I)I

    move-result v2

    const/16 v5, 0xff

    packed-switch v4, :pswitch_data_0

    :pswitch_0
    iget-object v3, p0, Lh;->i:Lad;

    invoke-virtual {v3, v1, v2}, Lad;->c(II)I

    move-result v1

    add-int/2addr v2, p1

    if-lt v2, v1, :cond_a

    invoke-direct {p0, v0, v1}, Lh;->c(II)V

    invoke-direct {p0}, Lh;->j()V

    return-void

    :pswitch_1
    invoke-direct {p0, v0, v3}, Lh;->d(II)V

    return-void

    :pswitch_2
    shl-int/lit8 p1, p1, 0x1

    sub-int/2addr v2, p1

    if-gtz v2, :cond_7

    invoke-direct {p0, v0, v3}, Lh;->c(II)V

    invoke-direct {p0}, Lh;->j()V

    return-void

    :cond_7
    invoke-direct {p0, v0, v2}, Lh;->c(II)V

    return-void

    :pswitch_3
    iget v0, p0, Lh;->o:I

    sub-int/2addr v0, p1

    iput v0, p0, Lh;->o:I

    iget p1, p0, Lh;->o:I

    if-gez p1, :cond_8

    iput v5, p0, Lh;->p:I

    invoke-direct {p0}, Lh;->j()V

    return-void

    :cond_8
    iget p1, p0, Lh;->o:I

    mul-int/lit16 p1, p1, 0xff

    div-int/lit16 p1, p1, 0x1f4

    sub-int/2addr v5, p1

    iput v5, p0, Lh;->p:I

    return-void

    :pswitch_4
    iget v0, p0, Lh;->o:I

    sub-int/2addr v0, p1

    iput v0, p0, Lh;->o:I

    iget p1, p0, Lh;->o:I

    if-gez p1, :cond_9

    iput v3, p0, Lh;->p:I

    invoke-direct {p0}, Lh;->j()V

    return-void

    :cond_9
    iget p1, p0, Lh;->o:I

    mul-int/lit16 p1, p1, 0xff

    div-int/lit16 p1, p1, 0x1f4

    iput p1, p0, Lh;->p:I

    return-void

    :cond_a
    invoke-direct {p0, v0, v2}, Lh;->c(II)V

    :cond_b
    return-void

    :pswitch_data_0
    .packed-switch -0x5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public final b(II)V
    .locals 1

    iget-object v0, p0, Lh;->a:[[I

    aget-object p1, v0, p1

    const/4 v0, 0x1

    aput p2, p1, v0

    return-void
.end method

.method public final c(I)V
    .locals 5

    invoke-virtual {p0, p1}, Lh;->h(I)I

    move-result v0

    iget-object v1, p0, Lh;->b:Lai;

    invoke-virtual {v1, p1}, Lai;->i(I)I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, -0x1

    if-eq v0, v3, :cond_0

    iget-object v4, p0, Lh;->i:Lad;

    invoke-virtual {v4, v0, v2}, Lad;->c(II)I

    move-result v4

    goto :goto_0

    :cond_0
    const/4 v4, -0x1

    :goto_0
    if-ne v0, v3, :cond_1

    goto :goto_2

    :cond_1
    if-eq v1, v3, :cond_3

    if-ne v4, v3, :cond_2

    goto :goto_1

    :cond_2
    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lh;->d(II)V

    goto :goto_3

    :cond_3
    :goto_1
    if-ne v4, v3, :cond_4

    invoke-direct {p0, p1, v2}, Lh;->c(II)V

    const/4 v1, -0x1

    goto :goto_2

    :cond_4
    invoke-direct {p0, p1, v4}, Lh;->c(II)V

    :goto_2
    invoke-direct {p0, p1}, Lh;->l(I)V

    :goto_3
    invoke-direct {p0, p1, v1}, Lh;->e(II)V

    return-void
.end method

.method public final c()Z
    .locals 1

    iget v0, p0, Lh;->g:I

    invoke-direct {p0, v0}, Lh;->n(I)I

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public final d(I)V
    .locals 6

    iget v0, p0, Lh;->g:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/16 v3, 0x17

    if-ne v0, v3, :cond_0

    const/16 v0, 0x16

    const/4 v4, 0x1

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    :goto_0
    invoke-virtual {p0, v0}, Lh;->h(I)I

    move-result v5

    if-ltz p1, :cond_1

    iget-object v2, p0, Lh;->i:Lad;

    invoke-virtual {v2, v5, p1}, Lad;->b(II)I

    move-result v2

    :cond_1
    const/4 v5, -0x1

    if-ne v2, v5, :cond_2

    const/4 p1, -0x1

    :cond_2
    if-ne v4, v1, :cond_3

    goto :goto_1

    :cond_3
    move v3, v0

    :goto_1
    invoke-direct {p0, v3, p1}, Lh;->e(II)V

    if-eq p1, v5, :cond_4

    const/4 p1, 0x3

    invoke-direct {p0, v3, p1}, Lh;->d(II)V

    invoke-direct {p0, v3, v2}, Lh;->c(II)V

    :cond_4
    return-void
.end method

.method public final d()Z
    .locals 2

    iget v0, p0, Lh;->d:I

    const/4 v1, 0x5

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public final e(I)V
    .locals 1

    iget v0, p0, Lh;->d:I

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lh;->i()V

    :cond_0
    iput p1, p0, Lh;->k:I

    const/4 p1, 0x1

    iput p1, p0, Lh;->d:I

    return-void
.end method

.method public final e()Z
    .locals 1

    iget v0, p0, Lh;->g:I

    invoke-direct {p0, v0}, Lh;->n(I)I

    move-result v0

    if-nez v0, :cond_0

    iget v0, p0, Lh;->d:I

    if-nez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public final f()I
    .locals 1

    iget v0, p0, Lh;->g:I

    return v0
.end method

.method public final f(I)V
    .locals 1

    iget v0, p0, Lh;->d:I

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lh;->i()V

    :cond_0
    iput p1, p0, Lh;->k:I

    const/4 p1, 0x2

    iput p1, p0, Lh;->d:I

    return-void
.end method

.method public final g()I
    .locals 1

    iget v0, p0, Lh;->g:I

    invoke-virtual {p0, v0}, Lh;->i(I)I

    move-result v0

    return v0
.end method

.method public final g(I)V
    .locals 1

    iget v0, p0, Lh;->d:I

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lh;->i()V

    :cond_0
    iput p1, p0, Lh;->k:I

    const/4 p1, 0x4

    iput p1, p0, Lh;->d:I

    return-void
.end method

.method public final h(I)I
    .locals 1

    mul-int/lit8 p1, p1, 0xb

    if-ltz p1, :cond_0

    iget-object v0, p0, Lh;->h:[I

    array-length v0, v0

    if-ge p1, v0, :cond_0

    iget-object v0, p0, Lh;->h:[I

    aget p1, v0, p1

    goto :goto_0

    :cond_0
    const/4 p1, -0x1

    :goto_0
    iget-object v0, p0, Lh;->b:Lai;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lh;->b:Lai;

    invoke-virtual {v0, p1}, Lai;->m(I)I

    move-result p1

    :cond_1
    return p1
.end method

.method public final i(I)I
    .locals 1

    mul-int/lit8 p1, p1, 0xb

    add-int/lit8 p1, p1, 0x1

    if-ltz p1, :cond_0

    iget-object v0, p0, Lh;->h:[I

    array-length v0, v0

    if-ge p1, v0, :cond_0

    iget-object v0, p0, Lh;->h:[I

    aget p1, v0, p1

    goto :goto_0

    :cond_0
    const/4 p1, -0x1

    :goto_0
    iget-object v0, p0, Lh;->b:Lai;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lh;->b:Lai;

    invoke-virtual {v0, p1}, Lai;->l(I)I

    move-result p1

    :cond_1
    return p1
.end method

.method public final j(I)I
    .locals 1

    iget-object v0, p0, Lh;->a:[[I

    aget-object p1, v0, p1

    const/4 v0, 0x1

    aget p1, p1, v0

    return p1
.end method

.method public final k(I)V
    .locals 3

    iget-object v0, p0, Lh;->a:[[I

    invoke-virtual {p0}, Lh;->g()I

    move-result v1

    aget-object v0, v0, v1

    const/4 v1, 0x1

    int-to-short v2, p1

    aput v2, v0, v1

    iget v0, p0, Lh;->g:I

    invoke-virtual {p0, v0}, Lh;->h(I)I

    move-result v1

    iget-object v2, p0, Lh;->i:Lad;

    invoke-virtual {v2, v1, p1}, Lad;->a(II)I

    move-result p1

    invoke-direct {p0, v0, p1}, Lh;->c(II)V

    const/4 p1, 0x7

    invoke-direct {p0, p1}, Lh;->p(I)V

    return-void
.end method
