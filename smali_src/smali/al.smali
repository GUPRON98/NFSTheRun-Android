.class final Lal;
.super Lp;


# instance fields
.field private final a:Laj;


# direct methods
.method public constructor <init>(Laj;II)V
    .locals 0

    invoke-direct {p0, p2, p3}, Lp;-><init>(II)V

    iput-object p1, p0, Lal;->a:Laj;

    return-void
.end method


# virtual methods
.method protected final a(Le;)V
    .locals 1

    iget-object v0, p0, Lal;->a:Laj;

    invoke-virtual {v0, p1}, Laj;->a(Le;)V

    return-void
.end method

.method protected final b(Ljava/lang/String;)V
    .locals 0

    invoke-static {p1}, Laj;->b(Ljava/lang/String;)V

    return-void
.end method

.method protected final b(Ljavax/microedition/lcdui/Graphics;)V
    .locals 1

    iget-object v0, p0, Lal;->a:Laj;

    invoke-virtual {v0, p1}, Laj;->a(Ljavax/microedition/lcdui/Graphics;)V

    return-void
.end method

.method protected final c(Le;)V
    .locals 1

    iget-object v0, p0, Lal;->a:Laj;

    invoke-virtual {v0, p1}, Laj;->b(Le;)V

    return-void
.end method
