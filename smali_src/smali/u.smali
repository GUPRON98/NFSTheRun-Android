.class final Lu;
.super Ljava/lang/Object;


# static fields
.field private static b:[I

.field private static c:[I


# instance fields
.field private a:[[I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/4 v0, 0x2

    new-array v1, v0, [I

    sput-object v1, Lu;->b:[I

    new-array v0, v0, [I

    sput-object v0, Lu;->c:[I

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x2

    new-array v0, v0, [I

    const/4 v1, 0x1

    const/4 v2, 0x3

    aput v2, v0, v1

    const/4 v1, 0x0

    const/4 v2, 0x4

    aput v2, v0, v1

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[I

    iput-object v0, p0, Lu;->a:[[I

    return-void
.end method

.method public static a(Lu;Lu;)Z
    .locals 11

    sget-object v0, Lu;->b:[I

    sget-object v1, Lu;->c:[I

    iget-object p0, p0, Lu;->a:[[I

    iget-object p1, p1, Lu;->a:[[I

    array-length v2, p0

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    const/4 v4, 0x0

    move v5, v2

    const/4 v2, 0x0

    :goto_0
    array-length v6, p0

    const/4 v7, 0x2

    if-ge v2, v6, :cond_1

    aget-object v6, p0, v2

    aget-object v5, p0, v5

    aget v8, v6, v4

    aget v9, v5, v4

    sub-int/2addr v8, v9

    aput v8, v0, v4

    aget v8, v6, v7

    aget v5, v5, v7

    sub-int/2addr v8, v5

    aput v8, v0, v3

    invoke-static {v0, v1}, Lam;->a([I[I)V

    aget v5, v6, v4

    aput v5, v0, v4

    aget v5, v6, v7

    aput v5, v0, v3

    invoke-static {p1, v1, v0}, Lam;->a([[I[I[I)B

    move-result v5

    if-ne v5, v3, :cond_0

    return v4

    :cond_0
    add-int/lit8 v5, v2, 0x1

    move v10, v5

    move v5, v2

    move v2, v10

    goto :goto_0

    :cond_1
    array-length v2, p1

    sub-int/2addr v2, v3

    move v5, v2

    const/4 v2, 0x0

    :goto_1
    array-length v6, p1

    if-ge v2, v6, :cond_3

    aget-object v6, p1, v2

    aget-object v5, p1, v5

    aget v8, v6, v4

    aget v9, v5, v4

    sub-int/2addr v8, v9

    aput v8, v0, v4

    aget v8, v6, v7

    aget v5, v5, v7

    sub-int/2addr v8, v5

    aput v8, v0, v3

    invoke-static {v0, v1}, Lam;->a([I[I)V

    aget v5, v6, v4

    aput v5, v0, v4

    aget v5, v6, v7

    aput v5, v0, v3

    invoke-static {p0, v1, v0}, Lam;->a([[I[I[I)B

    move-result v5

    if-ne v5, v3, :cond_2

    return v4

    :cond_2
    add-int/lit8 v5, v2, 0x1

    move v10, v5

    move v5, v2

    move v2, v10

    goto :goto_1

    :cond_3
    return v3
.end method


# virtual methods
.method public final a(I[I)V
    .locals 6

    const/4 v0, 0x0

    aget v1, p2, v0

    const/4 v2, 0x1

    aget v3, p2, v2

    const/4 v4, 0x2

    aget p2, p2, v4

    iget-object v5, p0, Lu;->a:[[I

    aget-object v5, v5, p1

    aput v1, v5, v0

    iget-object v0, p0, Lu;->a:[[I

    aget-object v0, v0, p1

    aput v3, v0, v2

    iget-object v0, p0, Lu;->a:[[I

    aget-object p1, v0, p1

    aput p2, p1, v4

    return-void
.end method
