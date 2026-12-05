.class public final Lag;
.super Ljava/lang/Object;

# interfaces
.implements Lg;
.implements Li;
.implements Lj;
.implements Ll;
.implements Ln;
.implements Lo;
.implements Lq;
.implements Ls;


# instance fields
.field private A:[B

.field private c:[Ljava/lang/Object;

.field private d:[B

.field private e:[S

.field private y:[B

.field private z:[B


# direct methods
.method public constructor <init>()V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x64

    new-array v1, v0, [Ljava/lang/Object;

    iput-object v1, p0, Lag;->c:[Ljava/lang/Object;

    new-array v1, v0, [B

    iput-object v1, p0, Lag;->d:[B

    new-array v1, v0, [S

    iput-object v1, p0, Lag;->e:[S

    const/4 v1, 0x7

    new-array v2, v1, [B

    iput-object v2, p0, Lag;->y:[B

    new-array v2, v1, [B

    iput-object v2, p0, Lag;->z:[B

    new-array v1, v1, [B

    iput-object v1, p0, Lag;->A:[B

    iget-object v1, p0, Lag;->e:[S

    const/4 v2, -0x1

    invoke-static {v1, v2}, Laf;->a([SI)V

    iget-object v1, p0, Lag;->y:[B

    const/4 v2, 0x0

    invoke-static {v1, v2}, Laf;->a([BI)V

    iget-object v1, p0, Lag;->z:[B

    invoke-static {v1, v0}, Laf;->a([BI)V

    iget-object v0, p0, Lag;->A:[B

    invoke-static {v0, v2}, Laf;->a([BI)V

    return-void
.end method

.method public static a(Ljavax/microedition/m3g/Node;)V
    .locals 3

    :goto_0
    instance-of v0, p0, Ljavax/microedition/m3g/Group;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    check-cast p0, Ljavax/microedition/m3g/Group;

    invoke-virtual {p0, v1}, Ljavax/microedition/m3g/Group;->getChild(I)Ljavax/microedition/m3g/Node;

    move-result-object p0

    goto :goto_0

    :cond_0
    check-cast p0, Ljavax/microedition/m3g/Mesh;

    invoke-virtual {p0, v1}, Ljavax/microedition/m3g/Mesh;->getAppearance(I)Ljavax/microedition/m3g/Appearance;

    move-result-object v0

    invoke-virtual {v0}, Ljavax/microedition/m3g/Object3D;->duplicate()Ljavax/microedition/m3g/Object3D;

    move-result-object v0

    check-cast v0, Ljavax/microedition/m3g/Appearance;

    invoke-virtual {v0, v1}, Ljavax/microedition/m3g/Appearance;->getTexture(I)Ljavax/microedition/m3g/Texture2D;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Ljavax/microedition/m3g/Object3D;->duplicate()Ljavax/microedition/m3g/Object3D;

    move-result-object v2

    check-cast v2, Ljavax/microedition/m3g/Texture2D;

    invoke-virtual {v0, v1, v2}, Ljavax/microedition/m3g/Appearance;->setTexture(ILjavax/microedition/m3g/Texture2D;)V

    :cond_1
    invoke-virtual {p0, v1, v0}, Ljavax/microedition/m3g/Mesh;->setAppearance(ILjavax/microedition/m3g/Appearance;)V

    return-void
.end method

.method public static b(I)Ljavax/microedition/lcdui/Image;
    .locals 1

    :try_start_0
    sget-object v0, Lq;->b_:[Ljava/lang/String;

    aget-object p0, v0, p0

    invoke-static {p0}, Ljavax/microedition/lcdui/Image;->createImage(Ljava/lang/String;)Ljavax/microedition/lcdui/Image;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    move-exception p0

    const/4 p0, 0x0

    return-object p0
.end method

.method public static e(I)Ljavax/microedition/m3g/Node;
    .locals 1

    invoke-static {p0}, Lag;->j(I)[Ljavax/microedition/m3g/Object3D;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 v0, 0x0

    aget-object p0, p0, v0

    check-cast p0, Ljavax/microedition/m3g/Node;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private static j(I)[Ljavax/microedition/m3g/Object3D;
    .locals 1

    sget-object v0, Lq;->b_:[Ljava/lang/String;

    aget-object p0, v0, p0

    :try_start_0
    invoke-static {p0}, Ljavax/microedition/m3g/Loader;->load(Ljava/lang/String;)[Ljavax/microedition/m3g/Object3D;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    move-exception p0

    const/4 p0, 0x0

    return-object p0
.end method

.method private k(I)V
    .locals 3

    iget-object v0, p0, Lag;->d:[B

    aget-byte v0, v0, p1

    and-int/lit8 v0, v0, 0x7

    if-eqz v0, :cond_0

    iget-object v1, p0, Lag;->y:[B

    add-int/lit8 v0, v0, -0x1

    aget-byte v2, v1, v0

    add-int/lit8 v2, v2, -0x1

    int-to-byte v2, v2

    aput-byte v2, v1, v0

    :cond_0
    iget-object v0, p0, Lag;->d:[B

    const/4 v1, 0x0

    aput-byte v1, v0, p1

    iget-object v0, p0, Lag;->e:[S

    const/4 v1, -0x1

    aput-short v1, v0, p1

    iget-object v0, p0, Lag;->c:[Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object v1, v0, p1

    return-void
.end method


# virtual methods
.method public final a(II)V
    .locals 2

    iget-object v0, p0, Lag;->z:[B

    add-int/lit8 p1, p1, -0x1

    const/4 v1, -0x1

    if-ne p2, v1, :cond_0

    const/16 p2, 0x64

    :cond_0
    int-to-byte p2, p2

    aput-byte p2, v0, p1

    return-void
.end method

.method public final a(I)[B
    .locals 1

    sget-object v0, Lj;->c_:[I

    aget p1, v0, p1

    invoke-virtual {p0, p1}, Lag;->d(I)[B

    move-result-object p1

    return-object p1
.end method

.method public final b(II)Ljava/lang/Object;
    .locals 7

    invoke-static {}, Laf;->f()Laf;

    move-result-object v0

    invoke-virtual {v0, p1}, Laf;->aw(I)I

    move-result v0

    iget-object v1, p0, Lag;->e:[S

    invoke-static {p1, v1}, Laf;->a(I[S)I

    move-result v1

    const/4 v2, -0x1

    if-ne v1, v2, :cond_6

    and-int/lit8 v1, v0, 0x7

    add-int/lit8 v3, v1, -0x1

    const/4 v4, 0x1

    if-eq v3, v2, :cond_3

    iget-object v5, p0, Lag;->y:[B

    aget-byte v5, v5, v3

    iget-object v6, p0, Lag;->z:[B

    aget-byte v6, v6, v3

    if-lt v5, v6, :cond_1

    iget-object v5, p0, Lag;->d:[B

    iget-object v6, p0, Lag;->A:[B

    aget-byte v6, v6, v3

    add-int/2addr v6, v4

    invoke-static {v1, v5, v6}, Laf;->a(I[BI)I

    move-result v5

    if-ne v5, v2, :cond_0

    iget-object v5, p0, Lag;->d:[B

    invoke-static {v1, v5}, Laf;->a(I[B)I

    move-result v5

    :cond_0
    invoke-direct {p0, v5}, Lag;->k(I)V

    :cond_1
    iget-object v5, p0, Lag;->e:[S

    iget-object v6, p0, Lag;->A:[B

    aget-byte v6, v6, v3

    invoke-static {v2, v5, v6}, Laf;->a(I[SI)I

    move-result v5

    if-ne v5, v2, :cond_2

    iget-object v5, p0, Lag;->e:[S

    invoke-static {v2, v5}, Laf;->a(I[S)I

    move-result v5

    :cond_2
    iget-object v2, p0, Lag;->A:[B

    int-to-byte v6, v5

    aput-byte v6, v2, v3

    goto :goto_0

    :cond_3
    iget-object v5, p0, Lag;->e:[S

    invoke-static {v2, v5}, Laf;->a(I[S)I

    move-result v5

    :goto_0
    if-nez p2, :cond_4

    invoke-static {p1}, Lag;->j(I)[Ljavax/microedition/m3g/Object3D;

    move-result-object p2

    const/4 v2, 0x0

    aget-object p2, p2, v2

    check-cast p2, Ljavax/microedition/m3g/Image2D;

    goto :goto_1

    :cond_4
    if-ne p2, v4, :cond_5

    invoke-static {p1}, Lag;->e(I)Ljavax/microedition/m3g/Node;

    move-result-object p2

    goto :goto_1

    :cond_5
    invoke-static {p1}, Lag;->j(I)[Ljavax/microedition/m3g/Object3D;

    move-result-object p2

    :goto_1
    if-eqz p2, :cond_7

    iget-object v2, p0, Lag;->d:[B

    int-to-byte v0, v0

    aput-byte v0, v2, v5

    iget-object v0, p0, Lag;->e:[S

    int-to-short p1, p1

    aput-short p1, v0, v5

    iget-object p1, p0, Lag;->c:[Ljava/lang/Object;

    aput-object p2, p1, v5

    if-eqz v1, :cond_7

    iget-object p1, p0, Lag;->y:[B

    aget-byte v0, p1, v3

    add-int/2addr v0, v4

    int-to-byte v0, v0

    aput-byte v0, p1, v3

    goto :goto_2

    :cond_6
    iget-object p1, p0, Lag;->c:[Ljava/lang/Object;

    aget-object p2, p1, v1

    :cond_7
    :goto_2
    return-object p2
.end method

.method public final c(I)Ljava/io/InputStream;
    .locals 2

    sget-object v1, Lq;->b_:[Ljava/lang/String;

    aget-object p1, v1, p1

    invoke-static {p1}, Ljavax/microedition/lcdui/ResourceLoader;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    return-object p1
.end method

.method public final d(I)[B
    .locals 2

    sget-object v0, Lq;->a_:[I

    aget v0, v0, p1

    new-array v0, v0, [B

    :try_start_0
    new-instance v1, Ljava/io/DataInputStream;

    invoke-virtual {p0, p1}, Lag;->c(I)Ljava/io/InputStream;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-virtual {v1, v0}, Ljava/io/DataInputStream;->readFully([B)V

    invoke-virtual {v1}, Ljava/io/DataInputStream;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception p1

    const/4 p1, 0x0

    return-object p1
.end method

.method public final f(I)Ljavax/microedition/m3g/Image2D;
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lag;->b(II)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljavax/microedition/m3g/Image2D;

    return-object p1
.end method

.method public final g(I)Ljavax/microedition/m3g/Node;
    .locals 1

    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Lag;->b(II)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljavax/microedition/m3g/Object3D;

    invoke-virtual {p1}, Ljavax/microedition/m3g/Object3D;->duplicate()Ljavax/microedition/m3g/Object3D;

    move-result-object p1

    check-cast p1, Ljavax/microedition/m3g/Node;

    return-object p1
.end method

.method public final h(I)Ljavax/microedition/m3g/Node;
    .locals 2

    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    sget-object v0, Lo;->a:[S

    shr-int/lit8 v1, p1, 0x8

    and-int/lit16 v1, v1, 0xff

    aget-short v0, v0, v1

    const v1, -0xff01

    and-int/2addr p1, v1

    const/4 v1, 0x2

    invoke-virtual {p0, v0, v1}, Lag;->b(II)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljavax/microedition/m3g/Object3D;

    aget-object p1, v0, p1

    invoke-virtual {p1}, Ljavax/microedition/m3g/Object3D;->duplicate()Ljavax/microedition/m3g/Object3D;

    move-result-object p1

    check-cast p1, Ljavax/microedition/m3g/Node;

    return-object p1
.end method

.method public final i(I)V
    .locals 4

    iget-object v0, p0, Lag;->d:[B

    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0x64

    if-ge v1, v2, :cond_2

    aget-byte v2, v0, v1

    and-int/lit8 v3, v2, 0x10

    if-nez v3, :cond_1

    if-eqz p1, :cond_0

    and-int/lit8 v2, v2, 0x7

    if-ne v2, p1, :cond_1

    :cond_0
    invoke-direct {p0, v1}, Lag;->k(I)V

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    invoke-static {}, Laf;->u()V

    return-void
.end method
