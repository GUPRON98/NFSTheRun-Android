.class public final Lak;
.super Ljava/lang/Object;


# instance fields
.field a:[S

.field b:[S

.field private c:[[S

.field private d:[[S

.field private e:[[S


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(I)I
    .locals 1

    iget-object v0, p0, Lak;->c:[[S

    aget-object v0, v0, p1

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    iget-object v0, p0, Lak;->c:[[S

    aget-object p1, v0, p1

    array-length p1, p1

    return p1
.end method

.method public final a(II)I
    .locals 1

    iget-object v0, p0, Lak;->c:[[S

    aget-object p1, v0, p1

    aget-short p1, p1, p2

    return p1
.end method

.method public final a()Lb;
    .locals 1

    new-instance v0, Lb;

    invoke-direct {v0, p0}, Lb;-><init>(Lak;)V

    return-object v0
.end method

.method public final a(Lag;)Z
    .locals 12

    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/io/DataInputStream;

    invoke-virtual {p1, v0}, Lag;->c(I)Ljava/io/InputStream;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readShort()S

    move-result p1

    new-array v2, p1, [S

    new-array v3, p1, [S

    new-array v4, p1, [[S

    new-array v5, p1, [[S

    new-array v6, p1, [[S

    const/4 v7, 0x0

    :goto_0
    if-ge v7, p1, :cond_1

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readShort()S

    move-result v8

    aput-short v8, v2, v7

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readShort()S

    move-result v8

    aput-short v8, v3, v7

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readShort()S

    move-result v8

    if-lez v8, :cond_0

    new-array v9, v8, [S

    aput-object v9, v4, v7

    new-array v9, v8, [S

    aput-object v9, v5, v7

    new-array v9, v8, [S

    aput-object v9, v6, v7

    const/4 v9, 0x0

    :goto_1
    if-ge v9, v8, :cond_0

    aget-object v10, v4, v7

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readShort()S

    move-result v11

    aput-short v11, v10, v9

    aget-object v10, v5, v7

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readShort()S

    move-result v11

    aput-short v11, v10, v9

    aget-object v10, v6, v7

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readShort()S

    move-result v11

    aput-short v11, v10, v9

    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    :cond_1
    iput-object v2, p0, Lak;->a:[S

    iput-object v3, p0, Lak;->b:[S

    iput-object v6, p0, Lak;->e:[[S

    iput-object v4, p0, Lak;->c:[[S

    iput-object v5, p0, Lak;->d:[[S
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 p1, 0x1

    return p1

    :catchall_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return v0
.end method

.method public final b(II)I
    .locals 1

    iget-object v0, p0, Lak;->d:[[S

    aget-object p1, v0, p1

    aget-short p1, p1, p2

    return p1
.end method

.method public final c(II)I
    .locals 1

    iget-object v0, p0, Lak;->e:[[S

    aget-object p1, v0, p1

    aget-short p1, p1, p2

    return p1
.end method
