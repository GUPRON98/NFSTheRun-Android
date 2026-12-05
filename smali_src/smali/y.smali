.class public Ly;
.super Ljava/lang/Object;


# static fields
.field private static final e:Ly;


# instance fields
.field protected a:Z

.field protected b:I

.field protected c:I

.field protected d:Ljava/lang/Object;

.field private f:I

.field private g:Z

.field private h:Li;

.field private i:Ljava/util/Vector;

.field private j:Ljava/util/Vector;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lae;

    invoke-direct {v0}, Lae;-><init>()V

    sput-object v0, Ly;->e:Ly;

    return-void
.end method

.method protected constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Ly;->a:Z

    const/4 v1, -0x1

    iput v1, p0, Ly;->b:I

    const/4 v1, 0x1

    iput v1, p0, Ly;->c:I

    iput v0, p0, Ly;->f:I

    iput-boolean v1, p0, Ly;->g:Z

    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Ly;->h:Li;

    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Ly;->i:Ljava/util/Vector;

    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Ly;->j:Ljava/util/Vector;

    return-void
.end method

.method public static final a()Ly;
    .locals 1

    sget-object v0, Ly;->e:Ly;

    return-object v0
.end method


# virtual methods
.method protected a([B)Ljava/lang/Object;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public final a(I)V
    .locals 0

    iput p1, p0, Ly;->f:I

    return-void
.end method

.method public final a(Li;)V
    .locals 0

    iput-object p1, p0, Ly;->h:Li;

    return-void
.end method

.method public final a(Z)V
    .locals 0

    iput-boolean p1, p0, Ly;->g:Z

    if-nez p1, :cond_0

    invoke-virtual {p0}, Ly;->b()V

    :cond_0
    return-void
.end method

.method public final b()V
    .locals 2

    iget v0, p0, Ly;->b:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    return-void

    :cond_0
    iget v0, p0, Ly;->b:I

    invoke-virtual {p0, v0}, Ly;->g(I)V

    return-void
.end method

.method public final b(I)V
    .locals 0

    iput p1, p0, Ly;->c:I

    return-void
.end method

.method public c()V
    .locals 0

    return-void
.end method

.method public c(I)V
    .locals 3

    iget v0, p0, Ly;->b:I

    if-ne v0, p1, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Ly;->j:Ljava/util/Vector;

    new-instance v1, Ljava/lang/Integer;

    invoke-direct {v1, p1}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {v0, v1}, Ljava/util/Vector;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Ly;->i:Ljava/util/Vector;

    iget-object v1, p0, Ly;->j:Ljava/util/Vector;

    new-instance v2, Ljava/lang/Integer;

    invoke-direct {v2, p1}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {v1, v2}, Ljava/util/Vector;->indexOf(Ljava/lang/Object;)I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    goto :goto_0

    :cond_1
    iget-object v0, p0, Ly;->h:Li;

    invoke-interface {v0, p1}, Li;->a(I)[B

    move-result-object v0

    iget-object v1, p0, Ly;->i:Ljava/util/Vector;

    invoke-virtual {v1, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    iget-object v1, p0, Ly;->j:Ljava/util/Vector;

    new-instance v2, Ljava/lang/Integer;

    invoke-direct {v2, p1}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {v1, v2}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    move-object p1, v0

    :goto_0
    invoke-virtual {p0, p1}, Ly;->a([B)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Ly;->d:Ljava/lang/Object;

    return-void
.end method

.method public final d(I)V
    .locals 2

    iget-boolean v0, p0, Ly;->g:Z

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Ly;->d()Z

    move-result v0

    if-eqz v0, :cond_0

    iget v0, p0, Ly;->f:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    :cond_0
    iget v0, p0, Ly;->b:I

    invoke-virtual {p0, v0}, Ly;->g(I)V

    invoke-virtual {p0, p1}, Ly;->c(I)V

    invoke-virtual {p0, p1}, Ly;->f(I)V

    :cond_1
    return-void
.end method

.method protected d()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method protected final e()Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Ly;->d:Ljava/lang/Object;

    return-object v0
.end method

.method public final e(I)V
    .locals 0

    invoke-virtual {p0, p1}, Ly;->g(I)V

    return-void
.end method

.method protected f(I)V
    .locals 0

    return-void
.end method

.method protected g(I)V
    .locals 0

    return-void
.end method
