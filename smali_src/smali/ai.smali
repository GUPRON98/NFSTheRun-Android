.class public abstract Lai;
.super Ljava/lang/Object;

# interfaces
.implements Lg;
.implements Lj;
.implements Ll;
.implements Ln;
.implements Lo;
.implements Lq;


# static fields
.field private static A:I

.field private static B:I

.field private static C:I

.field private static D:I

.field private static E:I

.field public static U:I

.field private static b:Le;

.field private static c:Le;

.field private static d:[S

.field private static e:I

.field private static y:I

.field private static z:I


# instance fields
.field protected final P:Laf;

.field protected final Q:Lm;

.field protected final R:Lh;

.field protected final S:Lad;

.field protected T:I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/4 v0, -0x1

    sput v0, Lai;->U:I

    new-instance v1, Le;

    const/16 v2, 0x3e8

    invoke-direct {v1, v2}, Le;-><init>(I)V

    sput-object v1, Lai;->b:Le;

    new-instance v1, Le;

    invoke-direct {v1, v2}, Le;-><init>(I)V

    sput-object v1, Lai;->c:Le;

    const/4 v1, 0x0

    sput-object v1, Lai;->d:[S

    sput v0, Lai;->e:I

    sput v0, Lai;->y:I

    sput v0, Lai;->z:I

    sput v0, Lai;->A:I

    sput v0, Lai;->B:I

    sput v0, Lai;->C:I

    sput v0, Lai;->D:I

    sput v0, Lai;->E:I

    return-void
.end method

.method protected constructor <init>(Laf;Lm;Lh;Lad;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lai;->P:Laf;

    iput-object p2, p0, Lai;->Q:Lm;

    iput-object p3, p0, Lai;->R:Lh;

    iput-object p4, p0, Lai;->S:Lad;

    const/16 p1, 0xff

    new-array p1, p1, [S

    sput-object p1, Lai;->d:[S

    const/4 p2, 0x0

    aput-short p2, p1, p2

    return-void
.end method

.method public static N()V
    .locals 1

    const/4 v0, -0x1

    sput v0, Lai;->e:I

    sput v0, Lai;->y:I

    sput v0, Lai;->z:I

    sput v0, Lai;->A:I

    sput v0, Lai;->B:I

    sput v0, Lai;->C:I

    sput v0, Lai;->D:I

    sput v0, Lai;->E:I

    return-void
.end method

.method public static O()Le;
    .locals 1

    sget-object v0, Lai;->c:Le;

    return-object v0
.end method

.method public static P()[S
    .locals 1

    sget-object v0, Lai;->d:[S

    return-object v0
.end method

.method public static a(Ljavax/microedition/lcdui/Graphics;IIIIZZ)V
    .locals 1

    const/16 v0, 0x3b

    if-eqz p5, :cond_0

    const/4 p5, 0x0

    invoke-static {p0, v0, p5, p1, p2}, Lah;->a(Ljavax/microedition/lcdui/Graphics;IIII)V

    :cond_0
    if-eqz p6, :cond_1

    const/4 p1, 0x1

    invoke-static {p0, v0, p1, p3, p4}, Lah;->a(Ljavax/microedition/lcdui/Graphics;IIII)V

    :cond_1
    return-void
.end method

.method public static b(II)Z
    .locals 1

    if-ltz p0, :cond_0

    if-ltz p1, :cond_0

    sget v0, Lai;->e:I

    if-lt p0, v0, :cond_0

    sget v0, Lai;->z:I

    if-gt p0, v0, :cond_0

    sget p0, Lai;->y:I

    if-lt p1, p0, :cond_0

    sget p0, Lai;->A:I

    if-gt p1, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static c(IIII)V
    .locals 0

    sput p0, Lai;->e:I

    sput p1, Lai;->y:I

    sput p2, Lai;->z:I

    sput p3, Lai;->A:I

    return-void
.end method

.method public static c(II)Z
    .locals 1

    if-ltz p0, :cond_0

    if-ltz p1, :cond_0

    sget v0, Lai;->B:I

    if-lt p0, v0, :cond_0

    sget v0, Lai;->D:I

    if-gt p0, v0, :cond_0

    sget p0, Lai;->C:I

    if-lt p1, p0, :cond_0

    sget p0, Lai;->E:I

    if-gt p1, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static d(IIII)V
    .locals 0

    sput p0, Lai;->B:I

    sput p1, Lai;->C:I

    sput p2, Lai;->D:I

    sput p3, Lai;->E:I

    return-void
.end method


# virtual methods
.method public abstract A()V
.end method

.method public abstract I()V
.end method

.method public abstract J()Z
.end method

.method public abstract K()Z
.end method

.method public abstract L()Z
.end method

.method public abstract M()V
.end method

.method public abstract a(ILe;)Le;
.end method

.method public final a(II)V
    .locals 3

    sget v0, Lai;->U:I

    if-eq v0, p1, :cond_0

    sget-object v0, Lai;->b:Le;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Le;->c(I)V

    sget-object v0, Lai;->c:Le;

    invoke-virtual {v0, v1}, Le;->c(I)V

    sget-object v0, Lai;->c:Le;

    sget-object v2, Lai;->b:Le;

    invoke-virtual {p0, p1, v2}, Lai;->a(ILe;)Le;

    move-result-object v2

    invoke-virtual {v0, v2}, Le;->a(Le;)Le;

    move-result-object v0

    sput-object v0, Lai;->c:Le;

    sget-object v0, Lai;->d:[S

    invoke-static {v0, v1}, Laf;->a([SI)V

    sget-object v0, Lai;->c:Le;

    sget-object v1, Lai;->d:[S

    const/16 v2, 0x7c

    invoke-static {v0, v1, p2, v2}, Lw;->a(Le;[SIS)[S

    :cond_0
    sput p1, Lai;->U:I

    const/16 p2, 0x12

    if-eq p1, p2, :cond_1

    const/16 p2, 0x26

    if-eq p1, p2, :cond_1

    const/16 p2, 0x27

    if-eq p1, p2, :cond_1

    const/16 p2, 0x2f

    if-eq p1, p2, :cond_1

    const/16 p2, 0x23

    if-eq p1, p2, :cond_1

    const/4 p2, 0x3

    if-eq p1, p2, :cond_1

    const/16 p2, 0xe

    if-ne p1, p2, :cond_2

    :cond_1
    invoke-static {}, Laf;->q()V

    :cond_2
    return-void
.end method

.method public abstract a(IS)V
.end method

.method public abstract a(I[I)V
.end method

.method public abstract a(Ljavax/microedition/lcdui/Graphics;)V
.end method

.method public abstract a(Ljavax/microedition/lcdui/Graphics;III)V
.end method

.method public abstract a(Ljavax/microedition/lcdui/Graphics;IIIIIZ)V
.end method

.method public abstract b(I)V
.end method

.method public final b(IIII)Z
    .locals 0

    and-int/2addr p2, p4

    if-nez p2, :cond_1

    and-int/2addr p1, p3

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    return p1

    :cond_1
    :goto_0
    iget-object p1, p0, Lai;->P:Laf;

    invoke-virtual {p1}, Laf;->p()V

    iget-object p1, p0, Lai;->P:Laf;

    invoke-virtual {p1, p3}, Laf;->b(I)V

    const/4 p1, 0x1

    return p1
.end method

.method public abstract f(I)V
.end method

.method public abstract g(I)V
.end method

.method public abstract h(I)V
.end method

.method public abstract i(I)I
.end method

.method public abstract j(I)I
.end method

.method public abstract j()V
.end method

.method public abstract k(I)Le;
.end method

.method public abstract k()V
.end method

.method public abstract l(I)I
.end method

.method public abstract l()V
.end method

.method public abstract m(I)I
.end method

.method public abstract m()V
.end method

.method public abstract n(I)I
.end method

.method public abstract o(I)Z
.end method

.method public final p(I)Z
    .locals 4

    iget-object v0, p0, Lai;->R:Lh;

    invoke-virtual {v0}, Lh;->g()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget-object v0, p0, Lai;->R:Lh;

    iget-object v1, p0, Lai;->R:Lh;

    invoke-virtual {v1}, Lh;->g()I

    move-result v1

    iget-object v2, v0, Lh;->a:[[I

    aget-object v2, v2, v1

    const/4 v3, 0x1

    aget v2, v2, v3

    iget-object v0, v0, Lh;->a:[[I

    aget-object v0, v0, v1

    shl-int/lit8 v1, v2, 0x2

    add-int/lit8 v1, v1, 0x4

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_1

    goto :goto_0

    :pswitch_1
    const/16 v0, 0x12

    if-ne p1, v0, :cond_0

    return v3

    :pswitch_2
    const/16 v0, 0x27

    if-ne p1, v0, :cond_0

    return v3

    :pswitch_3
    const/16 v0, 0x26

    if-ne p1, v0, :cond_0

    return v3

    :cond_0
    :goto_0
    const/4 p1, 0x0

    return p1

    :pswitch_data_0
    .packed-switch 0x3
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x15
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method
