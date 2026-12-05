.class final Laa;
.super Ljava/lang/Object;


# static fields
.field private static a:I

.field private static b:Lab;

.field private static c:Lan;

.field private static d:I

.field private static e:[I

.field private static f:[[S

.field private static g:[[B

.field private static h:I

.field private static i:I

.field private static j:I

.field private static k:[I

.field private static l:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/16 v0, 0x29

    sput v0, Laa;->a:I

    const/4 v0, 0x1

    sput v0, Laa;->d:I

    const/16 v1, 0x2a

    new-array v1, v1, [I

    fill-array-data v1, :array_0

    sput-object v1, Laa;->e:[I

    const/4 v1, -0x1

    sput v1, Laa;->h:I

    sput v1, Laa;->i:I

    sput v0, Laa;->j:I

    const/4 v0, 0x6

    new-array v0, v0, [I

    sput-object v0, Laa;->k:[I

    const/4 v0, 0x0

    sput v0, Laa;->l:I

    return-void

    :array_0
    .array-data 4
        0x5
        0x1
        0x5
        0x2
        0x1
        0x2
        0x1
        0x6
        0x2
        0x5
        0x2
        0x2
        0x3
        0x6
        0x9
        0x5
        0x5
        0x11
        0x5
        0x11
        0x11
        0x2
        0x1
        0x2
        0xb
        0x2
        0x9
        0x5
        0xa
        0xa
        0x6
        0x9
        0x6
        0x5
        0x7
        0x7
        0x7
        0xe
        0x9
        0x7
        0x3
        0xa
    .end array-data
.end method

.method constructor <init>(Lab;Lan;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sput-object p1, Laa;->b:Lab;

    sput-object p2, Laa;->c:Lan;

    return-void
.end method

.method static a()V
    .locals 1

    const/4 v0, 0x1

    sput v0, Laa;->d:I

    const/4 v0, -0x1

    sput v0, Laa;->i:I

    return-void
.end method

.method static a(I)V
    .locals 1

    const/4 v0, 0x0

    sput v0, Laa;->d:I

    sput p0, Laa;->h:I

    sput v0, Laa;->i:I

    sput v0, Laa;->j:I

    return-void
.end method

.method public static a(II)V
    .locals 1

    const/4 v0, 0x6

    if-ge p0, v0, :cond_0

    sget-object v0, Laa;->k:[I

    aput p1, v0, p0

    :cond_0
    return-void
.end method

.method public static final a(Ljava/io/DataInputStream;)V
    .locals 11

    :try_start_0
    invoke-virtual {p0}, Ljava/io/DataInputStream;->readByte()B

    move-result v0

    new-array v1, v0, [[B

    sput-object v1, Laa;->g:[[B

    new-array v1, v0, [[S

    sput-object v1, Laa;->f:[[S

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_3

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_1
    sget v6, Laa;->a:I

    if-gt v3, v6, :cond_0

    invoke-virtual {p0}, Ljava/io/DataInputStream;->readInt()I

    move-result v6

    add-int/2addr v4, v6

    sget-object v7, Laa;->e:[I

    aget v7, v7, v3

    mul-int v7, v7, v6

    add-int/2addr v5, v7

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_0
    sget-object v3, Laa;->f:[[S

    new-array v4, v4, [S

    aput-object v4, v3, v2

    sget-object v3, Laa;->g:[[B

    new-array v4, v5, [B

    aput-object v4, v3, v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_2
    if-ge v3, v5, :cond_2

    invoke-virtual {p0}, Ljava/io/DataInputStream;->readByte()B

    move-result v6

    sget-object v7, Laa;->f:[[S

    aget-object v7, v7, v2

    aput-short v3, v7, v4

    sget-object v7, Laa;->g:[[B

    aget-object v7, v7, v2

    add-int/lit8 v8, v3, 0x1

    int-to-short v8, v8

    aput-byte v6, v7, v3

    sget-object v3, Laa;->e:[I

    aget v3, v3, v6

    add-int/lit8 v3, v3, -0x1

    const/4 v6, 0x0

    :goto_3
    if-ge v6, v3, :cond_1

    sget-object v7, Laa;->g:[[B

    aget-object v7, v7, v2

    add-int/lit8 v9, v8, 0x1

    int-to-short v9, v9

    invoke-virtual {p0}, Ljava/io/DataInputStream;->readByte()B

    move-result v10

    aput-byte v10, v7, v8

    add-int/lit8 v6, v6, 0x1

    move v8, v9

    goto :goto_3

    :cond_1
    add-int/lit8 v4, v4, 0x1

    move v3, v8

    goto :goto_2

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    invoke-virtual {p0}, Ljava/io/DataInputStream;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public static b()I
    .locals 3

    sget-object v0, Laa;->g:[[B

    sget v1, Laa;->h:I

    aget-object v0, v0, v1

    sget v1, Laa;->j:I

    add-int/lit8 v2, v1, 0x1

    sput v2, Laa;->j:I

    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    return v0
.end method

.method public static c()I
    .locals 4

    sget-object v0, Laa;->g:[[B

    sget v1, Laa;->h:I

    aget-object v0, v0, v1

    sget v1, Laa;->j:I

    add-int/lit8 v2, v1, 0x1

    sput v2, Laa;->j:I

    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x8

    sget-object v1, Laa;->g:[[B

    sget v2, Laa;->h:I

    aget-object v1, v1, v2

    sget v2, Laa;->j:I

    add-int/lit8 v3, v2, 0x1

    sput v3, Laa;->j:I

    aget-byte v1, v1, v2

    and-int/lit16 v1, v1, 0xff

    add-int/2addr v0, v1

    return v0
.end method

.method public static d()I
    .locals 4

    sget-object v0, Laa;->g:[[B

    sget v1, Laa;->h:I

    aget-object v0, v0, v1

    sget v1, Laa;->j:I

    add-int/lit8 v2, v1, 0x1

    sput v2, Laa;->j:I

    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x18

    sget-object v1, Laa;->g:[[B

    sget v2, Laa;->h:I

    aget-object v1, v1, v2

    sget v2, Laa;->j:I

    add-int/lit8 v3, v2, 0x1

    sput v3, Laa;->j:I

    aget-byte v1, v1, v2

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    add-int/2addr v0, v1

    sget-object v1, Laa;->g:[[B

    sget v2, Laa;->h:I

    aget-object v1, v1, v2

    sget v2, Laa;->j:I

    add-int/lit8 v3, v2, 0x1

    sput v3, Laa;->j:I

    aget-byte v1, v1, v2

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    add-int/2addr v0, v1

    sget-object v1, Laa;->g:[[B

    sget v2, Laa;->h:I

    aget-object v1, v1, v2

    sget v2, Laa;->j:I

    add-int/lit8 v3, v2, 0x1

    sput v3, Laa;->j:I

    aget-byte v1, v1, v2

    and-int/lit16 v1, v1, 0xff

    add-int/2addr v0, v1

    return v0
.end method

.method private static e()I
    .locals 3

    sget v0, Laa;->i:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    sget-object v0, Laa;->f:[[S

    sget v1, Laa;->h:I

    aget-object v0, v0, v1

    sget v1, Laa;->i:I

    aget-short v0, v0, v1

    sget-object v1, Laa;->g:[[B

    sget v2, Laa;->h:I

    aget-object v1, v1, v2

    aget-byte v1, v1, v0

    add-int/lit8 v0, v0, 0x1

    sput v0, Laa;->j:I

    :cond_0
    return v1
.end method

.method private static f()V
    .locals 4

    sget v0, Laa;->i:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    sput v0, Laa;->i:I

    sget-object v2, Laa;->f:[[S

    sget v3, Laa;->h:I

    aget-object v2, v2, v3

    array-length v2, v2

    if-ge v0, v2, :cond_0

    sget-object v0, Laa;->f:[[S

    sget v2, Laa;->h:I

    aget-object v0, v0, v2

    sget v2, Laa;->i:I

    aget-short v0, v0, v2

    add-int/2addr v0, v1

    sput v0, Laa;->j:I

    return-void

    :cond_0
    const/4 v0, -0x1

    sput v0, Laa;->i:I

    sput v1, Laa;->j:I

    return-void
.end method


# virtual methods
.method final a(ILab;)V
    .locals 10

    sget v0, Laa;->h:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_f

    sget v0, Laa;->d:I

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    goto/16 :goto_c

    :cond_0
    sget v0, Laa;->d:I

    const/4 v3, 0x2

    const/4 v4, 0x0

    if-ne v0, v3, :cond_2

    sget p2, Laa;->l:I

    sub-int/2addr p2, p1

    sput p2, Laa;->l:I

    if-gez p2, :cond_1

    sput v4, Laa;->d:I

    sput v4, Laa;->l:I

    :cond_1
    return-void

    :cond_2
    sget-object p1, Laa;->f:[[S

    sget v0, Laa;->h:I

    aget-object p1, p1, v0

    array-length p1, p1

    sget v0, Laa;->i:I

    add-int/lit8 v5, p1, -0x1

    if-le v0, v5, :cond_3

    sput v2, Laa;->d:I

    sput v1, Laa;->i:I

    sget-object p1, Laa;->b:Lab;

    invoke-virtual {p1}, Lab;->G()V

    return-void

    :cond_3
    const/4 v0, 0x0

    :cond_4
    sget v5, Laa;->i:I

    if-ge v5, p1, :cond_f

    invoke-static {}, Laa;->e()I

    move-result v5

    packed-switch v5, :pswitch_data_0

    if-nez p2, :cond_d

    sget-object v6, Laa;->c:Lan;

    invoke-virtual {v6, v5, p0}, Lan;->a(ILaa;)V

    goto/16 :goto_a

    :pswitch_0
    invoke-static {}, Laa;->b()I

    move-result v5

    invoke-static {}, Laa;->d()I

    move-result v6

    sget-object v7, Laa;->k:[I

    aput v6, v7, v5

    goto/16 :goto_a

    :goto_0
    :pswitch_1
    invoke-static {}, Laa;->e()I

    move-result v5

    const/4 v6, 0x5

    if-eq v5, v6, :cond_5

    sget v5, Laa;->i:I

    sub-int/2addr v5, v2

    sput v5, Laa;->i:I

    sget-object v5, Laa;->f:[[S

    sget v6, Laa;->h:I

    aget-object v5, v5, v6

    sget v6, Laa;->i:I

    aget-short v5, v5, v6

    add-int/2addr v5, v2

    sput v5, Laa;->j:I

    goto :goto_0

    :cond_5
    const/4 v5, 0x1

    goto/16 :goto_b

    :pswitch_2
    invoke-static {}, Laa;->b()I

    move-result v5

    sget-object v6, Laa;->k:[I

    aget v5, v6, v5

    if-nez v5, :cond_c

    :goto_1
    invoke-static {}, Laa;->e()I

    move-result v5

    const/4 v6, 0x6

    if-eq v5, v6, :cond_c

    invoke-static {}, Laa;->f()V

    goto :goto_1

    :pswitch_3
    invoke-static {}, Laa;->b()I

    move-result v5

    sget-object v6, Laa;->k:[I

    aget v5, v6, v5

    if-nez v5, :cond_c

    :goto_2
    invoke-static {}, Laa;->e()I

    move-result v5

    const/4 v6, 0x4

    if-eq v5, v6, :cond_c

    invoke-static {}, Laa;->f()V

    goto :goto_2

    :pswitch_4
    invoke-static {}, Laa;->b()I

    move-result v5

    invoke-static {}, Laa;->b()I

    move-result v6

    invoke-static {}, Laa;->b()I

    move-result v7

    invoke-static {}, Laa;->b()I

    move-result v8

    packed-switch v6, :pswitch_data_1

    goto/16 :goto_a

    :pswitch_5
    sget-object v6, Laa;->k:[I

    sget-object v9, Laa;->k:[I

    aget v5, v9, v5

    sget-object v9, Laa;->k:[I

    aget v7, v9, v7

    if-eq v5, v7, :cond_6

    const/4 v5, 0x1

    goto :goto_3

    :cond_6
    const/4 v5, 0x0

    :goto_3
    aput v5, v6, v8

    goto/16 :goto_a

    :pswitch_6
    sget-object v6, Laa;->k:[I

    sget-object v9, Laa;->k:[I

    aget v5, v9, v5

    sget-object v9, Laa;->k:[I

    aget v7, v9, v7

    if-lt v5, v7, :cond_7

    const/4 v5, 0x1

    goto :goto_4

    :cond_7
    const/4 v5, 0x0

    :goto_4
    aput v5, v6, v8

    goto :goto_a

    :pswitch_7
    sget-object v6, Laa;->k:[I

    sget-object v9, Laa;->k:[I

    aget v5, v9, v5

    sget-object v9, Laa;->k:[I

    aget v7, v9, v7

    if-gt v5, v7, :cond_8

    const/4 v5, 0x1

    goto :goto_5

    :cond_8
    const/4 v5, 0x0

    :goto_5
    aput v5, v6, v8

    goto :goto_a

    :pswitch_8
    sget-object v6, Laa;->k:[I

    sget-object v9, Laa;->k:[I

    aget v5, v9, v5

    sget-object v9, Laa;->k:[I

    aget v7, v9, v7

    if-le v5, v7, :cond_9

    const/4 v5, 0x1

    goto :goto_6

    :cond_9
    const/4 v5, 0x0

    :goto_6
    aput v5, v6, v8

    goto :goto_a

    :pswitch_9
    sget-object v6, Laa;->k:[I

    sget-object v9, Laa;->k:[I

    aget v5, v9, v5

    sget-object v9, Laa;->k:[I

    aget v7, v9, v7

    if-ge v5, v7, :cond_a

    const/4 v5, 0x1

    goto :goto_7

    :cond_a
    const/4 v5, 0x0

    :goto_7
    aput v5, v6, v8

    goto :goto_a

    :pswitch_a
    sget-object v6, Laa;->k:[I

    sget-object v9, Laa;->k:[I

    aget v5, v9, v5

    sget-object v9, Laa;->k:[I

    aget v7, v9, v7

    if-ne v5, v7, :cond_b

    const/4 v5, 0x1

    goto :goto_8

    :cond_b
    const/4 v5, 0x0

    :goto_8
    aput v5, v6, v8

    goto :goto_a

    :pswitch_b
    sput v3, Laa;->d:I

    invoke-static {}, Laa;->d()I

    move-result v0

    sput v0, Laa;->l:I

    goto :goto_9

    :pswitch_c
    sput v2, Laa;->d:I

    sput v1, Laa;->i:I

    :goto_9
    :pswitch_d
    const/4 v0, 0x1

    :cond_c
    :goto_a
    :pswitch_e
    const/4 v5, 0x0

    goto :goto_b

    :cond_d
    sget-object v6, Laa;->b:Lab;

    invoke-virtual {v6, v5, p0}, Lab;->a(ILaa;)V

    goto :goto_a

    :goto_b
    if-nez v5, :cond_e

    invoke-static {}, Laa;->f()V

    :cond_e
    if-eqz v0, :cond_4

    :cond_f
    :goto_c
    return-void

    nop

    :pswitch_data_0
    .packed-switch -0x1
        :pswitch_c
        :pswitch_b
        :pswitch_d
        :pswitch_4
        :pswitch_3
        :pswitch_e
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
    .end packed-switch
.end method
