.class public Laj;
.super Ljava/lang/Object;


# instance fields
.field private a:Lp;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(II)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lal;

    invoke-direct {v0, p0, p1, p2}, Lal;-><init>(Laj;II)V

    iput-object v0, p0, Laj;->a:Lp;

    return-void
.end method

.method protected static b(Ljava/lang/String;)V
    .locals 0

    invoke-static {p0}, Lw;->a(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final a(I)B
    .locals 1

    iget-object v0, p0, Laj;->a:Lp;

    invoke-virtual {v0, p1}, Lp;->a(I)B

    move-result p1

    return p1
.end method

.method public final a()V
    .locals 1

    iget-object v0, p0, Laj;->a:Lp;

    invoke-virtual {v0}, Lp;->c()V

    return-void
.end method

.method public final a(II)V
    .locals 1

    iget-object v0, p0, Laj;->a:Lp;

    invoke-virtual {v0, p1, p2}, Lp;->a(II)V

    return-void
.end method

.method protected final a(Le;)V
    .locals 1

    iget-object v0, p0, Laj;->a:Lp;

    invoke-virtual {v0, p1}, Lp;->b(Le;)V

    return-void
.end method

.method public final a(Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Laj;->a:Lp;

    invoke-virtual {v0, p1}, Lp;->a(Ljava/lang/String;)V

    return-void
.end method

.method protected a(Ljavax/microedition/lcdui/Graphics;)V
    .locals 1

    iget-object v0, p0, Laj;->a:Lp;

    invoke-virtual {v0, p1}, Lp;->c(Ljavax/microedition/lcdui/Graphics;)V

    return-void
.end method

.method public final a([B)V
    .locals 1

    iget-object v0, p0, Laj;->a:Lp;

    invoke-virtual {v0, p1}, Lp;->a([B)V

    return-void
.end method

.method public final a([Ljava/lang/Object;)V
    .locals 1

    iget-object v0, p0, Laj;->a:Lp;

    invoke-virtual {v0, p1}, Lp;->a([Ljava/lang/Object;)V

    return-void
.end method

.method public final b(II)V
    .locals 1

    iget-object v0, p0, Laj;->a:Lp;

    invoke-virtual {v0, p1, p2}, Lp;->b(II)V

    return-void
.end method

.method protected final b(Le;)V
    .locals 1

    iget-object v0, p0, Laj;->a:Lp;

    invoke-virtual {v0, p1}, Lp;->d(Le;)V

    return-void
.end method

.method public final b(Ljavax/microedition/lcdui/Graphics;)V
    .locals 1

    iget-object v0, p0, Laj;->a:Lp;

    invoke-virtual {v0, p1}, Lp;->a(Ljavax/microedition/lcdui/Graphics;)V

    return-void
.end method

.method public final b()Z
    .locals 1

    iget-object v0, p0, Laj;->a:Lp;

    invoke-virtual {v0}, Lp;->b()Z

    move-result v0

    return v0
.end method

.method public final c()Z
    .locals 1

    iget-object v0, p0, Laj;->a:Lp;

    invoke-virtual {v0}, Lp;->a()Z

    move-result v0

    return v0
.end method
