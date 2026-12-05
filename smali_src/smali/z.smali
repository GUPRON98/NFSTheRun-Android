.class public final Lz;
.super Ljava/lang/Object;


# static fields
.field private static a:[Lz;


# instance fields
.field private b:[S

.field private c:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x4

    new-array v0, v0, [Lz;

    sput-object v0, Lz;->a:[Lz;

    return-void
.end method

.method private constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0xa

    new-array v1, v0, [S

    iput-object v1, p0, Lz;->b:[S

    new-instance v1, Ljava/util/Vector;

    invoke-direct {v1, v0}, Ljava/util/Vector;-><init>(I)V

    const/4 v0, 0x0

    iput v0, p0, Lz;->c:I

    return-void
.end method

.method public static a(I)Lz;
    .locals 2

    sget-object p0, Lz;->a:[Lz;

    const/4 v0, 0x1

    aget-object p0, p0, v0

    if-nez p0, :cond_0

    new-instance p0, Lz;

    invoke-direct {p0}, Lz;-><init>()V

    sget-object v1, Lz;->a:[Lz;

    aput-object p0, v1, v0

    :cond_0
    return-object p0
.end method


# virtual methods
.method public final a()[S
    .locals 2

    iget-object v0, p0, Lz;->b:[S

    array-length v0, v0

    const/16 v1, 0x258

    if-ge v0, v1, :cond_0

    new-array v0, v1, [S

    iput-object v0, p0, Lz;->b:[S

    :cond_0
    iget v0, p0, Lz;->c:I

    or-int/lit8 v0, v0, 0x1

    iput v0, p0, Lz;->c:I

    iget-object v0, p0, Lz;->b:[S

    return-object v0
.end method

.method public final b()V
    .locals 1

    iget v0, p0, Lz;->c:I

    and-int/lit8 v0, v0, -0x2

    iput v0, p0, Lz;->c:I

    return-void
.end method
