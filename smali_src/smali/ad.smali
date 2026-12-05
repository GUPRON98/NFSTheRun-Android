.class public final Lad;
.super Ljava/lang/Object;


# static fields
.field private static A:Le;

.field private static B:[S

.field public static a:I

.field private static final x:[I

.field private static z:Le;


# instance fields
.field private C:I

.field private b:[I

.field private c:[I

.field private d:[Ljavax/microedition/lcdui/Image;

.field private e:[Lf;

.field private f:I

.field private g:[S

.field private h:[S

.field private i:[S

.field private j:[S

.field private k:[S

.field private l:[S

.field private m:[S

.field private n:[S

.field private o:[S

.field private p:Lm;

.field private q:Lai;

.field private r:I

.field private s:I

.field private t:I

.field private u:I

.field private v:Z

.field private w:Z

.field private y:Z


# direct methods
.method static constructor <clinit>()V
    .locals 4

    const/16 v0, 0xc

    new-array v0, v0, [I

    sput-object v0, Lad;->x:[I

    const/4 v1, 0x2

    const/4 v2, 0x1

    aput v2, v0, v1

    sget-object v0, Lad;->x:[I

    const/16 v3, 0x8

    aput v2, v0, v3

    sget-object v0, Lad;->x:[I

    const/16 v3, 0xa

    aput v2, v0, v3

    sget-object v0, Lad;->x:[I

    const/4 v3, 0x3

    aput v2, v0, v3

    sget-object v0, Lad;->x:[I

    const/4 v3, 0x4

    aput v2, v0, v3

    sget-object v0, Lad;->x:[I

    const/4 v3, 0x5

    aput v2, v0, v3

    sget-object v0, Lad;->x:[I

    aput v1, v0, v2

    sget-object v0, Lad;->x:[I

    const/4 v2, 0x0

    aput v1, v0, v2

    sget-object v0, Lad;->x:[I

    const/4 v2, 0x7

    aput v1, v0, v2

    sget-object v0, Lad;->x:[I

    const/4 v2, 0x6

    aput v1, v0, v2

    sget-object v0, Lad;->x:[I

    const/16 v2, 0x9

    aput v1, v0, v2

    sget-object v0, Lad;->x:[I

    const/16 v2, 0xb

    aput v1, v0, v2

    const/4 v0, -0x1

    sput v0, Lad;->a:I

    new-instance v0, Le;

    const/16 v1, 0x3e8

    invoke-direct {v0, v1}, Le;-><init>(I)V

    sput-object v0, Lad;->z:Le;

    new-instance v0, Le;

    invoke-direct {v0, v1}, Le;-><init>(I)V

    sput-object v0, Lad;->A:Le;

    const/4 v0, 0x0

    sput-object v0, Lad;->B:[S

    return-void
.end method

.method public constructor <init>(Ljava/io/DataInputStream;Lm;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lad;->v:Z

    iput-boolean v0, p0, Lad;->w:Z

    const/4 v1, 0x1

    iput-boolean v1, p0, Lad;->y:Z

    iput v0, p0, Lad;->C:I

    iput-object p2, p0, Lad;->p:Lm;

    const/16 p2, 0xff

    new-array p2, p2, [S

    sput-object p2, Lad;->B:[S

    aput-short v0, p2, v0

    :try_start_0
    invoke-direct {p0, p1}, Lad;->a(Ljava/io/DataInputStream;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    return-void
.end method

.method private static a(III)I
    .locals 0

    mul-int p2, p2, p1

    div-int/lit16 p2, p2, 0xff

    add-int/2addr p0, p2

    return p0
.end method

.method private a(Le;[SIIIIII)V
    .locals 3

    invoke-virtual {p1}, Le;->b()I

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    move v0, p3

    move-object p3, p2

    move-object p2, p1

    iget-object p1, p0, Lad;->p:Lm;

    const/4 v1, 0x0

    aget-short v1, p3, v1

    and-int/lit8 v2, v0, 0x1

    if-eqz v2, :cond_1

    sub-int/2addr p7, p5

    shr-int/lit8 p7, p7, 0x1

    add-int/2addr p5, p7

    goto :goto_0

    :cond_1
    and-int/lit8 v2, v0, 0x8

    if-eqz v2, :cond_2

    move p5, p7

    :cond_2
    :goto_0
    and-int/lit8 p7, v0, 0x2

    if-eqz p7, :cond_3

    invoke-interface {p1, p4}, Lm;->a(I)I

    move-result p7

    mul-int v1, v1, p7

    sub-int/2addr p8, p6

    sub-int/2addr p8, v1

    shr-int/lit8 p7, p8, 0x1

    add-int/2addr p6, p7

    goto :goto_1

    :cond_3
    and-int/lit8 p7, v0, 0x20

    if-eqz p7, :cond_4

    invoke-interface {p1, p4}, Lm;->a(I)I

    move-result p6

    mul-int v1, v1, p6

    sub-int p6, p8, v1

    :cond_4
    :goto_1
    and-int/lit8 p7, v0, -0x33

    invoke-interface/range {p1 .. p7}, Lm;->a(Le;[SIIII)V

    return-void
.end method

.method private final a(Ljava/io/DataInputStream;)V
    .locals 14

    invoke-virtual {p1}, Ljava/io/DataInputStream;->readByte()B

    move-result v0

    invoke-virtual {p1}, Ljava/io/DataInputStream;->readByte()B

    move-result v1

    mul-int/lit8 v1, v1, 0x3

    new-array v2, v1, [I

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v1, :cond_0

    invoke-virtual {p1}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v5

    aput v5, v2, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    iput-object v2, p0, Lad;->b:[I

    invoke-virtual {p1}, Ljava/io/DataInputStream;->readByte()B

    move-result v1

    new-array v2, v1, [I

    iput-object v2, p0, Lad;->c:[I

    new-array v2, v1, [Ljavax/microedition/lcdui/Image;

    iput-object v2, p0, Lad;->d:[Ljavax/microedition/lcdui/Image;

    const/4 v2, 0x0

    :goto_1
    if-ge v2, v1, :cond_1

    iget-object v4, p0, Lad;->c:[I

    invoke-static {p1}, Lad;->b(Ljava/io/DataInputStream;)S

    move-result v5

    aput v5, v4, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_1
    invoke-virtual {p1}, Ljava/io/DataInputStream;->readShort()S

    move-result v1

    invoke-virtual {p1}, Ljava/io/DataInputStream;->readShort()S

    move-result v2

    invoke-virtual {p1}, Ljava/io/DataInputStream;->readShort()S

    move-result v4

    invoke-virtual {p1}, Ljava/io/DataInputStream;->readShort()S

    move-result v5

    add-int/lit8 v6, v0, 0x1

    new-array v7, v6, [S

    iput-object v7, p0, Lad;->l:[S

    new-array v7, v6, [S

    iput-object v7, p0, Lad;->m:[S

    new-array v7, v6, [S

    iput-object v7, p0, Lad;->n:[S

    new-array v6, v6, [S

    iput-object v6, p0, Lad;->o:[S

    new-array v5, v5, [S

    iput-object v5, p0, Lad;->g:[S

    new-array v1, v1, [S

    iput-object v1, p0, Lad;->k:[S

    new-array v1, v2, [S

    iput-object v1, p0, Lad;->h:[S

    new-array v1, v2, [S

    iput-object v1, p0, Lad;->i:[S

    new-array v1, v4, [S

    iput-object v1, p0, Lad;->j:[S

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_2
    iget-object v7, p0, Lad;->l:[S

    if-ge v1, v0, :cond_6

    aput-short v2, v7, v1

    iget-object v7, p0, Lad;->m:[S

    aput-short v4, v7, v1

    iget-object v7, p0, Lad;->n:[S

    aput-short v5, v7, v1

    iget-object v7, p0, Lad;->o:[S

    aput-short v6, v7, v1

    invoke-virtual {p1}, Ljava/io/DataInputStream;->readByte()B

    move-result v7

    invoke-virtual {p1}, Ljava/io/DataInputStream;->readByte()B

    move-result v8

    const/4 v9, 0x0

    :goto_3
    if-ge v9, v8, :cond_2

    iget-object v10, p0, Lad;->g:[S

    add-int/lit8 v11, v2, 0x1

    int-to-short v11, v11

    invoke-virtual {p1}, Ljava/io/DataInputStream;->readShort()S

    move-result v12

    aput-short v12, v10, v2

    iget-object v2, p0, Lad;->g:[S

    add-int/lit8 v10, v11, 0x1

    int-to-short v10, v10

    invoke-virtual {p1}, Ljava/io/DataInputStream;->readByte()B

    move-result v12

    int-to-short v12, v12

    aput-short v12, v2, v11

    iget-object v2, p0, Lad;->g:[S

    add-int/lit8 v11, v10, 0x1

    int-to-short v11, v11

    invoke-virtual {p1}, Ljava/io/DataInputStream;->readByte()B

    move-result v12

    int-to-short v12, v12

    aput-short v12, v2, v10

    add-int/lit8 v9, v9, 0x1

    move v2, v11

    goto :goto_3

    :cond_2
    invoke-virtual {p1}, Ljava/io/DataInputStream;->readByte()B

    move-result v8

    const/4 v9, 0x0

    :goto_4
    if-ge v9, v8, :cond_3

    iget-object v10, p0, Lad;->h:[S

    add-int/lit8 v11, v4, 0x1

    int-to-short v11, v11

    invoke-virtual {p1}, Ljava/io/DataInputStream;->readShort()S

    move-result v12

    aput-short v12, v10, v4

    iget-object v4, p0, Lad;->h:[S

    add-int/lit8 v10, v11, 0x1

    int-to-short v10, v10

    invoke-virtual {p1}, Ljava/io/DataInputStream;->readShort()S

    move-result v12

    aput-short v12, v4, v11

    iget-object v4, p0, Lad;->h:[S

    add-int/lit8 v11, v10, 0x1

    int-to-short v11, v11

    invoke-virtual {p1}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v12

    int-to-short v12, v12

    aput-short v12, v4, v10

    iget-object v4, p0, Lad;->h:[S

    add-int/lit8 v10, v11, 0x1

    int-to-short v10, v10

    invoke-virtual {p1}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v12

    int-to-short v12, v12

    aput-short v12, v4, v11

    add-int/lit8 v9, v9, 0x1

    move v4, v10

    goto :goto_4

    :cond_3
    invoke-virtual {p1}, Ljava/io/DataInputStream;->readShort()S

    move-result v8

    const/4 v9, 0x0

    :goto_5
    if-ge v9, v8, :cond_4

    iget-object v10, p0, Lad;->j:[S

    invoke-virtual {p1}, Ljava/io/DataInputStream;->readShort()S

    move-result v11

    aput-short v11, v10, v5

    iget-object v10, p0, Lad;->j:[S

    add-int/lit8 v11, v5, 0x1

    int-to-short v11, v11

    aget-short v12, v10, v5

    invoke-virtual {p1}, Ljava/io/DataInputStream;->readByte()B

    move-result v13

    shl-int/lit8 v13, v13, 0xe

    or-int/2addr v12, v13

    int-to-short v12, v12

    aput-short v12, v10, v5

    iget-object v5, p0, Lad;->j:[S

    add-int/lit8 v10, v11, 0x1

    int-to-short v10, v10

    invoke-virtual {p1}, Ljava/io/DataInputStream;->readShort()S

    move-result v12

    aput-short v12, v5, v11

    iget-object v5, p0, Lad;->j:[S

    add-int/lit8 v11, v10, 0x1

    int-to-short v11, v11

    invoke-virtual {p1}, Ljava/io/DataInputStream;->readShort()S

    move-result v12

    aput-short v12, v5, v10

    add-int/lit8 v9, v9, 0x1

    move v5, v11

    goto :goto_5

    :cond_4
    const/4 v8, 0x0

    :goto_6
    if-ge v8, v7, :cond_5

    iget-object v9, p0, Lad;->k:[S

    add-int/lit8 v10, v6, 0x1

    int-to-short v10, v10

    invoke-virtual {p1}, Ljava/io/DataInputStream;->readByte()B

    move-result v11

    int-to-short v11, v11

    aput-short v11, v9, v6

    packed-switch v11, :pswitch_data_0

    :goto_7
    move v6, v10

    goto/16 :goto_9

    :pswitch_0
    iget-object v6, p0, Lad;->k:[S

    add-int/lit8 v9, v10, 0x1

    int-to-short v9, v9

    invoke-static {p1}, Lad;->b(Ljava/io/DataInputStream;)S

    move-result v11

    aput-short v11, v6, v10

    iget-object v6, p0, Lad;->k:[S

    add-int/lit8 v10, v9, 0x1

    int-to-short v10, v10

    invoke-virtual {p1}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v11

    int-to-short v11, v11

    aput-short v11, v6, v9

    goto :goto_7

    :pswitch_1
    iget-object v6, p0, Lad;->k:[S

    add-int/lit8 v9, v10, 0x1

    int-to-short v9, v9

    invoke-virtual {p1}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v11

    int-to-short v11, v11

    aput-short v11, v6, v10

    iget-object v6, p0, Lad;->k:[S

    add-int/lit8 v10, v9, 0x1

    int-to-short v10, v10

    invoke-virtual {p1}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v11

    int-to-short v11, v11

    aput-short v11, v6, v9

    iget-object v6, p0, Lad;->k:[S

    add-int/lit8 v9, v10, 0x1

    int-to-short v9, v9

    invoke-virtual {p1}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v11

    int-to-short v11, v11

    aput-short v11, v6, v10

    iget-object v6, p0, Lad;->k:[S

    add-int/lit8 v10, v9, 0x1

    int-to-short v10, v10

    invoke-virtual {p1}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v11

    int-to-short v11, v11

    aput-short v11, v6, v9

    iget-object v6, p0, Lad;->k:[S

    add-int/lit8 v9, v10, 0x1

    int-to-short v9, v9

    invoke-virtual {p1}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v11

    int-to-short v11, v11

    aput-short v11, v6, v10

    goto/16 :goto_8

    :pswitch_2
    iget-object v6, p0, Lad;->k:[S

    add-int/lit8 v9, v10, 0x1

    int-to-short v9, v9

    invoke-virtual {p1}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v11

    int-to-short v11, v11

    aput-short v11, v6, v10

    iget-object v6, p0, Lad;->k:[S

    add-int/lit8 v10, v9, 0x1

    int-to-short v10, v10

    invoke-virtual {p1}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v11

    int-to-short v11, v11

    aput-short v11, v6, v9

    iget-object v6, p0, Lad;->k:[S

    add-int/lit8 v9, v10, 0x1

    int-to-short v9, v9

    invoke-virtual {p1}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v11

    int-to-short v11, v11

    aput-short v11, v6, v10

    iget-object v6, p0, Lad;->k:[S

    add-int/lit8 v10, v9, 0x1

    int-to-short v10, v10

    invoke-virtual {p1}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v11

    int-to-short v11, v11

    aput-short v11, v6, v9

    iget-object v6, p0, Lad;->k:[S

    add-int/lit8 v9, v10, 0x1

    int-to-short v9, v9

    invoke-virtual {p1}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v11

    int-to-short v11, v11

    aput-short v11, v6, v10

    goto/16 :goto_8

    :pswitch_3
    iget-object v6, p0, Lad;->k:[S

    add-int/lit8 v9, v10, 0x1

    int-to-short v9, v9

    invoke-virtual {p1}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v11

    int-to-short v11, v11

    aput-short v11, v6, v10

    goto/16 :goto_8

    :pswitch_4
    iget-object v6, p0, Lad;->k:[S

    add-int/lit8 v9, v10, 0x1

    int-to-short v9, v9

    invoke-static {p1}, Lad;->b(Ljava/io/DataInputStream;)S

    move-result v11

    aput-short v11, v6, v10

    iget-object v6, p0, Lad;->k:[S

    add-int/lit8 v10, v9, 0x1

    int-to-short v10, v10

    invoke-virtual {p1}, Ljava/io/DataInputStream;->readShort()S

    move-result v11

    aput-short v11, v6, v9

    iget-object v6, p0, Lad;->k:[S

    add-int/lit8 v9, v10, 0x1

    int-to-short v9, v9

    invoke-static {p1}, Lad;->b(Ljava/io/DataInputStream;)S

    move-result v11

    aput-short v11, v6, v10

    iget-object v6, p0, Lad;->k:[S

    add-int/lit8 v10, v9, 0x1

    int-to-short v10, v10

    invoke-virtual {p1}, Ljava/io/DataInputStream;->readByte()B

    move-result v11

    int-to-short v11, v11

    aput-short v11, v6, v9

    iget-object v6, p0, Lad;->k:[S

    add-int/lit8 v9, v10, 0x1

    int-to-short v9, v9

    invoke-virtual {p1}, Ljava/io/DataInputStream;->readByte()B

    move-result v11

    int-to-short v11, v11

    aput-short v11, v6, v10

    goto/16 :goto_8

    :pswitch_5
    iget-object v6, p0, Lad;->k:[S

    add-int/lit8 v9, v10, 0x1

    int-to-short v9, v9

    invoke-virtual {p1}, Ljava/io/DataInputStream;->readShort()S

    move-result v11

    aput-short v11, v6, v10

    iget-object v6, p0, Lad;->k:[S

    add-int/lit8 v10, v9, 0x1

    int-to-short v10, v10

    invoke-virtual {p1}, Ljava/io/DataInputStream;->readShort()S

    move-result v11

    aput-short v11, v6, v9

    iget-object v6, p0, Lad;->k:[S

    add-int/lit8 v9, v10, 0x1

    int-to-short v9, v9

    invoke-static {p1}, Lad;->b(Ljava/io/DataInputStream;)S

    move-result v11

    aput-short v11, v6, v10

    iget-object v6, p0, Lad;->k:[S

    add-int/lit8 v10, v9, 0x1

    int-to-short v10, v10

    invoke-virtual {p1}, Ljava/io/DataInputStream;->readByte()B

    move-result v11

    int-to-short v11, v11

    aput-short v11, v6, v9

    iget-object v6, p0, Lad;->k:[S

    add-int/lit8 v9, v10, 0x1

    int-to-short v9, v9

    invoke-virtual {p1}, Ljava/io/DataInputStream;->readByte()B

    move-result v11

    int-to-short v11, v11

    aput-short v11, v6, v10

    goto/16 :goto_8

    :pswitch_6
    iget-object v6, p0, Lad;->k:[S

    add-int/lit8 v9, v10, 0x1

    int-to-short v9, v9

    invoke-virtual {p1}, Ljava/io/DataInputStream;->readShort()S

    move-result v11

    aput-short v11, v6, v10

    iget-object v6, p0, Lad;->k:[S

    add-int/lit8 v10, v9, 0x1

    int-to-short v10, v10

    invoke-virtual {p1}, Ljava/io/DataInputStream;->readShort()S

    move-result v11

    aput-short v11, v6, v9

    iget-object v6, p0, Lad;->k:[S

    add-int/lit8 v9, v10, 0x1

    int-to-short v9, v9

    invoke-static {p1}, Lad;->b(Ljava/io/DataInputStream;)S

    move-result v11

    aput-short v11, v6, v10

    goto :goto_8

    :pswitch_7
    iget-object v6, p0, Lad;->k:[S

    add-int/lit8 v9, v10, 0x1

    int-to-short v9, v9

    invoke-static {p1}, Lad;->b(Ljava/io/DataInputStream;)S

    move-result v11

    aput-short v11, v6, v10

    iget-object v6, p0, Lad;->k:[S

    add-int/lit8 v10, v9, 0x1

    int-to-short v10, v10

    invoke-virtual {p1}, Ljava/io/DataInputStream;->readShort()S

    move-result v11

    aput-short v11, v6, v9

    iget-object v6, p0, Lad;->k:[S

    add-int/lit8 v9, v10, 0x1

    int-to-short v9, v9

    invoke-virtual {p1}, Ljava/io/DataInputStream;->readShort()S

    move-result v11

    aput-short v11, v6, v10

    goto :goto_8

    :pswitch_8
    iget-object v6, p0, Lad;->k:[S

    add-int/lit8 v9, v10, 0x1

    int-to-short v9, v9

    invoke-static {p1}, Lad;->b(Ljava/io/DataInputStream;)S

    move-result v11

    aput-short v11, v6, v10

    goto :goto_8

    :pswitch_9
    iget-object v6, p0, Lad;->k:[S

    add-int/lit8 v9, v10, 0x1

    int-to-short v9, v9

    invoke-virtual {p1}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v11

    int-to-short v11, v11

    aput-short v11, v6, v10

    goto :goto_8

    :pswitch_a
    iget-object v6, p0, Lad;->k:[S

    add-int/lit8 v9, v10, 0x1

    int-to-short v9, v9

    invoke-virtual {p1}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v11

    int-to-short v11, v11

    aput-short v11, v6, v10

    goto :goto_8

    :pswitch_b
    iget-object v6, p0, Lad;->k:[S

    add-int/lit8 v9, v10, 0x1

    int-to-short v9, v9

    invoke-virtual {p1}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v11

    int-to-short v11, v11

    aput-short v11, v6, v10

    :goto_8
    move v6, v9

    :goto_9
    add-int/lit8 v8, v8, 0x1

    goto/16 :goto_6

    :cond_5
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_2

    :cond_6
    aput-short v2, v7, v1

    iget-object p1, p0, Lad;->m:[S

    aput-short v4, p1, v1

    iget-object p1, p0, Lad;->n:[S

    aput-short v5, p1, v1

    iget-object p1, p0, Lad;->o:[S

    aput-short v6, p1, v1

    const/16 p1, 0x8

    new-array p1, p1, [Lf;

    iput-object p1, p0, Lad;->e:[Lf;

    :goto_a
    iget-object p1, p0, Lad;->e:[Lf;

    array-length p1, p1

    if-ge v3, p1, :cond_7

    iget-object p1, p0, Lad;->e:[Lf;

    new-instance v0, Lf;

    invoke-direct {v0}, Lf;-><init>()V

    aput-object v0, p1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_a

    :cond_7
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static b(III)I
    .locals 0

    mul-int p2, p2, p1

    div-int/lit16 p2, p2, 0xff

    add-int/2addr p0, p2

    return p0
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


# virtual methods
.method public final a(II)I
    .locals 6

    iget-object v0, p0, Lad;->l:[S

    aget-short v0, v0, p1

    iget-object v1, p0, Lad;->l:[S

    add-int/lit8 p1, p1, 0x1

    aget-short p1, v1, p1

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v0, p1, :cond_2

    iget-object v3, p0, Lad;->g:[S

    add-int/lit8 v4, v0, 0x1

    aget-short v0, v3, v0

    iget-object v3, p0, Lad;->g:[S

    add-int/lit8 v5, v4, 0x1

    aget-short v3, v3, v4

    add-int/lit8 v4, v5, 0x1

    if-nez v3, :cond_1

    if-ne v2, p2, :cond_0

    return v0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    :cond_1
    move v0, v4

    goto :goto_0

    :cond_2
    return v1
.end method

.method public final a()V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lad;->r:I

    iput v0, p0, Lad;->s:I

    return-void
.end method

.method public final a(I)V
    .locals 3

    iget v0, p0, Lad;->u:I

    if-lez v0, :cond_0

    iget v0, p0, Lad;->u:I

    sub-int/2addr v0, p1

    iput v0, p0, Lad;->u:I

    goto :goto_0

    :cond_0
    iget v0, p0, Lad;->t:I

    shl-int/lit8 v1, p1, 0x10

    const/16 v2, 0x444

    invoke-static {v1, v2}, Lam;->a(II)I

    move-result v1

    add-int/2addr v0, v1

    iput v0, p0, Lad;->t:I

    :goto_0
    iget v0, p0, Lad;->r:I

    shl-int/lit8 p1, p1, 0x10

    const/16 v1, 0x222

    invoke-static {p1, v1}, Lam;->a(II)I

    move-result v1

    add-int/2addr v0, v1

    iput v0, p0, Lad;->r:I

    iget-boolean v0, p0, Lad;->w:Z

    const/16 v1, 0x1110

    if-eqz v0, :cond_1

    iget v0, p0, Lad;->s:I

    invoke-static {p1, v1}, Lam;->a(II)I

    move-result v2

    add-int/2addr v0, v2

    iput v0, p0, Lad;->s:I

    :cond_1
    iget-boolean v0, p0, Lad;->v:Z

    if-eqz v0, :cond_2

    iget v0, p0, Lad;->s:I

    invoke-static {p1, v1}, Lam;->a(II)I

    move-result p1

    sub-int/2addr v0, p1

    iput v0, p0, Lad;->s:I

    :cond_2
    return-void
.end method

.method public final a(I[I)V
    .locals 2

    packed-switch p1, :pswitch_data_0

    goto :goto_2

    :pswitch_0
    const/4 p1, 0x1

    aget p2, p2, p1

    and-int/lit16 v0, p2, 0x2004

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput-boolean v0, p0, Lad;->v:Z

    and-int/lit16 p2, p2, 0x4100

    if-eqz p2, :cond_1

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    :goto_1
    iput-boolean p1, p0, Lad;->w:Z

    :goto_2
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final a(Lai;)V
    .locals 0

    iput-object p1, p0, Lad;->q:Lai;

    return-void
.end method

.method public final a(Le;IIII)V
    .locals 1

    invoke-virtual {p1}, Le;->b()I

    move-result p2

    if-nez p2, :cond_0

    return-void

    :cond_0
    iget-object p2, p0, Lad;->p:Lm;

    const/4 v0, 0x2

    sub-int/2addr p5, p3

    invoke-interface {p2, p1, v0, p5}, Lm;->a(Le;II)I

    invoke-interface {p2, p3, p4}, Lm;->a(II)V

    return-void
.end method

.method public final a(Ljavax/microedition/lcdui/Graphics;IIIIIIZ)V
    .locals 37

    move-object/from16 v0, p0

    move/from16 v10, p2

    move/from16 v11, p5

    move/from16 v12, p6

    move/from16 v1, p7

    iget-object v2, v0, Lad;->m:[S

    aget-short v2, v2, v10

    iget-object v3, v0, Lad;->m:[S

    add-int/lit8 v4, v10, 0x1

    aget-short v3, v3, v4

    sub-int/2addr v3, v2

    iget-object v5, v0, Lad;->h:[S

    iget-object v6, v0, Lad;->i:[S

    invoke-static {v5, v2, v6, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v3, v0, Lad;->i:[S

    iget-object v5, v0, Lad;->j:[S

    iget-object v6, v0, Lad;->n:[S

    aget-short v6, v6, v10

    iget-object v7, v0, Lad;->n:[S

    aget-short v7, v7, v4

    const/4 v13, -0x1

    const/4 v8, 0x0

    const/4 v9, -0x1

    const/4 v15, -0x1

    :goto_0
    if-ge v6, v7, :cond_4

    add-int/lit8 v16, v6, 0x1

    aget-short v6, v5, v6

    shr-int/lit8 v17, v6, 0xe

    and-int/lit8 v17, v17, 0x3

    and-int/lit16 v6, v6, 0x3fff

    add-int/lit8 v18, v16, 0x1

    aget-short v14, v5, v16

    add-int/lit8 v16, v18, 0x1

    aget-short v18, v5, v18

    if-eq v6, v9, :cond_0

    if-ge v8, v1, :cond_0

    if-eq v9, v13, :cond_0

    add-int v20, v2, v9

    aput-short v15, v3, v20

    :cond_0
    if-eq v6, v9, :cond_1

    add-int v8, v2, v6

    aget-short v15, v3, v8

    const/4 v8, 0x0

    :cond_1
    if-ne v14, v1, :cond_2

    add-int v8, v2, v6

    aput-short v18, v3, v8

    goto :goto_1

    :cond_2
    if-ge v8, v1, :cond_3

    if-le v14, v1, :cond_3

    packed-switch v17, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    add-int v9, v2, v6

    shl-int/lit8 v8, v8, 0x10

    shl-int/lit8 v13, v14, 0x10

    move/from16 v20, v2

    shl-int/lit8 v2, v1, 0x10

    invoke-static {v8, v13, v2}, Lam;->a(III)I

    move-result v2

    const/high16 v8, 0x10000

    sub-int/2addr v8, v2

    mul-int v8, v8, v15

    mul-int v2, v2, v18

    add-int/2addr v8, v2

    shr-int/lit8 v2, v8, 0x10

    aput-short v2, v3, v9

    goto :goto_2

    :pswitch_1
    move/from16 v20, v2

    add-int v2, v20, v6

    sub-int v9, v14, v8

    sub-int v8, v1, v8

    sub-int v13, v9, v8

    mul-int v13, v13, v15

    mul-int v8, v8, v18

    add-int/2addr v13, v8

    div-int/2addr v13, v9

    int-to-short v8, v13

    aput-short v8, v3, v2

    goto :goto_2

    :pswitch_2
    move/from16 v20, v2

    add-int v2, v20, v6

    aput-short v15, v3, v2

    goto :goto_2

    :cond_3
    :goto_1
    move/from16 v20, v2

    :goto_2
    move v9, v6

    move v8, v14

    move/from16 v6, v16

    move/from16 v15, v18

    move/from16 v2, v20

    const/4 v13, -0x1

    goto :goto_0

    :cond_4
    move/from16 v20, v2

    if-ge v8, v1, :cond_5

    const/4 v1, -0x1

    if-eq v9, v1, :cond_5

    add-int v2, v20, v9

    aput-short v15, v3, v2

    :cond_5
    iget-object v13, v0, Lad;->q:Lai;

    iget-object v14, v0, Lad;->k:[S

    iget-object v15, v0, Lad;->i:[S

    iget-object v1, v0, Lad;->m:[S

    aget-short v1, v1, v10

    iget-object v2, v0, Lad;->o:[S

    aget-short v2, v2, v10

    iget-object v3, v0, Lad;->o:[S

    aget-short v9, v3, v4

    iget-object v3, v0, Lad;->e:[Lf;

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_3
    if-ge v2, v9, :cond_22

    add-int/lit8 v16, v2, 0x1

    aget-short v2, v14, v2

    sget-object v6, Lad;->x:[I

    aget v6, v6, v2

    const/4 v7, 0x1

    if-ne v6, v7, :cond_6

    add-int/lit8 v6, v1, 0x1

    aget-short v1, v15, v1

    add-int/lit8 v8, v6, 0x1

    aget-short v6, v15, v6

    add-int/lit8 v18, v8, 0x1

    aget-short v8, v15, v8

    invoke-static {v1, v8, v11}, Lad;->a(III)I

    move-result v1

    add-int v1, v1, p3

    add-int/lit8 v8, v18, 0x1

    aget-short v7, v15, v18

    invoke-static {v6, v7, v12}, Lad;->b(III)I

    move-result v6

    add-int v6, v6, p4

    move v7, v4

    move/from16 v18, v8

    move v8, v5

    goto :goto_4

    :cond_6
    add-int/lit8 v4, v1, 0x1

    aget-short v1, v15, v1

    add-int/lit8 v5, v4, 0x1

    aget-short v4, v15, v4

    add-int/lit8 v6, v5, 0x1

    aget-short v5, v15, v5

    invoke-static {v1, v5, v11}, Lad;->a(III)I

    move-result v1

    add-int v1, v1, p3

    add-int/lit8 v5, v6, 0x1

    aget-short v6, v15, v6

    invoke-static {v4, v6, v12}, Lad;->b(III)I

    move-result v4

    add-int v6, v4, p4

    add-int/lit8 v4, v5, 0x1

    aget-short v5, v15, v5

    add-int/lit8 v7, v4, 0x1

    aget-short v4, v15, v4

    add-int/lit8 v8, v7, 0x1

    aget-short v7, v15, v7

    invoke-static {v5, v7, v11}, Lad;->a(III)I

    move-result v5

    add-int v5, v5, p3

    add-int/lit8 v7, v8, 0x1

    aget-short v8, v15, v8

    invoke-static {v4, v8, v12}, Lad;->b(III)I

    move-result v4

    add-int v4, v4, p4

    move v8, v4

    move/from16 v18, v7

    move v7, v5

    :goto_4
    move/from16 v23, v1

    move/from16 v24, v6

    const/4 v1, 0x4

    const/4 v4, 0x2

    packed-switch v2, :pswitch_data_1

    move-object/from16 v17, v3

    move/from16 v30, v7

    move/from16 v31, v8

    const/16 v32, -0x1

    move-object v11, v0

    move/from16 v33, v9

    move v8, v10

    move-object/from16 v36, v13

    move-object/from16 v34, v14

    move-object/from16 v35, v15

    const/16 v19, 0x0

    move-object/from16 v0, p1

    move/from16 v2, v16

    goto/16 :goto_1c

    :pswitch_3
    add-int/lit8 v2, v16, 0x1

    aget-short v2, v14, v2

    invoke-virtual {v13, v2}, Lai;->n(I)I

    move-result v2

    const/4 v4, -0x1

    if-eq v2, v4, :cond_a

    move v5, v7

    move v7, v2

    aget-short v2, v14, v16

    const/4 v6, 0x1

    if-eq v2, v6, :cond_8

    if-eq v2, v1, :cond_8

    const/16 v1, 0x9

    if-eq v2, v1, :cond_8

    const/16 v1, 0xa

    if-eq v2, v1, :cond_8

    const/16 v1, 0xb

    if-eq v2, v1, :cond_8

    const/16 v1, 0x27

    if-eq v2, v1, :cond_8

    const/16 v1, 0x33

    if-ne v2, v1, :cond_7

    goto :goto_6

    :cond_7
    :goto_5
    move v1, v5

    goto :goto_7

    :cond_8
    :goto_6
    if-nez p8, :cond_9

    invoke-static {}, Laf;->s()Z

    move-result v1

    if-nez v1, :cond_9

    goto :goto_5

    :goto_7
    sub-int v5, v1, v23

    sub-int v6, v8, v24

    move/from16 v17, v8

    const/4 v8, 0x0

    move/from16 v30, v1

    move/from16 v31, v17

    move/from16 v4, v24

    const/16 v32, -0x1

    move-object/from16 v1, p1

    move-object/from16 v17, v3

    move/from16 v3, v23

    invoke-virtual/range {v0 .. v8}, Lad;->a(Ljavax/microedition/lcdui/Graphics;IIIIIIZ)V

    goto :goto_9

    :cond_9
    move-object/from16 v17, v3

    move/from16 v30, v5

    goto :goto_8

    :cond_a
    move-object/from16 v17, v3

    move/from16 v30, v7

    :goto_8
    move/from16 v31, v8

    const/16 v32, -0x1

    :goto_9
    add-int/lit8 v16, v16, 0x2

    move-object v11, v0

    move/from16 v33, v9

    move v8, v10

    move-object/from16 v36, v13

    move-object/from16 v34, v14

    move-object/from16 v35, v15

    move/from16 v2, v16

    const/16 v19, 0x0

    move-object/from16 v0, p1

    goto/16 :goto_1c

    :pswitch_4
    move-object/from16 v17, v3

    move/from16 v30, v7

    move/from16 v31, v8

    move/from16 v3, v23

    const/4 v6, 0x1

    const/16 v32, -0x1

    if-ne v10, v6, :cond_b

    iget-boolean v1, v0, Lad;->y:Z

    if-nez v1, :cond_b

    shr-int/lit8 v1, v11, 0x2

    if-ge v3, v1, :cond_b

    add-int/lit8 v2, v16, 0x5

    move-object/from16 v3, v17

    move/from16 v1, v18

    move/from16 v4, v30

    move/from16 v5, v31

    goto/16 :goto_3

    :cond_b
    aget-short v1, v14, v16

    add-int/lit8 v2, v16, 0x1

    aget-short v2, v14, v2

    add-int/lit8 v4, v16, 0x2

    aget-short v4, v14, v4

    add-int/lit8 v5, v16, 0x3

    aget-short v5, v14, v5

    add-int/lit8 v6, v16, 0x4

    aget-short v6, v14, v6

    iget-object v7, v0, Lad;->d:[Ljavax/microedition/lcdui/Image;

    aget-object v1, v7, v1

    if-eqz v1, :cond_d

    if-ltz v2, :cond_c

    invoke-virtual {v1}, Ljavax/microedition/lcdui/Image;->getWidth()I

    move-result v7

    if-gt v5, v7, :cond_c

    if-ltz v4, :cond_c

    invoke-virtual {v1}, Ljavax/microedition/lcdui/Image;->getHeight()I

    :cond_c
    sub-int/2addr v5, v2

    sub-int/2addr v6, v4

    move/from16 v23, v3

    move v3, v4

    move v4, v5

    move v5, v6

    const/4 v6, 0x0

    move v7, v9

    const/16 v9, 0x14

    move-object v11, v0

    move/from16 v33, v7

    move/from16 v7, v23

    move/from16 v8, v24

    move-object/from16 v0, p1

    invoke-virtual/range {v0 .. v9}, Ljavax/microedition/lcdui/Graphics;->drawRegion(Ljavax/microedition/lcdui/Image;IIIIIIII)V

    goto :goto_a

    :cond_d
    move-object v11, v0

    move/from16 v33, v9

    move-object/from16 v0, p1

    :goto_a
    add-int/lit8 v2, v16, 0x5

    goto/16 :goto_1b

    :pswitch_5
    move-object v11, v0

    move-object/from16 v17, v3

    move/from16 v30, v7

    move/from16 v31, v8

    move/from16 v33, v9

    move/from16 v1, v23

    move/from16 v4, v24

    const/16 v32, -0x1

    move-object/from16 v0, p1

    aget-short v2, v14, v16

    add-int/lit8 v3, v16, 0x1

    aget-short v3, v14, v3

    add-int/lit8 v5, v16, 0x2

    aget-short v5, v14, v5

    add-int/lit8 v6, v16, 0x3

    aget-short v6, v14, v6

    add-int/lit8 v7, v16, 0x4

    aget-short v7, v14, v7

    iget-object v8, v11, Lad;->d:[Ljavax/microedition/lcdui/Image;

    aget-object v2, v8, v2

    if-eqz v2, :cond_10

    invoke-virtual {v0}, Ljavax/microedition/lcdui/Graphics;->getClipX()I

    move-result v8

    invoke-virtual {v0}, Ljavax/microedition/lcdui/Graphics;->getClipY()I

    move-result v9

    move/from16 p7, v6

    invoke-virtual {v0}, Ljavax/microedition/lcdui/Graphics;->getClipWidth()I

    move-result v6

    move/from16 v20, v6

    invoke-virtual {v0}, Ljavax/microedition/lcdui/Graphics;->getClipHeight()I

    move-result v6

    sub-int v21, p7, v3

    sub-int/2addr v7, v5

    move-object/from16 v22, v2

    move/from16 p7, v6

    move/from16 v6, v30

    sub-int v2, v6, v1

    move/from16 v24, v3

    move/from16 v23, v9

    move/from16 v9, v31

    sub-int v3, v9, v4

    invoke-virtual {v0, v1, v4, v2, v3}, Ljavax/microedition/lcdui/Graphics;->setClip(IIII)V

    move v2, v8

    move v8, v4

    :goto_b
    if-ge v8, v9, :cond_f

    move v3, v5

    move v5, v7

    move v7, v1

    :goto_c
    if-ge v7, v6, :cond_e

    move/from16 v30, v6

    const/4 v6, 0x0

    move/from16 v31, v9

    const/16 v9, 0x14

    move v12, v1

    move-object/from16 v36, v13

    move-object/from16 v34, v14

    move-object/from16 v35, v15

    move/from16 v10, v20

    move/from16 v4, v21

    move-object/from16 v1, v22

    move/from16 v15, v23

    move/from16 v13, p7

    move v14, v2

    move/from16 v2, v24

    invoke-virtual/range {v0 .. v9}, Ljavax/microedition/lcdui/Graphics;->drawRegion(Ljavax/microedition/lcdui/Image;IIIIIIII)V

    move-object v9, v0

    add-int/2addr v7, v4

    move v1, v12

    move v2, v14

    move/from16 v6, v30

    move/from16 v9, v31

    move-object/from16 v14, v34

    move-object/from16 v15, v35

    move-object/from16 v13, v36

    move/from16 v10, p2

    move/from16 v12, p6

    goto :goto_c

    :cond_e
    move v12, v1

    move/from16 v30, v6

    move/from16 v31, v9

    move-object/from16 v36, v13

    move-object/from16 v34, v14

    move-object/from16 v35, v15

    move/from16 v10, v20

    move/from16 v4, v21

    move-object/from16 v1, v22

    move/from16 v15, v23

    move/from16 v13, p7

    move-object v9, v0

    move v14, v2

    add-int/2addr v8, v5

    move v7, v5

    move v1, v12

    move/from16 v9, v31

    move-object/from16 v14, v34

    move-object/from16 v15, v35

    move-object/from16 v13, v36

    move/from16 v10, p2

    move/from16 v12, p6

    move v5, v3

    goto :goto_b

    :cond_f
    move/from16 v30, v6

    move/from16 v31, v9

    move-object/from16 v36, v13

    move-object/from16 v34, v14

    move-object/from16 v35, v15

    move/from16 v10, v20

    move/from16 v15, v23

    move/from16 v13, p7

    move-object v9, v0

    move v14, v2

    invoke-virtual {v9, v14, v15, v10, v13}, Ljavax/microedition/lcdui/Graphics;->setClip(IIII)V

    goto :goto_d

    :cond_10
    move-object v9, v0

    move-object/from16 v36, v13

    move-object/from16 v34, v14

    move-object/from16 v35, v15

    :goto_d
    add-int/lit8 v2, v16, 0x5

    goto :goto_e

    :pswitch_6
    move-object v11, v0

    move-object/from16 v17, v3

    move/from16 v30, v7

    move/from16 v31, v8

    move/from16 v33, v9

    move-object/from16 v36, v13

    move-object/from16 v34, v14

    move-object/from16 v35, v15

    move/from16 v12, v23

    move/from16 v4, v24

    const/16 v32, -0x1

    move-object/from16 v9, p1

    aget-short v0, v34, v16

    iget-object v1, v11, Lad;->d:[Ljavax/microedition/lcdui/Image;

    aget-object v0, v1, v0

    if-eqz v0, :cond_11

    const/16 v1, 0x14

    invoke-virtual {v9, v0, v12, v4, v1}, Ljavax/microedition/lcdui/Graphics;->drawImage(Ljavax/microedition/lcdui/Image;III)V

    :cond_11
    add-int/lit8 v2, v16, 0x1

    :goto_e
    move/from16 v10, p2

    move/from16 v12, p6

    goto/16 :goto_1d

    :pswitch_7
    move-object v11, v0

    move-object/from16 v17, v3

    move/from16 v30, v7

    move/from16 v31, v8

    move/from16 v33, v9

    move-object/from16 v36, v13

    move-object/from16 v34, v14

    move-object/from16 v35, v15

    move/from16 v12, v23

    move/from16 v4, v24

    const/16 v32, -0x1

    move-object/from16 v9, p1

    aget-short v0, v34, v16

    add-int/lit8 v1, v16, 0x1

    aget-short v3, v34, v1

    add-int/lit8 v1, v16, 0x2

    aget-short v1, v34, v1

    sget v2, Lad;->a:I

    if-eq v2, v0, :cond_12

    sget-object v2, Lad;->z:Le;

    const/4 v5, 0x0

    invoke-virtual {v2, v5}, Le;->c(I)V

    sget-object v2, Lad;->A:Le;

    invoke-virtual {v2, v5}, Le;->c(I)V

    sget-object v2, Lad;->A:Le;

    sget-object v5, Lad;->z:Le;

    invoke-static {v0, v5}, Lw;->a(ILe;)Le;

    move-result-object v5

    invoke-virtual {v2, v5}, Le;->a(Le;)Le;

    move-result-object v2

    sput-object v2, Lad;->A:Le;

    sget-object v5, Lad;->B:[S

    sub-int v7, v30, v12

    const/16 v6, 0x7c

    invoke-static {v2, v5, v7, v6}, Lw;->a(Le;[SIS)[S

    :cond_12
    sput v0, Lad;->a:I

    move/from16 v24, v4

    move v4, v1

    sget-object v1, Lad;->A:Le;

    sget-object v2, Lad;->B:[S

    move-object v0, v11

    move v5, v12

    move/from16 v6, v24

    move/from16 v7, v30

    move/from16 v8, v31

    invoke-direct/range {v0 .. v8}, Lad;->a(Le;[SIIIIII)V

    add-int/lit8 v2, v16, 0x5

    move/from16 v10, p2

    move/from16 v12, p6

    goto/16 :goto_1e

    :pswitch_8
    move-object v11, v0

    move-object/from16 v17, v3

    move/from16 v30, v7

    move/from16 v31, v8

    move/from16 v33, v9

    move-object/from16 v36, v13

    move-object/from16 v34, v14

    move-object/from16 v35, v15

    const/16 v32, -0x1

    move-object/from16 v9, p1

    add-int/lit8 v0, v16, 0x3

    aget-short v2, v34, v0

    if-ne v2, v4, :cond_1c

    aget-short v0, v34, v16

    move-object/from16 v10, v36

    invoke-virtual {v10, v0}, Lai;->k(I)Le;

    move-result-object v0

    add-int/lit8 v2, v16, 0x2

    aget-short v2, v34, v2

    add-int/lit8 v3, v16, 0x1

    aget-short v3, v34, v3

    add-int/lit8 v4, v16, 0x4

    aget-short v4, v34, v4

    iget-object v5, v11, Lad;->p:Lm;

    sub-int v7, v30, v23

    add-int/lit8 v6, v7, -0x4

    invoke-interface {v5, v0, v2, v6}, Lm;->a(Le;II)I

    move-result v26

    invoke-interface {v5, v2}, Lm;->a(I)I

    move-result v0

    sub-int v8, v31, v24

    mul-int v0, v0, v26

    add-int v6, v8, v0

    invoke-virtual {v9}, Ljavax/microedition/lcdui/Graphics;->getClipX()I

    move-result v12

    invoke-virtual {v9}, Ljavax/microedition/lcdui/Graphics;->getClipY()I

    move-result v13

    invoke-virtual {v9}, Ljavax/microedition/lcdui/Graphics;->getClipWidth()I

    move-result v14

    invoke-virtual {v9}, Ljavax/microedition/lcdui/Graphics;->getClipHeight()I

    move-result v15

    add-int/lit8 v20, v24, 0x3

    add-int/lit8 v21, v31, -0x3

    const/4 v1, 0x5

    add-int/lit8 v21, v21, -0x5

    if-gt v0, v8, :cond_13

    const/16 v25, 0x0

    move/from16 v21, v2

    move-object/from16 v20, v5

    move/from16 v22, v23

    move/from16 v23, v24

    move/from16 v24, v3

    invoke-interface/range {v20 .. v26}, Lm;->a(IIIIII)V

    move-object/from16 v19, v10

    move-object v10, v9

    move-object/from16 v9, v19

    const/16 v19, 0x0

    goto/16 :goto_16

    :cond_13
    move/from16 v1, v21

    move/from16 v21, v2

    move/from16 v2, v24

    move/from16 v24, v3

    move/from16 v3, v23

    move/from16 v23, v1

    move/from16 v1, v20

    move-object/from16 v20, v5

    move v5, v1

    const/4 v1, 0x1

    if-ne v4, v1, :cond_15

    iget v0, v11, Lad;->r:I

    shr-int/lit8 v0, v0, 0x10

    if-le v0, v6, :cond_14

    const/4 v5, 0x0

    iput v5, v11, Lad;->r:I

    iget v0, v11, Lad;->r:I

    shr-int/lit8 v0, v0, 0x10

    :cond_14
    invoke-virtual {v9, v3, v2, v7, v8}, Ljavax/microedition/lcdui/Graphics;->setClip(IIII)V

    sub-int v23, v31, v0

    const/16 v25, 0x0

    move/from16 v22, v3

    invoke-interface/range {v20 .. v26}, Lm;->a(IIIIII)V

    move-object v1, v9

    move-object/from16 v36, v10

    const/16 v19, 0x0

    move v10, v2

    goto/16 :goto_13

    :cond_15
    const v1, 0xffffff

    invoke-virtual {v9, v1}, Ljavax/microedition/lcdui/Graphics;->setColor(I)V

    add-int/lit8 v1, v30, -0x2

    add-int/lit8 v4, v2, 0x2

    add-int/lit8 v6, v31, -0x2

    invoke-virtual {v9, v1, v4, v1, v6}, Ljavax/microedition/lcdui/Graphics;->drawLine(IIII)V

    move/from16 v25, v0

    const v0, 0xff6633

    invoke-virtual {v9, v0}, Ljavax/microedition/lcdui/Graphics;->setColor(I)V

    add-int/lit8 v0, v30, -0x4

    move/from16 v27, v1

    iget v1, v11, Lad;->C:I

    add-int/2addr v1, v5

    move/from16 v28, v2

    move/from16 v22, v3

    const/4 v2, 0x5

    const/4 v3, 0x4

    invoke-virtual {v9, v0, v1, v2, v3}, Ljavax/microedition/lcdui/Graphics;->fillRect(IIII)V

    add-int/lit8 v1, v27, -0x1e

    add-int/lit8 v0, v4, -0x1e

    add-int/lit8 v2, v30, 0x5

    invoke-static {v1, v0, v2, v4}, Lai;->c(IIII)V

    add-int/lit8 v0, v6, 0x1e

    invoke-static {v1, v6, v2, v0}, Lai;->d(IIII)V

    iget v0, v11, Lad;->s:I

    shr-int/lit8 v0, v0, 0x10

    sub-int v1, v23, v5

    mul-int v2, v1, v0

    sub-int v3, v25, v8

    div-int/2addr v2, v3

    iput v2, v11, Lad;->C:I

    iget v2, v11, Lad;->C:I

    if-gez v2, :cond_16

    const/4 v2, 0x0

    iput v2, v11, Lad;->C:I

    goto :goto_f

    :cond_16
    const/4 v2, 0x0

    :goto_f
    iget v4, v11, Lad;->C:I

    if-le v4, v1, :cond_17

    iput v1, v11, Lad;->C:I

    :cond_17
    if-gez v0, :cond_18

    iput v2, v11, Lad;->s:I

    const/4 v5, 0x0

    goto :goto_10

    :cond_18
    move v5, v0

    :goto_10
    if-le v5, v3, :cond_19

    shl-int/lit8 v0, v3, 0x10

    iput v0, v11, Lad;->s:I

    move v5, v3

    :cond_19
    if-gtz v5, :cond_1a

    const/16 v19, 0x0

    add-int/lit8 v2, v28, -0x3

    add-int/lit8 v4, v31, 0x4

    move v3, v5

    const/4 v5, 0x0

    const/4 v6, 0x1

    move v0, v3

    move/from16 v3, v27

    move v11, v0

    move-object v0, v9

    move-object/from16 v36, v10

    move/from16 v9, v22

    move/from16 v1, v27

    move/from16 v10, v28

    :goto_11
    invoke-static/range {v0 .. v6}, Lai;->a(Ljavax/microedition/lcdui/Graphics;IIIIZZ)V

    move-object/from16 v1, p1

    goto :goto_12

    :cond_1a
    move v11, v5

    move-object/from16 v36, v10

    move/from16 v9, v22

    move/from16 v1, v27

    move/from16 v10, v28

    const/16 v19, 0x0

    add-int/lit8 v2, v10, -0x3

    add-int/lit8 v4, v31, 0x4

    const/4 v5, 0x1

    if-lt v11, v3, :cond_1b

    const/4 v6, 0x0

    move v3, v1

    move-object/from16 v0, p1

    goto :goto_11

    :cond_1b
    const/4 v6, 0x1

    move v3, v1

    move-object/from16 v0, p1

    invoke-static/range {v0 .. v6}, Lai;->a(Ljavax/microedition/lcdui/Graphics;IIIIZZ)V

    move-object v1, v0

    :goto_12
    invoke-virtual {v1, v9, v10, v7, v8}, Ljavax/microedition/lcdui/Graphics;->setClip(IIII)V

    sub-int v23, v10, v11

    const/16 v25, 0x0

    move/from16 v22, v9

    invoke-interface/range {v20 .. v26}, Lm;->a(IIIIII)V

    move/from16 v3, v22

    :goto_13
    invoke-virtual {v1, v3, v10, v7, v8}, Ljavax/microedition/lcdui/Graphics;->setClip(IIII)V

    invoke-virtual {v1, v12, v13, v14, v15}, Ljavax/microedition/lcdui/Graphics;->setClip(IIII)V

    move-object/from16 v11, p0

    move-object v10, v1

    move-object/from16 v9, v36

    goto/16 :goto_16

    :cond_1c
    move-object v1, v9

    move/from16 v3, v23

    move/from16 v10, v24

    const/16 v19, 0x0

    aget-short v0, v34, v0

    const/4 v6, 0x1

    if-ne v0, v6, :cond_20

    move-object/from16 v0, p0

    iget-object v2, v0, Lad;->q:Lai;

    aget-short v5, v34, v16

    invoke-virtual {v2, v5}, Lai;->p(I)Z

    move-result v2

    aget-short v5, v34, v16

    sub-int v7, v30, v3

    move-object/from16 v9, v36

    invoke-virtual {v9, v5, v7}, Lai;->a(II)V

    invoke-static {}, Lai;->O()Le;

    move-result-object v5

    add-int/lit8 v6, v16, 0x2

    aget-short v6, v34, v6

    add-int/lit8 v8, v16, 0x4

    aget-short v8, v34, v8

    invoke-virtual {v5}, Le;->b()I

    move-result v11

    if-eqz v11, :cond_1f

    iget-object v11, v0, Lad;->p:Lm;

    invoke-virtual {v1}, Ljavax/microedition/lcdui/Graphics;->getClipX()I

    move-result v12

    invoke-virtual {v1}, Ljavax/microedition/lcdui/Graphics;->getClipY()I

    move-result v13

    invoke-virtual {v1}, Ljavax/microedition/lcdui/Graphics;->getClipWidth()I

    move-result v14

    invoke-virtual {v1}, Ljavax/microedition/lcdui/Graphics;->getClipHeight()I

    move-result v15

    const/16 p7, 0x2

    invoke-interface {v11, v5, v6}, Lm;->a(Le;I)I

    move-result v4

    if-ge v4, v7, :cond_1d

    add-int v23, v3, v30

    div-int/lit8 v27, v23, 0x2

    const/16 v29, 0x11

    move-object/from16 v25, v5

    move/from16 v26, v6

    move/from16 v28, v10

    move-object/from16 v24, v11

    invoke-interface/range {v24 .. v29}, Lm;->a(Le;IIII)V

    goto :goto_15

    :cond_1d
    move-object/from16 v25, v5

    move/from16 v26, v6

    move v6, v10

    move-object/from16 v24, v11

    const/4 v5, 0x2

    if-ne v8, v5, :cond_1e

    if-nez v2, :cond_1e

    sub-int v8, v31, v6

    invoke-virtual {v1, v3, v6, v7, v8}, Ljavax/microedition/lcdui/Graphics;->setClip(IIII)V

    move-object/from16 v21, v25

    const/16 v25, 0x14

    move/from16 v23, v3

    move-object/from16 v20, v24

    move/from16 v22, v26

    move/from16 v24, v6

    invoke-interface/range {v20 .. v25}, Lm;->a(Le;IIII)V

    :goto_14
    invoke-virtual {v1, v12, v13, v14, v15}, Ljavax/microedition/lcdui/Graphics;->setClip(IIII)V

    goto :goto_15

    :cond_1e
    add-int/lit8 v4, v4, 0x1e

    iget v2, v0, Lad;->t:I

    shr-int/lit8 v2, v2, 0x10

    rem-int/2addr v2, v4

    sub-int v8, v31, v6

    invoke-virtual {v1, v3, v6, v7, v8}, Ljavax/microedition/lcdui/Graphics;->setClip(IIII)V

    sub-int v27, v3, v2

    const/16 v29, 0x14

    move/from16 v28, v6

    invoke-interface/range {v24 .. v29}, Lm;->a(Le;IIII)V

    move-object/from16 v20, v24

    move/from16 v24, v28

    add-int v27, v27, v4

    move-object/from16 v24, v20

    invoke-interface/range {v24 .. v29}, Lm;->a(Le;IIII)V

    goto :goto_14

    :cond_1f
    :goto_15
    move-object v11, v0

    move-object v10, v1

    goto :goto_16

    :cond_20
    move-object/from16 v0, p0

    move/from16 v24, v10

    move-object/from16 v9, v36

    aget-short v2, v34, v16

    sub-int v7, v30, v3

    invoke-virtual {v9, v2, v7}, Lai;->a(II)V

    invoke-static {}, Lai;->O()Le;

    move-result-object v1

    invoke-static {}, Lai;->P()[S

    move-result-object v2

    add-int/lit8 v4, v16, 0x1

    aget-short v4, v34, v4

    add-int/lit8 v5, v16, 0x2

    aget-short v5, v34, v5

    move v6, v5

    move v5, v3

    move v3, v4

    move v4, v6

    move-object/from16 v10, p1

    move/from16 v6, v24

    move/from16 v7, v30

    move/from16 v8, v31

    invoke-direct/range {v0 .. v8}, Lad;->a(Le;[SIIIIII)V

    move-object v11, v0

    :goto_16
    add-int/lit8 v2, v16, 0x5

    move/from16 v10, p2

    move/from16 v12, p6

    goto :goto_18

    :pswitch_9
    move-object v11, v0

    move-object/from16 v17, v3

    move/from16 v30, v7

    move/from16 v31, v8

    move/from16 v33, v9

    move v8, v10

    move-object v9, v13

    move-object/from16 v34, v14

    move-object/from16 v35, v15

    move/from16 v3, v23

    const/4 v6, 0x1

    const/16 v19, 0x0

    const/16 v32, -0x1

    move-object/from16 v10, p1

    if-ne v8, v6, :cond_21

    iget-boolean v0, v11, Lad;->y:Z

    if-nez v0, :cond_21

    shr-int/lit8 v0, p5, 0x2

    if-ge v3, v0, :cond_21

    goto :goto_17

    :cond_21
    iget-object v0, v11, Lad;->p:Lm;

    aget-short v1, v34, v16

    invoke-virtual {v9, v1}, Lai;->k(I)Le;

    move-result-object v21

    add-int/lit8 v1, v16, 0x2

    aget-short v22, v34, v1

    add-int/lit8 v1, v16, 0x1

    aget-short v25, v34, v1

    move-object/from16 v20, v0

    move/from16 v23, v3

    invoke-interface/range {v20 .. v25}, Lm;->a(Le;IIII)V

    :goto_17
    add-int/lit8 v2, v16, 0x3

    move/from16 v12, p6

    move v10, v8

    :goto_18
    move-object v13, v9

    move-object v0, v11

    move-object/from16 v3, v17

    move/from16 v1, v18

    move/from16 v4, v30

    move/from16 v5, v31

    move/from16 v9, v33

    move-object/from16 v14, v34

    move-object/from16 v15, v35

    goto/16 :goto_1f

    :pswitch_a
    move-object v11, v0

    move-object/from16 v17, v3

    move/from16 v30, v7

    move/from16 v31, v8

    move/from16 v33, v9

    move v8, v10

    move-object v9, v13

    move-object/from16 v34, v14

    move-object/from16 v35, v15

    move/from16 v3, v23

    const/16 v19, 0x0

    const/16 v32, -0x1

    move-object/from16 v10, p1

    iget-object v0, v11, Lad;->p:Lm;

    aget-short v21, v34, v16

    add-int/lit8 v1, v16, 0x2

    aget-short v22, v34, v1

    add-int/lit8 v1, v16, 0x1

    aget-short v25, v34, v1

    move-object/from16 v20, v0

    invoke-interface/range {v20 .. v25}, Lm;->a(IIIII)V

    add-int/lit8 v2, v16, 0x3

    goto :goto_1a

    :pswitch_b
    move-object v11, v0

    move-object/from16 v17, v3

    move/from16 v30, v7

    move/from16 v31, v8

    move/from16 v33, v9

    move v8, v10

    move-object v9, v13

    move-object/from16 v34, v14

    move-object/from16 v35, v15

    move/from16 v3, v23

    move/from16 v6, v24

    const/16 v19, 0x0

    const/16 v32, -0x1

    move-object/from16 v10, p1

    iget v0, v11, Lad;->f:I

    aget-object v0, v17, v0

    aget-short v1, v34, v16

    const/4 v2, 0x4

    invoke-virtual {v0, v1, v2}, Lf;->a(II)V

    iget v0, v11, Lad;->f:I

    add-int/lit8 v1, v0, 0x1

    iput v1, v11, Lad;->f:I

    aget-object v0, v17, v0

    invoke-virtual {v0, v10, v3, v6}, Lf;->a(Ljavax/microedition/lcdui/Graphics;II)V

    goto :goto_19

    :pswitch_c
    move-object v11, v0

    move-object/from16 v17, v3

    move/from16 v30, v7

    move/from16 v31, v8

    move/from16 v33, v9

    move v8, v10

    move-object v9, v13

    move-object/from16 v34, v14

    move-object/from16 v35, v15

    move/from16 v3, v23

    move/from16 v6, v24

    const/16 v19, 0x0

    const/16 v32, -0x1

    move-object/from16 v10, p1

    aget-short v0, v34, v16

    invoke-virtual {v9, v10, v0, v3, v6}, Lai;->a(Ljavax/microedition/lcdui/Graphics;III)V

    :goto_19
    add-int/lit8 v2, v16, 0x1

    :goto_1a
    move/from16 v12, p6

    move v10, v8

    :goto_1b
    move-object v0, v11

    move-object/from16 v3, v17

    move/from16 v1, v18

    move/from16 v4, v30

    move/from16 v5, v31

    move/from16 v9, v33

    goto/16 :goto_1f

    :pswitch_d
    move-object v11, v0

    move-object/from16 v17, v3

    move/from16 v30, v7

    move/from16 v31, v8

    move/from16 v33, v9

    move v8, v10

    move-object v9, v13

    move-object/from16 v34, v14

    move-object/from16 v35, v15

    move/from16 v3, v23

    move/from16 v6, v24

    const/16 v19, 0x0

    const/16 v32, -0x1

    move-object/from16 v10, p1

    aget-short v2, v34, v16

    xor-int/lit8 v7, p8, 0x1

    move v4, v6

    move-object v0, v9

    move-object v1, v10

    move/from16 v5, v30

    move/from16 v6, v31

    invoke-virtual/range {v0 .. v7}, Lai;->a(Ljavax/microedition/lcdui/Graphics;IIIIIZ)V

    move-object/from16 v36, v0

    move-object v0, v1

    add-int/lit8 v2, v16, 0x1

    goto :goto_1c

    :pswitch_e
    move-object v11, v0

    move-object/from16 v17, v3

    move/from16 v30, v7

    move/from16 v31, v8

    move/from16 v33, v9

    move v8, v10

    move-object/from16 v36, v13

    move-object/from16 v34, v14

    move-object/from16 v35, v15

    move/from16 v3, v23

    move/from16 v6, v24

    const/16 v19, 0x0

    const/16 v32, -0x1

    move-object/from16 v0, p1

    aget-short v1, v34, v16

    mul-int/lit8 v1, v1, 0x3

    iget-object v2, v11, Lad;->b:[I

    aget v4, v2, v1

    add-int/lit8 v5, v1, 0x1

    aget v5, v2, v5

    const/4 v7, 0x2

    add-int/2addr v1, v7

    aget v1, v2, v1

    invoke-virtual {v0, v4, v5, v1}, Ljavax/microedition/lcdui/Graphics;->setColor(III)V

    sub-int v7, v30, v3

    sub-int v1, v31, v6

    invoke-virtual {v0, v3, v6, v7, v1}, Ljavax/microedition/lcdui/Graphics;->fillRect(IIII)V

    add-int/lit8 v2, v16, 0x1

    move/from16 v12, p6

    move-object v0, v11

    move-object/from16 v3, v17

    move/from16 v1, v18

    move/from16 v4, v30

    move/from16 v5, v31

    goto :goto_1f

    :goto_1c
    move/from16 v12, p6

    move v10, v8

    :goto_1d
    move-object v0, v11

    :goto_1e
    move-object/from16 v3, v17

    move/from16 v1, v18

    move/from16 v4, v30

    move/from16 v5, v31

    move/from16 v9, v33

    move-object/from16 v14, v34

    move-object/from16 v15, v35

    move-object/from16 v13, v36

    :goto_1f
    move/from16 v11, p5

    goto/16 :goto_3

    :cond_22
    move-object v11, v0

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
    .end packed-switch
.end method

.method public final a(Z)V
    .locals 0

    iput-boolean p1, p0, Lad;->y:Z

    return-void
.end method

.method public final b(II)I
    .locals 6

    iget-object v0, p0, Lad;->l:[S

    aget-short v0, v0, p1

    iget-object v1, p0, Lad;->l:[S

    const/4 v2, 0x1

    add-int/2addr p1, v2

    aget-short p1, v1, p1

    :goto_0
    if-ge v0, p1, :cond_1

    iget-object v1, p0, Lad;->g:[S

    add-int/lit8 v3, v0, 0x1

    aget-short v0, v1, v0

    iget-object v1, p0, Lad;->g:[S

    add-int/lit8 v4, v3, 0x1

    aget-short v1, v1, v3

    iget-object v3, p0, Lad;->g:[S

    add-int/lit8 v5, v4, 0x1

    aget-short v3, v3, v4

    if-ne v1, v2, :cond_0

    if-ne v3, p2, :cond_0

    return v0

    :cond_0
    move v0, v5

    goto :goto_0

    :cond_1
    const/4 p1, -0x1

    return p1
.end method

.method public final b()V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lad;->s:I

    iput v0, p0, Lad;->r:I

    iput v0, p0, Lad;->t:I

    const/16 v0, 0x1f4

    iput v0, p0, Lad;->u:I

    return-void
.end method

.method public final b(I)V
    .locals 4

    iget-object v0, p0, Lad;->e:[Lf;

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    array-length v3, v0

    if-ge v2, v3, :cond_0

    aget-object v3, v0, v2

    invoke-virtual {v3, p1}, Lf;->a(I)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    iput v1, p0, Lad;->f:I

    return-void
.end method

.method public final c(II)I
    .locals 4

    iget-object v0, p0, Lad;->l:[S

    aget-short v0, v0, p1

    iget-object v1, p0, Lad;->l:[S

    add-int/lit8 p1, p1, 0x1

    aget-short p1, v1, p1

    :goto_0
    if-ge v0, p1, :cond_1

    iget-object v1, p0, Lad;->g:[S

    add-int/lit8 v2, v0, 0x1

    aget-short v0, v1, v0

    iget-object v1, p0, Lad;->g:[S

    add-int/lit8 v3, v2, 0x1

    aget-short v1, v1, v2

    add-int/lit8 v2, v3, 0x1

    const/4 v3, 0x2

    if-ne v1, v3, :cond_0

    if-lt v0, p2, :cond_0

    return v0

    :cond_0
    move v0, v2

    goto :goto_0

    :cond_1
    const/4 p1, -0x1

    return p1
.end method

.method public final c()V
    .locals 5

    iget-object v0, p0, Lad;->e:[Lf;

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    array-length v3, v0

    if-ge v2, v3, :cond_0

    aget-object v3, v0, v2

    const/16 v4, 0x10

    invoke-virtual {v3, v1, v4}, Lf;->a(II)V

    aget-object v3, v0, v2

    iget v4, v3, Lf;->a:I

    and-int/lit8 v4, v4, -0x3

    iput v4, v3, Lf;->a:I

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final c(I)V
    .locals 7

    iget-object v0, p0, Lad;->d:[Ljavax/microedition/lcdui/Image;

    iget-object v1, p0, Lad;->c:[I

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_2

    aget v4, v1, v3

    if-ne v4, p1, :cond_1

    aget-object v4, v0, v3

    if-nez v4, :cond_1

    const/4 v4, 0x3

    :goto_1
    if-lez v4, :cond_1

    aget v5, v1, v3

    invoke-static {v5}, Lag;->b(I)Ljavax/microedition/lcdui/Image;

    move-result-object v5

    if-eqz v5, :cond_0

    aput-object v5, v0, v3

    return-void

    :cond_0
    invoke-static {}, Ljava/lang/System;->gc()V

    invoke-static {}, Ljava/lang/Thread;->yield()V

    const-wide/16 v5, 0x32

    :try_start_0
    invoke-static {v5, v6}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v5

    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method public final d(I)V
    .locals 3

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lad;->c:[I

    array-length v1, v1

    if-ge v0, v1, :cond_1

    iget-object v1, p0, Lad;->c:[I

    aget v1, v1, v0

    if-ne v1, p1, :cond_0

    iget-object v1, p0, Lad;->d:[Ljavax/microedition/lcdui/Image;

    aget-object v1, v1, v0

    if-eqz v1, :cond_0

    iget-object v1, p0, Lad;->d:[Ljavax/microedition/lcdui/Image;

    const/4 v2, 0x0

    aput-object v2, v1, v0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method
