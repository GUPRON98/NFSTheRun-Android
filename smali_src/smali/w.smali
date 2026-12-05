.class public final Lw;
.super Ljava/lang/Object;


# static fields
.field private static A:[S

.field private static B:[S

.field private static C:[B

.field private static D:[B

.field private static E:I

.field private static F:[B

.field private static G:B

.field private static H:[I

.field private static I:[I

.field private static J:[B

.field private static K:Ljavax/microedition/lcdui/Graphics;

.field private static L:Z

.field private static M:Ljava/lang/String;

.field public static a:I

.field public static b:I

.field public static c:I

.field public static d:I

.field public static e:I

.field public static f:I

.field static g:[Ljava/lang/String;

.field static h:Ljavax/microedition/midlet/MIDlet;

.field private static i:I

.field private static j:Ljava/lang/Object;

.field private static k:Ljava/lang/Object;

.field private static l:I

.field private static m:[B

.field private static n:[S

.field private static o:[S

.field private static p:[S

.field private static q:[B

.field private static r:[S

.field private static s:[S

.field private static t:[[B

.field private static u:[[S

.field private static v:[B

.field private static w:[B

.field private static x:B

.field private static y:[[S

.field private static z:[S


# direct methods
.method static constructor <clinit>()V
    .locals 4

    const/16 v0, 0x10

    sput v0, Lw;->a:I

    const/16 v0, 0x20

    sput v0, Lw;->b:I

    const/16 v0, 0x40

    sput v0, Lw;->i:I

    const/4 v0, 0x1

    sput v0, Lw;->c:I

    const/4 v0, 0x2

    sput v0, Lw;->d:I

    const/4 v1, 0x4

    sput v1, Lw;->e:I

    const/16 v2, 0x8

    sput v2, Lw;->f:I

    const/4 v2, 0x0

    sput-boolean v2, Lw;->L:Z

    new-array v3, v0, [I

    sput-object v3, Lw;->H:[I

    new-array v1, v1, [I

    sput-object v1, Lw;->I:[I

    new-array v0, v0, [B

    sput-object v0, Lw;->J:[B

    sput-byte v2, Lw;->G:B

    const-string v0, ""

    sput-object v0, Lw;->M:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static a([Ljava/lang/String;)B
    .locals 5

    const-string v0, "microedition.locale"

    invoke-static {v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, -0x1

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x2

    if-ge v2, v3, :cond_0

    return v1

    :cond_0
    const/4 v3, 0x0

    :goto_0
    array-length v4, p0

    if-ge v3, v4, :cond_3

    aget-object v4, p0, v3

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-le v4, v2, :cond_1

    aget-object v4, p0, v3

    invoke-virtual {v4, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_1

    :cond_1
    aget-object v4, p0, v3

    invoke-virtual {v0, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    int-to-byte v1, v3

    goto :goto_1

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    :goto_1
    return v1
.end method

.method public static a(I)I
    .locals 9

    invoke-static {p0}, Lw;->d(I)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-boolean v0, Lw;->L:Z

    if-nez v0, :cond_0

    sget-object v0, Lw;->z:[S

    aget-short p0, v0, p0

    return p0

    :cond_0
    :try_start_0
    sget-object v0, Lw;->w:[B

    aget-byte v0, v0, p0

    and-int/lit8 v0, v0, 0x40

    const/4 v1, 0x0

    if-nez v0, :cond_1

    sget-byte v0, Lw;->G:B

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    sget-byte v2, Lw;->x:B
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v3, "t_"

    const-string v4, "/"

    const v5, 0xffff

    const/4 v6, 0x1

    if-nez v2, :cond_4

    :try_start_1
    sget-object v2, Lw;->h:Ljavax/microedition/midlet/MIDlet;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    new-instance v7, Ljava/lang/StringBuffer;

    invoke-direct {v7}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    sget-object v7, Lw;->M:Ljava/lang/String;

    invoke-virtual {v4, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    sget-object v4, Lw;->g:[Ljava/lang/String;

    aget-object v4, v4, v0

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljavax/microedition/lcdui/ResourceLoader;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v2

    const/4 v3, 0x1

    :goto_1
    if-ge v3, p0, :cond_6

    sget-object v4, Lw;->w:[B

    aget-byte v4, v4, v3

    and-int/lit8 v4, v4, 0x40

    if-eqz v4, :cond_2

    if-nez v0, :cond_3

    :cond_2
    sget-object v4, Lw;->z:[S

    aget-short v4, v4, v3

    add-int/2addr v4, v6

    shl-int/2addr v4, v6

    sget-object v7, Lw;->y:[[S

    aget-object v7, v7, v0

    aget-short v7, v7, v3

    and-int/2addr v7, v5

    add-int/2addr v4, v7

    int-to-long v7, v4

    invoke-virtual {v2, v7, v8}, Ljava/io/InputStream;->skip(J)J

    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_4
    sget-byte v2, Lw;->x:B

    if-ne v2, v6, :cond_5

    sget-object v2, Lw;->h:Ljavax/microedition/midlet/MIDlet;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    new-instance v7, Ljava/lang/StringBuffer;

    invoke-direct {v7}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    sget-object v7, Lw;->M:Ljava/lang/String;

    invoke-virtual {v4, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    sget-object v4, Lw;->g:[Ljava/lang/String;

    aget-object v4, v4, v0

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljavax/microedition/lcdui/ResourceLoader;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v2

    goto :goto_2

    :cond_5
    const/4 v2, 0x0

    :cond_6
    :goto_2
    sget-object v3, Lw;->v:[B

    aget-byte v3, v3, p0

    sget-object v4, Lw;->u:[[S

    aget-object v4, v4, v3

    if-nez v4, :cond_7

    sget-object v4, Lw;->u:[[S

    sget-object v7, Lw;->B:[S

    aget-short v7, v7, v3

    new-array v7, v7, [S

    aput-object v7, v4, v3

    :cond_7
    const/4 v4, 0x0

    :goto_3
    sget-object v7, Lw;->z:[S

    aget-short v7, v7, p0

    add-int/2addr v7, v6

    if-ge v4, v7, :cond_8

    sget-object v7, Lw;->J:[B

    invoke-virtual {v2}, Ljava/io/InputStream;->read()I

    move-result v8

    int-to-byte v8, v8

    aput-byte v8, v7, v1

    sget-object v7, Lw;->J:[B

    invoke-virtual {v2}, Ljava/io/InputStream;->read()I

    move-result v8

    int-to-byte v8, v8

    aput-byte v8, v7, v6

    sget-object v7, Lw;->u:[[S

    aget-object v7, v7, v3

    sget-object v8, Lw;->J:[B

    invoke-static {v8, v1}, Lw;->a([BI)S

    move-result v8

    aput-short v8, v7, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    :cond_8
    sget-object v4, Lw;->t:[[B

    aget-object v4, v4, v3

    if-nez v4, :cond_9

    sget-object v4, Lw;->t:[[B

    sget-object v6, Lw;->A:[S

    aget-short v6, v6, v3

    and-int/2addr v6, v5

    new-array v6, v6, [B

    aput-object v6, v4, v3

    :cond_9
    sget-object v4, Lw;->t:[[B

    aget-object v4, v4, v3

    sget-object v6, Lw;->y:[[S

    aget-object v0, v6, v0

    aget-short v0, v0, p0

    and-int/2addr v0, v5

    invoke-virtual {v2, v4, v1, v0}, Ljava/io/InputStream;->read([BII)I

    sget-object v0, Lw;->C:[B

    int-to-byte v1, p0

    aput-byte v1, v0, v3

    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_4

    :catch_0
    move-exception v0

    :goto_4
    sget-object v0, Lw;->z:[S

    aget-short p0, v0, p0

    return p0
.end method

.method public static a(Le;)I
    .locals 2

    const/4 v0, 0x0

    invoke-virtual {p0}, Le;->b()I

    move-result v1

    invoke-static {p0, v0, v1}, Lw;->a(Le;II)I

    move-result p0

    return p0
.end method

.method private static a(Le;II)I
    .locals 4

    invoke-virtual {p0}, Le;->c()I

    move-result v0

    const/4 v1, 0x0

    move v2, p1

    :goto_0
    add-int v3, p1, p2

    if-ge v2, v3, :cond_0

    invoke-virtual {p0, v2}, Le;->b(I)S

    move-result v3

    invoke-static {v3, v0}, Lw;->a(SI)S

    move-result v3

    invoke-static {v3}, Lw;->c(S)I

    move-result v3

    add-int/2addr v1, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return v1
.end method

.method public static a([B)I
    .locals 14

    sget-object v0, Lw;->h:Ljavax/microedition/midlet/MIDlet;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    aget-byte v0, p0, v1

    const/4 v2, 0x1

    if-eq v0, v2, :cond_1

    return v1

    :cond_1
    aget-byte v0, p0, v2

    sput-byte v0, Lw;->x:B

    const/4 v0, 0x2

    aget-byte v3, p0, v0

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v3, v3, 0x10

    const/4 v4, 0x3

    aget-byte v4, p0, v4

    and-int/lit16 v4, v4, 0xff

    const/16 v5, 0x8

    shl-int/2addr v4, v5

    or-int/2addr v3, v4

    const/4 v4, 0x4

    aget-byte v4, p0, v4

    and-int/lit16 v4, v4, 0xff

    or-int/2addr v3, v4

    sput v3, Lw;->E:I

    const/4 v3, 0x5

    invoke-static {p0, v3}, Lw;->a([BI)S

    move-result v4

    const/4 v6, 0x7

    aget-byte v6, p0, v6

    aget-byte v5, p0, v5

    const/16 v7, 0x9

    aget-byte v7, p0, v7

    add-int/2addr v5, v2

    add-int/2addr v7, v2

    new-array v8, v6, [B

    sput-object v8, Lw;->D:[B

    new-array v8, v6, [Ljava/lang/String;

    sput-object v8, Lw;->g:[Ljava/lang/String;

    new-array v8, v6, [B

    sput-object v8, Lw;->F:[B

    new-array v8, v7, [S

    sput-object v8, Lw;->z:[S

    new-array v8, v7, [B

    sput-object v8, Lw;->w:[B

    new-array v8, v7, [B

    sput-object v8, Lw;->v:[B

    new-array v8, v0, [I

    aput v7, v8, v2

    aput v6, v8, v1

    sget-object v9, Ljava/lang/Short;->TYPE:Ljava/lang/Class;

    invoke-static {v9, v8}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [[S

    sput-object v8, Lw;->y:[[S

    new-array v8, v7, [S

    sput-object v8, Lw;->A:[S

    new-array v8, v7, [S

    sput-object v8, Lw;->B:[S

    new-array v8, v7, [B

    sput-object v8, Lw;->C:[B

    new-array v8, v5, [[B

    sput-object v8, Lw;->t:[[B

    new-array v5, v5, [[S

    sput-object v5, Lw;->u:[[S

    sget-object v5, Lw;->z:[S

    aput-short v4, v5, v1

    add-int/lit8 v5, v4, 0x1

    int-to-short v5, v5

    const/16 v8, 0xa

    const/4 v9, 0x0

    :goto_0
    if-ge v9, v6, :cond_4

    sget-object v10, Lw;->g:[Ljava/lang/String;

    new-instance v11, Ljava/lang/String;

    invoke-direct {v11, p0, v8, v3}, Ljava/lang/String;-><init>([BII)V

    invoke-virtual {v11}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v11

    aput-object v11, v10, v9

    add-int/lit8 v8, v8, 0x5

    sget-object v10, Lw;->D:[B

    add-int/lit8 v11, v8, 0x1

    aget-byte v8, p0, v8

    aput-byte v8, v10, v9

    sget-object v8, Lw;->F:[B

    add-int/lit8 v10, v11, 0x1

    aget-byte v11, p0, v11

    aput-byte v11, v8, v9

    if-lez v4, :cond_3

    sget-object v8, Lw;->u:[[S

    aget-object v8, v8, v1

    if-nez v8, :cond_2

    sget-object v8, Lw;->u:[[S

    mul-int v11, v6, v5

    new-array v11, v11, [S

    aput-object v11, v8, v1

    :cond_2
    const/4 v8, 0x0

    :goto_1
    if-ge v8, v5, :cond_3

    sget-object v11, Lw;->u:[[S

    aget-object v11, v11, v1

    mul-int v12, v9, v5

    add-int/2addr v12, v8

    invoke-static {p0, v10}, Lw;->a([BI)S

    move-result v13

    aput-short v13, v11, v12

    add-int/lit8 v10, v10, 0x2

    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    :cond_3
    move v8, v10

    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    :cond_4
    if-lez v4, :cond_5

    sget-object v3, Lw;->u:[[S

    aget-object v3, v3, v1

    mul-int v5, v5, v6

    sub-int/2addr v5, v2

    aget-short v3, v3, v5

    sget-object v4, Lw;->t:[[B

    new-array v5, v3, [B

    aput-object v5, v4, v1

    sget-object v4, Lw;->t:[[B

    aget-object v4, v4, v1

    invoke-static {p0, v8, v4, v1, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr v8, v3

    :cond_5
    const/4 v3, 0x1

    :goto_2
    if-ge v3, v7, :cond_9

    sget-object v4, Lw;->w:[B

    aget-byte v5, p0, v8

    and-int/lit16 v5, v5, 0xc0

    int-to-byte v5, v5

    aput-byte v5, v4, v3

    sget-object v4, Lw;->v:[B

    aget-byte v5, p0, v8

    and-int/lit8 v5, v5, 0x3f

    int-to-byte v5, v5

    aput-byte v5, v4, v3

    add-int/2addr v8, v2

    sget-object v4, Lw;->z:[S

    invoke-static {p0, v8}, Lw;->a([BI)S

    move-result v5

    aput-short v5, v4, v3

    add-int/2addr v8, v0

    sget-object v4, Lw;->z:[S

    aget-short v4, v4, v3

    add-int/2addr v4, v2

    sget-object v5, Lw;->B:[S

    sget-object v9, Lw;->v:[B

    aget-byte v9, v9, v3

    aget-short v5, v5, v9

    if-le v4, v5, :cond_6

    sget-object v4, Lw;->B:[S

    sget-object v5, Lw;->v:[B

    aget-byte v5, v5, v3

    sget-object v9, Lw;->z:[S

    aget-short v9, v9, v3

    add-int/2addr v9, v2

    int-to-short v9, v9

    aput-short v9, v4, v5

    :cond_6
    const/4 v4, 0x0

    :goto_3
    if-ge v4, v6, :cond_8

    sget-object v5, Lw;->y:[[S

    aget-object v5, v5, v4

    invoke-static {p0, v8}, Lw;->a([BI)S

    move-result v9

    aput-short v9, v5, v3

    sget-object v5, Lw;->y:[[S

    aget-object v5, v5, v4

    aget-short v5, v5, v3

    const v9, 0xffff

    and-int/2addr v5, v9

    sget-object v10, Lw;->A:[S

    sget-object v11, Lw;->v:[B

    aget-byte v11, v11, v3

    aget-short v10, v10, v11

    and-int/2addr v9, v10

    if-le v5, v9, :cond_7

    sget-object v5, Lw;->A:[S

    sget-object v9, Lw;->v:[B

    aget-byte v9, v9, v3

    sget-object v10, Lw;->y:[[S

    aget-object v10, v10, v4

    aget-short v10, v10, v3

    aput-short v10, v5, v9

    :cond_7
    add-int/lit8 v8, v8, 0x2

    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    :cond_8
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_9
    sget-object p0, Lw;->D:[B

    sget-byte v0, Lw;->G:B

    aget-byte p0, p0, v0

    if-le p0, v2, :cond_a

    sget-object p0, Lw;->D:[B

    sget-byte v0, Lw;->G:B

    aget-byte p0, p0, v0

    invoke-static {p0}, Lw;->a(B)V

    :cond_a
    return v6
.end method

.method private static a([SIII)I
    .locals 3

    :goto_0
    if-le p2, p3, :cond_0

    array-length p0, p0

    return p0

    :cond_0
    add-int v0, p2, p3

    shr-int/lit8 v0, v0, 0x1

    aget-short v1, p0, v0

    const v2, 0xffff

    and-int/2addr v1, v2

    if-ne p1, v1, :cond_1

    return v0

    :cond_1
    if-ge p1, v1, :cond_2

    add-int/lit8 p3, v0, -0x1

    goto :goto_0

    :cond_2
    add-int/lit8 p2, v0, 0x1

    goto :goto_0
.end method

.method public static a(IILe;)Le;
    .locals 2

    sget-object v0, Lw;->z:[S

    const/4 v1, 0x0

    aget-short v0, v0, v1

    add-int/lit8 v0, v0, 0x1

    mul-int v0, v0, p0

    add-int/2addr p1, v0

    if-nez p2, :cond_0

    new-instance p2, Le;

    invoke-direct {p2}, Le;-><init>()V

    :cond_0
    sget-object p0, Lw;->t:[[B

    aget-object p0, p0, v1

    iput-object p0, p2, Le;->a:[B

    sget-object p0, Lw;->u:[[S

    aget-object p0, p0, v1

    aget-short p0, p0, p1

    iput p0, p2, Le;->b:I

    sget-object p0, Lw;->u:[[S

    aget-object p0, p0, v1

    add-int/lit8 v0, p1, 0x1

    aget-short p0, p0, v0

    sget-object v0, Lw;->u:[[S

    aget-object v0, v0, v1

    aget-short p1, v0, p1

    sub-int/2addr p0, p1

    shr-int/lit8 p0, p0, 0x1

    int-to-short p0, p0

    iput-short p0, p2, Le;->c:S

    iput-byte v1, p2, Le;->d:B

    return-object p2
.end method

.method public static a(ILe;)Le;
    .locals 6

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    sget-object v3, Lw;->z:[S

    array-length v3, v3

    if-ge v1, v3, :cond_1

    sget-object v3, Lw;->z:[S

    aget-short v3, v3, v1

    add-int/2addr v2, v3

    if-ge p0, v2, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, -0x1

    :goto_1
    sget-object v3, Lw;->z:[S

    aget-short v3, v3, v1

    sub-int/2addr v2, v3

    sub-int/2addr p0, v2

    sget-object v2, Lw;->v:[B

    aget-byte v2, v2, v1

    if-nez p1, :cond_2

    new-instance p1, Le;

    invoke-direct {p1}, Le;-><init>()V

    :cond_2
    sget-object v3, Lw;->t:[[B

    aget-object v3, v3, v2

    iput-object v3, p1, Le;->a:[B

    sget-object v3, Lw;->u:[[S

    aget-object v3, v3, v2

    aget-short v3, v3, p0

    const v4, 0xffff

    and-int/2addr v3, v4

    iput v3, p1, Le;->b:I

    sget-object v3, Lw;->u:[[S

    aget-object v3, v3, v2

    add-int/lit8 v5, p0, 0x1

    aget-short v3, v3, v5

    and-int/2addr v3, v4

    sget-object v5, Lw;->u:[[S

    aget-object v2, v5, v2

    aget-short p0, v2, p0

    and-int/2addr p0, v4

    sub-int/2addr v3, p0

    int-to-short p0, v3

    iput-short p0, p1, Le;->c:S

    sget-object p0, Lw;->D:[B

    sget-byte v2, Lw;->G:B

    aget-byte p0, p0, v2

    sget-object v2, Lw;->w:[B

    aget-byte v1, v2, v1

    and-int/lit8 v1, v1, -0x40

    if-eqz v1, :cond_3

    goto :goto_2

    :cond_3
    move v0, p0

    :goto_2
    if-nez v0, :cond_4

    iget-short p0, p1, Le;->c:S

    shr-int/lit8 p0, p0, 0x1

    int-to-short p0, p0

    iput-short p0, p1, Le;->c:S

    :cond_4
    iput-byte v0, p1, Le;->d:B

    return-object p1
.end method

.method public static a()Ljava/lang/Object;
    .locals 1

    sget-object v0, Lw;->j:Ljava/lang/Object;

    return-object v0
.end method

.method public static a(Ljavax/microedition/lcdui/Image;[B)Ljava/lang/Object;
    .locals 16

    move-object/from16 v0, p1

    const/4 v1, 0x0

    aget-byte v2, v0, v1

    and-int/lit16 v3, v2, 0x80

    const/4 v4, 0x1

    if-eqz v3, :cond_0

    const/4 v3, 0x1

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_0
    and-int/lit8 v2, v2, 0x40

    if-eqz v2, :cond_1

    const/4 v2, 0x1

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    :goto_1
    const/4 v5, 0x0

    if-eqz v3, :cond_2

    new-instance v6, Ljava/lang/StringBuffer;

    invoke-direct {v6}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v6

    const-string v7, "loadFontChunk::detected rectangle font but support disabled, use SDKConfig to enable"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_2
    const/16 v6, 0xc

    new-array v7, v6, [B

    const/4 v8, 0x7

    invoke-static {v0, v4, v7, v1, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    aput-byte v1, v7, v8

    aget-byte v9, v7, v1

    const/16 v10, 0x8

    aput-byte v9, v7, v10

    const/16 v9, 0x9

    aget-byte v11, v7, v4

    aput-byte v11, v7, v9

    const/16 v9, 0xa

    const/4 v11, 0x2

    if-eqz v3, :cond_3

    aput-byte v11, v7, v9

    goto :goto_2

    :cond_3
    aput-byte v4, v7, v9

    :goto_2
    if-eqz v2, :cond_4

    aget-byte v2, v7, v9

    or-int/lit8 v2, v2, -0x80

    int-to-byte v2, v2

    aput-byte v2, v7, v9

    :cond_4
    invoke-static {v0, v10}, Lw;->a([BI)S

    move-result v2

    invoke-static {v0, v9}, Lw;->a([BI)S

    move-result v3

    new-array v9, v2, [S

    const/4 v12, 0x0

    :goto_3
    if-ge v12, v2, :cond_5

    invoke-static {v0, v6}, Lw;->a([BI)S

    move-result v13

    aput-short v13, v9, v12

    add-int/lit8 v6, v6, 0x2

    add-int/lit8 v12, v12, 0x1

    goto :goto_3

    :cond_5
    add-int/lit8 v12, v2, 0x1

    new-array v12, v12, [S

    const/4 v13, 0x0

    :goto_4
    if-ge v13, v2, :cond_6

    invoke-static {v0, v6}, Lw;->a([BI)S

    move-result v14

    aput-short v14, v12, v13

    add-int/lit8 v6, v6, 0x2

    add-int/lit8 v13, v13, 0x1

    goto :goto_4

    :cond_6
    const/4 v13, -0x1

    aput-short v13, v12, v2

    shl-int/lit8 v14, v2, 0x1

    const/4 v15, 0x6

    mul-int/lit8 v3, v3, 0x6

    add-int/2addr v14, v3

    new-array v3, v14, [B

    invoke-static {v0, v6, v3, v1, v14}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/16 v0, 0x100

    new-array v0, v0, [S

    const/4 v6, 0x0

    :goto_5
    const/16 v14, 0x80

    if-ge v6, v14, :cond_7

    add-int/lit8 v14, v2, -0x1

    invoke-static {v9, v6, v1, v14}, Lw;->a([SIII)I

    move-result v14

    int-to-short v14, v14

    aput-short v14, v0, v6

    add-int/lit8 v6, v6, 0x1

    int-to-short v6, v6

    goto :goto_5

    :cond_7
    const/16 v2, 0xb

    aput-byte v4, v7, v2

    new-array v2, v15, [Ljava/lang/Object;

    aput-object v7, v2, v1

    aput-object v9, v2, v4

    aput-object v0, v2, v11

    const/4 v0, 0x3

    aput-object v12, v2, v0

    const/4 v6, 0x4

    aput-object v3, v2, v6

    const/4 v3, 0x5

    aput-object v5, v2, v3

    aget-object v5, v2, v1

    aget-object v7, v2, v4

    aget-object v9, v2, v11

    aget-object v12, v2, v0

    aget-object v14, v2, v6

    aget-object v2, v2, v3

    const/16 p1, 0x3

    new-instance v0, Ljava/lang/Integer;

    invoke-direct {v0, v13}, Ljava/lang/Integer;-><init>(I)V

    new-array v10, v10, [Ljava/lang/Object;

    aput-object p0, v10, v1

    aput-object v5, v10, v4

    aput-object v7, v10, v11

    aput-object v9, v10, p1

    aput-object v12, v10, v6

    aput-object v14, v10, v3

    aput-object v2, v10, v15

    aput-object v0, v10, v8

    return-object v10
.end method

.method static a(S)S
    .locals 3

    sget-object v0, Lw;->r:[S

    sget-object v1, Lw;->r:[S

    array-length v1, v1

    add-int/lit8 v1, v1, -0x1

    const/4 v2, 0x0

    invoke-static {v0, p0, v2, v1}, Lw;->a([SIII)I

    move-result p0

    add-int/lit16 p0, p0, 0x80

    int-to-short p0, p0

    return p0
.end method

.method private static a(SI)S
    .locals 3

    if-nez p1, :cond_0

    sget-object p1, Lw;->p:[S

    sget-object v0, Lw;->o:[S

    sget-object v1, Lw;->o:[S

    array-length v1, v1

    add-int/lit8 v1, v1, -0x1

    const/4 v2, 0x0

    invoke-static {v0, p0, v2, v1}, Lw;->a([SIII)I

    move-result p0

    aget-short p0, p1, p0

    return p0

    :cond_0
    const/16 v0, 0x80

    if-lt p0, v0, :cond_2

    sget-object v0, Lw;->D:[B

    sget-byte v1, Lw;->G:B

    aget-byte v0, v0, v1

    if-ne p1, v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 p0, -0x1

    return p0

    :cond_2
    :goto_0
    sget-object p1, Lw;->p:[S

    sget-object v0, Lw;->n:[S

    aget-short p0, v0, p0

    const v0, 0xffff

    and-int/2addr p0, v0

    aget-short p0, p1, p0

    return p0
.end method

.method static a([BI)S
    .locals 1

    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x8

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    or-int/2addr p0, v0

    int-to-short p0, p0

    return p0
.end method

.method private static a(B)V
    .locals 6

    const/4 v0, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x1

    const/4 v3, 0x0

    :goto_0
    if-ge v2, p0, :cond_1

    sget v4, Lw;->E:I

    shl-int v5, v1, v2

    and-int/2addr v4, v5

    if-eqz v4, :cond_0

    add-int/lit8 v3, v3, 0x1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    sget-object p0, Lw;->r:[S

    const/16 v2, 0x80

    if-nez p0, :cond_2

    new-array p0, v2, [S

    sput-object p0, Lw;->r:[S

    :cond_2
    :try_start_0
    sget-object p0, Lw;->h:Ljavax/microedition/midlet/MIDlet;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    new-instance v4, Ljava/lang/StringBuffer;

    invoke-direct {v4}, Ljava/lang/StringBuffer;-><init>()V

    const-string v5, "/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    sget-object v5, Lw;->M:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    const-string v5, "charmap"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljavax/microedition/lcdui/ResourceLoader;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    shl-int/lit8 v3, v3, 0x8

    int-to-long v3, v3

    invoke-virtual {p0, v3, v4}, Ljava/io/InputStream;->skip(J)J

    const/4 v3, 0x0

    :goto_1
    if-ge v3, v2, :cond_3

    sget-object v4, Lw;->J:[B

    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result v5

    int-to-byte v5, v5

    aput-byte v5, v4, v0

    sget-object v4, Lw;->J:[B

    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result v5

    int-to-byte v5, v5

    aput-byte v5, v4, v1

    sget-object v4, Lw;->r:[S

    sget-object v5, Lw;->J:[B

    invoke-static {v5, v0}, Lw;->a([BI)S

    move-result v5

    aput-short v5, v4, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_3
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception p0

    :goto_2
    sget-object p0, Lw;->j:Ljava/lang/Object;

    if-eqz p0, :cond_4

    sget-object p0, Lw;->m:[B

    const/16 v0, 0xa

    aget-byte p0, p0, v0

    and-int/lit8 p0, p0, 0x4

    if-nez p0, :cond_4

    invoke-static {}, Lw;->e()V

    :cond_4
    return-void
.end method

.method public static a(IIIIIII)V
    .locals 1

    sget-object v0, Lw;->K:Ljavax/microedition/lcdui/Graphics;

    invoke-virtual {v0, p6}, Ljavax/microedition/lcdui/Graphics;->setColor(I)V

    move p6, p5

    move p5, p4

    move p4, p3

    move p3, p2

    move p2, p1

    move p1, p0

    sget-object p0, Lw;->K:Ljavax/microedition/lcdui/Graphics;

    invoke-virtual/range {p0 .. p6}, Ljavax/microedition/lcdui/Graphics;->fillTriangle(IIIIII)V

    return-void
.end method

.method public static a(Le;III)V
    .locals 6

    const/4 v1, 0x0

    invoke-virtual {p0}, Le;->b()I

    move-result v2

    move-object v0, p0

    move v3, p1

    move v4, p2

    move v5, p3

    invoke-static/range {v0 .. v5}, Lw;->a(Le;IIIII)V

    return-void
.end method

.method private static a(Le;IIIII)V
    .locals 32

    sget-object v0, Lw;->m:[B

    const/4 v1, 0x3

    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    invoke-static {}, Lw;->c()I

    move-result v2

    sget-object v3, Lw;->m:[B

    const/16 v4, 0x8

    aget-byte v3, v3, v4

    sget-object v5, Lw;->m:[B

    const/16 v6, 0x9

    aget-byte v5, v5, v6

    sget v6, Lw;->l:I

    const/4 v7, 0x0

    const/4 v8, 0x1

    const/4 v9, -0x1

    if-eq v6, v9, :cond_0

    const/4 v6, 0x1

    goto :goto_0

    :cond_0
    const/4 v6, 0x0

    :goto_0
    sget-object v10, Lw;->m:[B

    const/16 v11, 0xa

    aget-byte v10, v10, v11

    const/4 v11, 0x2

    and-int/2addr v10, v11

    if-eqz v10, :cond_1

    const/4 v10, 0x1

    goto :goto_1

    :cond_1
    const/4 v10, 0x0

    :goto_1
    sget v12, Lw;->f:I

    and-int v12, p5, v12

    if-eqz v12, :cond_2

    invoke-static/range {p0 .. p2}, Lw;->a(Le;II)I

    move-result v12

    :goto_2
    rsub-int/lit8 v12, v12, 0x0

    goto :goto_3

    :cond_2
    sget v12, Lw;->c:I

    and-int v12, p5, v12

    if-eqz v12, :cond_3

    invoke-static/range {p0 .. p2}, Lw;->a(Le;II)I

    move-result v12

    shr-int/2addr v12, v8

    goto :goto_2

    :cond_3
    const/4 v12, 0x0

    :goto_3
    sget v13, Lw;->i:I

    and-int v13, p5, v13

    if-eqz v13, :cond_4

    rsub-int/lit8 v13, v0, 0x0

    goto :goto_4

    :cond_4
    sget v13, Lw;->b:I

    and-int v13, p5, v13

    if-eqz v13, :cond_5

    rsub-int/lit8 v13, v2, 0x0

    goto :goto_4

    :cond_5
    const/4 v13, 0x0

    :goto_4
    if-ne v3, v8, :cond_6

    add-int v12, p3, v12

    add-int v13, p4, v13

    goto :goto_6

    :cond_6
    const/4 v14, 0x4

    if-ne v3, v14, :cond_7

    sub-int v12, p3, v12

    sub-int v13, p4, v13

    goto :goto_6

    :cond_7
    if-ne v3, v11, :cond_8

    sub-int v13, p3, v13

    add-int v12, p4, v12

    :goto_5
    move/from16 v31, v13

    move v13, v12

    move/from16 v12, v31

    goto :goto_6

    :cond_8
    if-ne v3, v4, :cond_9

    sub-int v13, p3, v13

    sub-int v12, p4, v12

    goto :goto_5

    :cond_9
    move/from16 v12, p3

    move/from16 v13, p4

    :goto_6
    sget-object v14, Lw;->H:[I

    aput v12, v14, v7

    sget-object v12, Lw;->H:[I

    aput v13, v12, v8

    invoke-virtual/range {p0 .. p0}, Le;->c()I

    move-result v12

    and-int/lit8 v13, v3, 0x5

    if-eqz v13, :cond_a

    and-int/lit8 v13, v3, 0x4

    shr-int/2addr v13, v8

    goto :goto_7

    :cond_a
    and-int/lit8 v13, v5, 0x1

    shl-int/2addr v13, v8

    not-int v14, v5

    and-int/2addr v14, v11

    shr-int/2addr v14, v8

    add-int/2addr v13, v14

    :goto_7
    int-to-byte v13, v13

    and-int/lit8 v14, v3, 0xa

    if-eqz v14, :cond_b

    and-int/2addr v3, v4

    shr-int/2addr v3, v11

    goto :goto_8

    :cond_b
    and-int/lit8 v3, v5, 0x2

    not-int v4, v5

    and-int/2addr v4, v8

    add-int/2addr v3, v4

    :goto_8
    int-to-byte v3, v3

    sget-object v4, Lw;->K:Ljavax/microedition/lcdui/Graphics;

    invoke-virtual {v4}, Ljavax/microedition/lcdui/Graphics;->getColor()I

    move-result v4

    move/from16 v5, p1

    :goto_9
    add-int v14, p1, p2

    if-ge v5, v14, :cond_13

    move-object/from16 v15, p0

    const/16 v16, 0x3

    invoke-virtual {v15, v5}, Le;->b(I)S

    move-result v1

    const/16 v17, 0x0

    const/16 v7, 0xad

    if-ne v1, v7, :cond_d

    add-int/lit8 v14, v14, -0x1

    if-ne v5, v14, :cond_c

    goto :goto_a

    :cond_c
    move/from16 v18, v0

    const/16 v19, 0x1

    const/16 v20, 0x2

    goto/16 :goto_e

    :cond_d
    :goto_a
    invoke-static {v1, v12}, Lw;->a(SI)S

    move-result v7

    invoke-static {v7}, Lw;->c(S)I

    move-result v14

    if-ne v7, v9, :cond_f

    const/16 v7, 0x20

    if-eq v1, v7, :cond_e

    sget-object v1, Lw;->K:Ljavax/microedition/lcdui/Graphics;

    const v7, 0xff00

    invoke-virtual {v1, v7}, Ljavax/microedition/lcdui/Graphics;->setColor(I)V

    sget-object v1, Lw;->K:Ljavax/microedition/lcdui/Graphics;

    sget-object v7, Lw;->H:[I

    aget v7, v7, v17

    sget-object v18, Lw;->H:[I

    const/16 v19, 0x1

    aget v8, v18, v19

    invoke-virtual {v1, v7, v8, v14, v2}, Ljavax/microedition/lcdui/Graphics;->fillRect(IIII)V

    sget-object v1, Lw;->K:Ljavax/microedition/lcdui/Graphics;

    const/high16 v7, 0xff0000

    invoke-virtual {v1, v7}, Ljavax/microedition/lcdui/Graphics;->setColor(I)V

    sget-object v1, Lw;->K:Ljavax/microedition/lcdui/Graphics;

    sget-object v7, Lw;->H:[I

    aget v7, v7, v17

    sget-object v8, Lw;->H:[I

    aget v8, v8, v19

    sget-object v18, Lw;->H:[I

    aget v18, v18, v17

    add-int v9, v18, v14

    sget-object v18, Lw;->H:[I

    aget v18, v18, v19

    const/16 v20, 0x2

    add-int v11, v18, v2

    invoke-virtual {v1, v7, v8, v9, v11}, Ljavax/microedition/lcdui/Graphics;->drawLine(IIII)V

    sget-object v1, Lw;->K:Ljavax/microedition/lcdui/Graphics;

    sget-object v7, Lw;->H:[I

    aget v7, v7, v17

    sget-object v8, Lw;->H:[I

    aget v8, v8, v19

    add-int/2addr v8, v2

    sget-object v9, Lw;->H:[I

    aget v9, v9, v17

    add-int/2addr v9, v14

    sget-object v11, Lw;->H:[I

    aget v11, v11, v19

    invoke-virtual {v1, v7, v8, v9, v11}, Ljavax/microedition/lcdui/Graphics;->drawLine(IIII)V

    goto :goto_b

    :cond_e
    const/16 v19, 0x1

    const/16 v20, 0x2

    :goto_b
    sget-object v1, Lw;->H:[I

    invoke-static {v1, v14}, Lw;->a([II)V

    move/from16 v18, v0

    goto/16 :goto_e

    :cond_f
    const/16 v19, 0x1

    const/16 v20, 0x2

    add-int/lit8 v7, v7, 0x1

    int-to-short v1, v7

    sget-object v7, Lw;->q:[B

    add-int/lit8 v8, v1, 0x1

    int-to-short v8, v8

    aget-byte v1, v7, v1

    and-int/lit16 v1, v1, 0xff

    const/4 v7, 0x0

    :goto_c
    if-ge v7, v1, :cond_12

    if-nez v10, :cond_11

    sget-object v9, Lw;->q:[B

    add-int/lit8 v11, v8, 0x1

    int-to-short v11, v11

    aget-byte v8, v9, v8

    and-int/lit16 v8, v8, 0xff

    sget-object v9, Lw;->q:[B

    move/from16 v18, v0

    add-int/lit8 v0, v11, 0x1

    int-to-short v0, v0

    aget-byte v9, v9, v11

    and-int/lit16 v9, v9, 0xff

    sget-object v11, Lw;->q:[B

    move/from16 v21, v0

    add-int/lit8 v0, v21, 0x1

    int-to-short v0, v0

    aget-byte v11, v11, v21

    sget-object v21, Lw;->q:[B

    move/from16 v22, v0

    add-int/lit8 v0, v22, 0x1

    int-to-short v0, v0

    aget-byte v21, v21, v22

    sget-object v22, Lw;->q:[B

    move/from16 v23, v0

    add-int/lit8 v0, v23, 0x1

    int-to-short v0, v0

    move/from16 v24, v0

    aget-byte v0, v22, v23

    and-int/lit16 v0, v0, 0xff

    sget-object v22, Lw;->q:[B

    move/from16 v25, v0

    add-int/lit8 v0, v24, 0x1

    int-to-short v0, v0

    move/from16 p3, v0

    aget-byte v0, v22, v24

    and-int/lit16 v0, v0, 0xff

    sget-object v22, Lw;->I:[I

    aput v11, v22, v17

    sget-object v22, Lw;->I:[I

    sub-int v23, v21, v18

    aput v23, v22, v19

    sget-object v22, Lw;->I:[I

    neg-int v11, v11

    sub-int v11, v11, v25

    aput v11, v22, v20

    sget-object v11, Lw;->I:[I

    sub-int v21, v18, v21

    sub-int v21, v21, v0

    aput v21, v11, v16

    sget-object v11, Lw;->H:[I

    aget v11, v11, v17

    sget-object v21, Lw;->I:[I

    aget v21, v21, v13

    add-int v28, v11, v21

    sget-object v11, Lw;->H:[I

    aget v11, v11, v19

    sget-object v21, Lw;->I:[I

    aget v21, v21, v3

    add-int v29, v11, v21

    if-nez v6, :cond_10

    sget-object v11, Lw;->k:Ljava/lang/Object;

    move-object/from16 v22, v11

    check-cast v22, Ljavax/microedition/lcdui/Image;

    sget-object v11, Lw;->m:[B

    const/16 v21, 0x7

    aget-byte v27, v11, v21

    sget-object v21, Lw;->K:Ljavax/microedition/lcdui/Graphics;

    const/16 v30, 0x0

    move/from16 v26, v0

    move/from16 v23, v8

    move/from16 v24, v9

    invoke-virtual/range {v21 .. v30}, Ljavax/microedition/lcdui/Graphics;->drawRegion(Ljavax/microedition/lcdui/Image;IIIIIIII)V

    :cond_10
    move/from16 v8, p3

    goto :goto_d

    :cond_11
    move/from16 v18, v0

    :goto_d
    add-int/lit8 v7, v7, 0x1

    move/from16 v0, v18

    goto/16 :goto_c

    :cond_12
    move/from16 v18, v0

    sget-object v0, Lw;->H:[I

    invoke-static {v0, v14}, Lw;->a([II)V

    :goto_e
    add-int/lit8 v5, v5, 0x1

    move/from16 v0, v18

    const/4 v1, 0x3

    const/4 v7, 0x0

    const/4 v8, 0x1

    const/4 v9, -0x1

    const/4 v11, 0x2

    goto/16 :goto_9

    :cond_13
    sget-object v0, Lw;->K:Ljavax/microedition/lcdui/Graphics;

    invoke-virtual {v0, v4}, Ljavax/microedition/lcdui/Graphics;->setColor(I)V

    return-void
.end method

.method public static a(Le;[SIIIII)V
    .locals 14

    invoke-static {}, Lw;->c()I

    move-result v0

    sget v1, Lw;->d:I

    and-int v1, p6, v1

    const/4 v2, 0x1

    const/4 v3, 0x2

    const/4 v4, 0x0

    if-eqz v1, :cond_0

    aget-short v1, p1, v4

    mul-int v1, v1, v0

    sget-object v5, Lw;->m:[B

    aget-byte v5, v5, v3

    sub-int/2addr v1, v5

    shr-int/2addr v1, v2

    sget v5, Lw;->d:I

    :goto_0
    xor-int v5, p6, v5

    goto :goto_1

    :cond_0
    sget v1, Lw;->b:I

    and-int v1, p6, v1

    if-eqz v1, :cond_1

    aget-short v1, p1, v4

    mul-int v1, v1, v0

    sget-object v5, Lw;->m:[B

    aget-byte v5, v5, v3

    sub-int/2addr v1, v5

    sget v5, Lw;->b:I

    goto :goto_0

    :cond_1
    move/from16 v5, p6

    const/4 v1, 0x0

    :goto_1
    sget v6, Lw;->a:I

    or-int v12, v5, v6

    sget-object v5, Lw;->m:[B

    const/16 v6, 0x9

    aget-byte v5, v5, v6

    if-ne v5, v2, :cond_2

    sub-int v1, p4, v1

    :goto_2
    move v5, v0

    const/4 v6, 0x0

    move/from16 v0, p5

    goto :goto_4

    :cond_2
    sget-object v5, Lw;->m:[B

    aget-byte v5, v5, v6

    const/4 v7, 0x4

    if-ne v5, v7, :cond_3

    add-int v1, p4, v1

    neg-int v0, v0

    goto :goto_2

    :cond_3
    sget-object v5, Lw;->m:[B

    aget-byte v5, v5, v6

    if-ne v5, v3, :cond_4

    sub-int v1, p5, v1

    goto :goto_3

    :cond_4
    add-int v1, p5, v1

    neg-int v0, v0

    :goto_3
    move v6, v0

    move v0, v1

    const/4 v5, 0x0

    move/from16 v1, p4

    :goto_4
    aget-short v4, p1, v4

    const v13, 0xffff

    and-int/2addr v4, v13

    add-int/2addr v4, v3

    aget-short v3, p1, v4

    move v11, v0

    move v10, v1

    move/from16 v0, p2

    :goto_5
    add-int v1, p2, p3

    if-ge v0, v1, :cond_7

    aget-short v1, p1, v0

    and-int v8, v1, v13

    add-int/lit8 v0, v0, 0x1

    aget-short v1, p1, v0

    and-int/2addr v1, v13

    sub-int/2addr v1, v8

    aget-short v4, p1, v0

    and-int/2addr v4, v13

    sub-int/2addr v4, v2

    invoke-virtual {p0, v4}, Le;->b(I)S

    move-result v4

    if-eq v4, v3, :cond_5

    const/16 v7, 0x20

    if-ne v4, v7, :cond_6

    :cond_5
    add-int/lit8 v1, v1, -0x1

    :cond_6
    move-object v7, p0

    move v9, v1

    invoke-static/range {v7 .. v12}, Lw;->a(Le;IIIII)V

    add-int/2addr v10, v5

    add-int/2addr v11, v6

    goto :goto_5

    :cond_7
    return-void
.end method

.method public static a(Ljava/lang/Object;)V
    .locals 4

    const/4 v0, 0x0

    sput-object v0, Lw;->j:Ljava/lang/Object;

    sput-object v0, Lw;->m:[B

    sput-object v0, Lw;->k:Ljava/lang/Object;

    sput-object v0, Lw;->o:[S

    sput-object v0, Lw;->n:[S

    sput-object v0, Lw;->p:[S

    sput-object v0, Lw;->q:[B

    if-eqz p0, :cond_0

    move-object v0, p0

    check-cast v0, [Ljava/lang/Object;

    const/4 v1, 0x1

    aget-object v2, v0, v1

    check-cast v2, [B

    sput-object v2, Lw;->m:[B

    const/4 v2, 0x0

    aget-object v2, v0, v2

    sput-object v2, Lw;->k:Ljava/lang/Object;

    const/4 v2, 0x7

    aget-object v2, v0, v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    sput v2, Lw;->l:I

    const/4 v2, 0x2

    aget-object v2, v0, v2

    check-cast v2, [S

    sput-object v2, Lw;->o:[S

    const/4 v2, 0x3

    aget-object v2, v0, v2

    check-cast v2, [S

    sput-object v2, Lw;->n:[S

    const/4 v2, 0x4

    aget-object v2, v0, v2

    check-cast v2, [S

    sput-object v2, Lw;->p:[S

    const/4 v2, 0x5

    aget-object v0, v0, v2

    check-cast v0, [B

    sput-object v0, Lw;->q:[B

    sget-object v0, Lw;->D:[B

    if-eqz v0, :cond_0

    sget-object v0, Lw;->m:[B

    const/16 v2, 0xb

    aget-byte v0, v0, v2

    sget-object v2, Lw;->D:[B

    sget-byte v3, Lw;->G:B

    aget-byte v2, v2, v3

    if-eq v0, v2, :cond_0

    sget-object v0, Lw;->D:[B

    sget-byte v2, Lw;->G:B

    aget-byte v0, v0, v2

    if-le v0, v1, :cond_0

    invoke-static {}, Lw;->e()V

    :cond_0
    sput-object p0, Lw;->j:Ljava/lang/Object;

    return-void
.end method

.method public static a(Ljava/lang/String;)V
    .locals 1

    :try_start_0
    sget-object v0, Lw;->h:Ljavax/microedition/midlet/MIDlet;

    invoke-virtual {v0, p0}, Ljavax/microedition/midlet/MIDlet;->platformRequest(Ljava/lang/String;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    :goto_0
    :try_start_1
    sget-object p0, Lw;->h:Ljavax/microedition/midlet/MIDlet;

    invoke-virtual {p0}, Ljavax/microedition/midlet/MIDlet;->notifyDestroyed()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    return-void

    :catch_1
    move-exception p0

    return-void
.end method

.method public static a(Ljavax/microedition/lcdui/Graphics;)V
    .locals 1

    const/4 v0, 0x0

    sput-object v0, Lw;->K:Ljavax/microedition/lcdui/Graphics;

    sput-object p0, Lw;->K:Ljavax/microedition/lcdui/Graphics;

    return-void
.end method

.method public static a(Ljavax/microedition/midlet/MIDlet;)V
    .locals 0

    sput-object p0, Lw;->h:Ljavax/microedition/midlet/MIDlet;

    return-void
.end method

.method private static a([II)V
    .locals 5

    sget-object v0, Lw;->m:[B

    const/16 v1, 0x8

    aget-byte v0, v0, v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v0, v3, :cond_0

    aget v0, p0, v2

    add-int/2addr v0, p1

    aput v0, p0, v2

    return-void

    :cond_0
    sget-object v0, Lw;->m:[B

    aget-byte v0, v0, v1

    const/4 v4, 0x4

    if-ne v0, v4, :cond_1

    aget v0, p0, v2

    sub-int/2addr v0, p1

    aput v0, p0, v2

    return-void

    :cond_1
    sget-object v0, Lw;->m:[B

    aget-byte v0, v0, v1

    const/4 v2, 0x2

    if-ne v0, v2, :cond_2

    aget v0, p0, v3

    add-int/2addr v0, p1

    aput v0, p0, v3

    return-void

    :cond_2
    sget-object v0, Lw;->m:[B

    aget-byte v0, v0, v1

    if-ne v0, v1, :cond_3

    aget v0, p0, v3

    sub-int/2addr v0, p1

    aput v0, p0, v3

    :cond_3
    return-void
.end method

.method public static a(Le;[SIS)[S
    .locals 17

    invoke-virtual/range {p0 .. p0}, Le;->b()I

    move-result v0

    const/16 v1, 0x32

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez p1, :cond_1

    sget-object v4, Lw;->s:[S

    if-nez v4, :cond_0

    new-array v4, v1, [S

    sput-object v4, Lw;->s:[S

    :cond_0
    sget-object v4, Lw;->s:[S

    const/4 v5, 0x1

    goto :goto_0

    :cond_1
    move-object/from16 v4, p1

    const/4 v5, 0x0

    :goto_0
    invoke-virtual/range {p0 .. p0}, Le;->c()I

    move-result v6

    aput-short v3, v4, v2

    const/4 v7, -0x1

    const/4 v8, 0x0

    const/4 v9, 0x2

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, -0x1

    :goto_1
    const/16 v13, 0x7c

    if-ge v8, v0, :cond_a

    move-object/from16 v14, p0

    invoke-virtual {v14, v8}, Le;->b(I)S

    move-result v15

    const/16 p3, 0x32

    add-int/lit8 v1, v9, 0x3

    const/16 p1, 0x2

    array-length v2, v4

    if-lt v1, v2, :cond_2

    if-eqz v5, :cond_2

    array-length v1, v4

    add-int/lit8 v1, v1, 0x32

    new-array v1, v1, [S

    sput-object v1, Lw;->s:[S

    sget-object v1, Lw;->s:[S

    array-length v2, v4

    invoke-static {v4, v3, v1, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    sget-object v1, Lw;->s:[S

    move-object v4, v1

    :cond_2
    if-ne v15, v13, :cond_3

    add-int/lit8 v1, v9, 0x1

    add-int/lit8 v2, v8, 0x1

    int-to-short v2, v2

    aput-short v2, v4, v9

    move/from16 v3, p2

    move v9, v1

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, -0x1

    const/16 v16, 0x0

    goto :goto_5

    :cond_3
    invoke-static {v15, v6}, Lw;->a(SI)S

    move-result v1

    invoke-static {v1}, Lw;->c(S)I

    move-result v1

    add-int/2addr v10, v1

    add-int/2addr v11, v1

    const/16 v2, 0xad

    const/16 v13, 0x20

    move/from16 v3, p2

    const/16 v16, 0x0

    if-le v10, v3, :cond_7

    if-ne v12, v7, :cond_4

    add-int/lit8 v2, v9, 0x1

    int-to-short v10, v8

    aput-short v10, v4, v9

    move v10, v1

    move v9, v2

    goto :goto_4

    :cond_4
    add-int/lit8 v1, v9, 0x1

    add-int/lit8 v12, v12, 0x1

    int-to-short v10, v12

    aput-short v10, v4, v9

    if-eq v15, v13, :cond_6

    if-ne v15, v2, :cond_5

    goto :goto_2

    :cond_5
    const/4 v12, -0x1

    goto :goto_3

    :cond_6
    :goto_2
    move v12, v8

    :goto_3
    move v9, v1

    move v10, v11

    goto :goto_4

    :cond_7
    if-eq v15, v13, :cond_8

    if-ne v15, v2, :cond_9

    :cond_8
    move v12, v8

    :goto_4
    const/4 v11, 0x0

    :cond_9
    :goto_5
    add-int/lit8 v8, v8, 0x1

    const/16 v1, 0x32

    const/4 v3, 0x0

    goto :goto_1

    :cond_a
    const/16 p1, 0x2

    const/16 v16, 0x0

    add-int/lit8 v1, v9, -0x1

    int-to-short v1, v1

    aput-short v1, v4, v16

    int-to-short v0, v0

    aput-short v0, v4, v9

    add-int/lit8 v0, v9, 0x1

    aput-short v13, v4, v0

    if-eqz v5, :cond_b

    add-int/lit8 v9, v9, 0x2

    new-array v0, v9, [S

    const/4 v1, 0x0

    invoke-static {v4, v1, v0, v1, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move-object v4, v0

    :cond_b
    return-object v4
.end method

.method public static b()I
    .locals 2

    sget-object v0, Lw;->m:[B

    const/4 v1, 0x2

    aget-byte v0, v0, v1

    return v0
.end method

.method static b(S)S
    .locals 1

    sget-object v0, Lw;->r:[S

    add-int/lit8 p0, p0, -0x80

    aget-short p0, v0, p0

    return p0
.end method

.method public static b(I)Z
    .locals 5

    sget-byte v0, Lw;->G:B

    sget-object v1, Lw;->g:[Ljava/lang/String;

    if-eqz v1, :cond_0

    if-ltz p0, :cond_0

    sget-object v1, Lw;->g:[Ljava/lang/String;

    array-length v1, v1

    if-ge p0, v1, :cond_0

    int-to-byte v1, p0

    sput-byte v1, Lw;->G:B

    :cond_0
    sget-byte v1, Lw;->G:B

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eq v1, v0, :cond_3

    sput-boolean v3, Lw;->L:Z

    const/4 v1, 0x1

    :goto_0
    sget-object v4, Lw;->v:[B

    array-length v4, v4

    if-ge v1, v4, :cond_2

    invoke-static {v1}, Lw;->d(I)Z

    move-result v4

    if-eqz v4, :cond_1

    sget-object v4, Lw;->w:[B

    aget-byte v4, v4, v1

    and-int/lit8 v4, v4, 0x40

    if-nez v4, :cond_1

    invoke-static {v1}, Lw;->a(I)I

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    sput-boolean v2, Lw;->L:Z

    sget-object v1, Lw;->D:[B

    sget-byte v4, Lw;->G:B

    aget-byte v1, v1, v4

    sget-object v4, Lw;->D:[B

    aget-byte v0, v4, v0

    if-eq v1, v0, :cond_3

    sget-object v0, Lw;->D:[B

    sget-byte v1, Lw;->G:B

    aget-byte v0, v0, v1

    if-le v0, v3, :cond_3

    sget-object v0, Lw;->D:[B

    sget-byte v1, Lw;->G:B

    aget-byte v0, v0, v1

    invoke-static {v0}, Lw;->a(B)V

    :cond_3
    sget-byte v0, Lw;->G:B

    if-ne v0, p0, :cond_4

    return v3

    :cond_4
    return v2
.end method

.method public static c()I
    .locals 3

    sget-object v0, Lw;->m:[B

    const/4 v1, 0x3

    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    sget-object v1, Lw;->m:[B

    const/4 v2, 0x4

    aget-byte v1, v1, v2

    and-int/lit16 v1, v1, 0xff

    add-int/2addr v0, v1

    sget-object v1, Lw;->m:[B

    const/4 v2, 0x2

    aget-byte v1, v1, v2

    add-int/2addr v0, v1

    return v0
.end method

.method public static c(I)I
    .locals 14

    sget-object v0, Lw;->g:[Ljava/lang/String;

    array-length v0, v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    return v1

    :cond_0
    sget-object v0, Lw;->h:Ljavax/microedition/midlet/MIDlet;

    const-string v3, "Force-Locale"

    invoke-virtual {v0, v3}, Ljavax/microedition/midlet/MIDlet;->getAppProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v3, Lw;->g:[Ljava/lang/String;

    array-length v3, v3

    new-array v4, v3, [Ljava/lang/String;

    sget-object v5, Lw;->g:[Ljava/lang/String;

    invoke-static {v5, v1, v4, v1, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/4 v5, -0x1

    if-ne p0, v5, :cond_e

    const/4 v6, 0x3

    const/4 v7, 0x4

    const/4 v8, 0x2

    if-nez v0, :cond_1

    :goto_0
    const/4 v9, 0x2

    goto :goto_1

    :cond_1
    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v9

    if-ge v9, v8, :cond_2

    goto :goto_0

    :cond_2
    const-string v9, "menu"

    invoke-virtual {v0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_3

    const/4 v9, 0x1

    goto :goto_1

    :cond_3
    const-string v9, "auto-"

    invoke-virtual {v0, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_4

    const/4 v9, 0x5

    invoke-virtual {v0, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    const/4 v9, 0x3

    goto :goto_1

    :cond_4
    const/4 v9, 0x4

    :goto_1
    const/4 v10, 0x0

    :goto_2
    if-ge v10, v3, :cond_8

    aget-object v11, v4, v10

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v11

    if-le v11, v8, :cond_7

    aget-object v11, v4, v10

    invoke-virtual {v11, v1, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v11

    const/4 v12, 0x0

    :goto_3
    if-ge v12, v3, :cond_6

    if-eq v10, v12, :cond_5

    aget-object v13, v4, v12

    invoke-virtual {v13, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_5

    goto :goto_4

    :cond_5
    add-int/lit8 v12, v12, 0x1

    goto :goto_3

    :cond_6
    aput-object v11, v4, v10

    :cond_7
    :goto_4
    add-int/lit8 v10, v10, 0x1

    goto :goto_2

    :cond_8
    if-eq v9, v8, :cond_9

    if-eq v9, v6, :cond_9

    if-ne v9, v2, :cond_a

    :cond_9
    invoke-static {v4}, Lw;->a([Ljava/lang/String;)B

    move-result p0

    if-ne v9, v2, :cond_a

    if-ltz p0, :cond_a

    rsub-int/lit8 p0, p0, -0x1

    :cond_a
    if-eq v9, v7, :cond_b

    if-ne v9, v6, :cond_d

    if-ne p0, v5, :cond_d

    :cond_b
    :goto_5
    if-ge v1, v3, :cond_d

    aget-object v2, v4, v1

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_c

    move p0, v1

    goto :goto_6

    :cond_c
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    :cond_d
    :goto_6
    if-ne v9, v7, :cond_e

    if-ne p0, v5, :cond_e

    invoke-static {v4}, Lw;->a([Ljava/lang/String;)B

    move-result p0

    :cond_e
    return p0
.end method

.method private static c(S)I
    .locals 3

    sget-object v0, Lw;->m:[B

    const/4 v1, 0x6

    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    const/4 v1, -0x1

    if-ne p0, v1, :cond_0

    sget-object p0, Lw;->m:[B

    const/4 v1, 0x5

    aget-byte p0, p0, v1

    :goto_0
    and-int/lit16 p0, p0, 0xff

    add-int/2addr p0, v0

    return p0

    :cond_0
    sget-object v1, Lw;->q:[B

    const v2, 0xffff

    and-int/2addr p0, v2

    aget-byte p0, v1, p0

    goto :goto_0
.end method

.method public static d()I
    .locals 1

    sget-byte v0, Lw;->G:B

    return v0
.end method

.method private static d(I)Z
    .locals 2

    sget-object v0, Lw;->v:[B

    aget-byte v0, v0, p0

    sget-object v1, Lw;->t:[[B

    aget-object v1, v1, v0

    if-eqz v1, :cond_0

    sget-object v1, Lw;->C:[B

    aget-byte v0, v1, v0

    if-ne v0, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private static e()V
    .locals 6

    const/16 v0, 0x80

    :goto_0
    const/16 v1, 0x100

    if-ge v0, v1, :cond_0

    sget-object v1, Lw;->n:[S

    sget-object v2, Lw;->o:[S

    invoke-static {v0}, Lw;->b(S)S

    move-result v3

    sget-object v4, Lw;->o:[S

    array-length v4, v4

    add-int/lit8 v4, v4, -0x1

    const/4 v5, 0x0

    invoke-static {v2, v3, v5, v4}, Lw;->a([SIII)I

    move-result v2

    int-to-short v2, v2

    aput-short v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    int-to-short v0, v0

    goto :goto_0

    :cond_0
    sget-object v0, Lw;->m:[B

    sget-object v1, Lw;->D:[B

    sget-byte v2, Lw;->G:B

    aget-byte v1, v1, v2

    const/16 v2, 0xb

    aput-byte v1, v0, v2

    return-void
.end method
