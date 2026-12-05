.class public final Ld;
.super Ljava/lang/Object;


# static fields
.field private static k:Lac;


# instance fields
.field private a:Ljava/util/Vector;

.field private b:Ld;

.field private c:Z

.field private d:I

.field private e:I

.field private f:I

.field private g:I

.field private h:Lac;

.field private i:Lac;

.field private j:Z

.field private l:I

.field private m:[[S

.field private n:[I

.field private o:S

.field private p:[[S

.field private q:[S


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lac;

    invoke-direct {v0}, Lac;-><init>()V

    sput-object v0, Ld;->k:Lac;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Ld;->c:Z

    const/high16 v0, 0x10000

    iput v0, p0, Ld;->f:I

    iput v0, p0, Ld;->g:I

    new-instance v0, Lac;

    invoke-direct {v0}, Lac;-><init>()V

    iput-object v0, p0, Ld;->h:Lac;

    const/4 v0, 0x0

    iput-object v0, p0, Ld;->i:Lac;

    const/4 v0, 0x0

    iput-boolean v0, p0, Ld;->j:Z

    const/high16 v0, 0xff0000

    iput v0, p0, Ld;->l:I

    return-void
.end method

.method private d()V
    .locals 3

    iget-boolean v0, p0, Ld;->j:Z

    if-nez v0, :cond_4

    iget-object v0, p0, Ld;->h:Lac;

    invoke-virtual {v0}, Lac;->a()V

    iget v1, p0, Ld;->d:I

    if-nez v1, :cond_0

    iget v1, p0, Ld;->e:I

    if-eqz v1, :cond_1

    :cond_0
    iget v1, p0, Ld;->d:I

    iget v2, p0, Ld;->e:I

    invoke-virtual {v0, v1, v2}, Lac;->a(II)V

    :cond_1
    iget v1, p0, Ld;->f:I

    const/high16 v2, 0x10000

    if-ne v1, v2, :cond_2

    iget v1, p0, Ld;->g:I

    if-eq v1, v2, :cond_3

    :cond_2
    iget v1, p0, Ld;->f:I

    iget v2, p0, Ld;->g:I

    invoke-virtual {v0, v1, v2}, Lac;->b(II)V

    :cond_3
    const/4 v0, 0x1

    iput-boolean v0, p0, Ld;->j:Z

    :cond_4
    return-void
.end method


# virtual methods
.method public final a()I
    .locals 1

    iget v0, p0, Ld;->d:I

    return v0
.end method

.method public final a(I)V
    .locals 0

    iput p1, p0, Ld;->l:I

    return-void
.end method

.method public final a(II)V
    .locals 1

    iget v0, p0, Ld;->d:I

    if-ne v0, p1, :cond_0

    iget v0, p0, Ld;->e:I

    if-eq v0, p2, :cond_1

    :cond_0
    iput p1, p0, Ld;->d:I

    iput p2, p0, Ld;->e:I

    const/4 p1, 0x0

    iput-boolean p1, p0, Ld;->j:Z

    :cond_1
    return-void
.end method

.method public final a(Lac;)V
    .locals 11

    iget-boolean v0, p0, Ld;->c:Z

    if-eqz v0, :cond_6

    iget-object v0, p0, Ld;->m:[[S

    if-nez v0, :cond_0

    iget-object v0, p0, Ld;->a:Ljava/util/Vector;

    if-nez v0, :cond_0

    iget-short v0, p0, Ld;->o:S

    if-gtz v0, :cond_0

    goto/16 :goto_4

    :cond_0
    sget-object v0, Ld;->k:Lac;

    if-eqz p1, :cond_1

    invoke-virtual {v0, p1}, Lac;->a(Lac;)V

    invoke-direct {p0}, Ld;->d()V

    iget-object p1, p0, Ld;->h:Lac;

    invoke-virtual {v0, p1}, Lac;->b(Lac;)V

    goto :goto_0

    :cond_1
    invoke-direct {p0}, Ld;->d()V

    iget-object p1, p0, Ld;->h:Lac;

    invoke-virtual {v0, p1}, Lac;->a(Lac;)V

    :goto_0
    iget-object p1, p0, Ld;->m:[[S

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz p1, :cond_4

    iget-object p1, p0, Ld;->m:[[S

    invoke-static {v2}, Lz;->a(I)Lz;

    move-result-object v3

    invoke-virtual {v3}, Lz;->a()[S

    move-result-object v3

    iget-object v4, p0, Ld;->p:[[S

    array-length v5, p1

    const/4 v6, 0x0

    :goto_1
    if-ge v6, v5, :cond_3

    aget-object v7, p1, v6

    array-length v8, v7

    shr-int/2addr v8, v2

    array-length v9, v7

    invoke-static {v7, v1, v3, v1, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    invoke-virtual {v0, v3, v8}, Lac;->a([SI)V

    const/4 v8, 0x0

    :goto_2
    array-length v9, v7

    if-ge v8, v9, :cond_2

    aget-object v9, v4, v6

    aget-short v10, v3, v8

    aput-short v10, v9, v8

    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    :cond_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_3
    invoke-static {v2}, Lz;->a(I)Lz;

    move-result-object p1

    invoke-virtual {p1}, Lz;->b()V

    :cond_4
    iget-short p1, p0, Ld;->o:S

    if-lez p1, :cond_5

    invoke-static {v2}, Lz;->a(I)Lz;

    move-result-object p1

    invoke-virtual {p1}, Lz;->a()[S

    move-result-object p1

    iget-object v3, p0, Ld;->q:[S

    aput-short v1, p1, v1

    aput-short v1, p1, v2

    invoke-virtual {v0, p1, v2}, Lac;->a([SI)V

    aget-short v4, p1, v1

    aput-short v4, v3, v1

    aget-short p1, p1, v2

    aput-short p1, v3, v2

    invoke-static {v2}, Lz;->a(I)Lz;

    move-result-object p1

    invoke-virtual {p1}, Lz;->b()V

    :cond_5
    iget-object p1, p0, Ld;->a:Ljava/util/Vector;

    if-eqz p1, :cond_6

    iget-object p1, p0, Ld;->i:Lac;

    invoke-virtual {p1, v0}, Lac;->a(Lac;)V

    iget-object p1, p0, Ld;->a:Ljava/util/Vector;

    invoke-virtual {p1}, Ljava/util/Vector;->size()I

    move-result p1

    :goto_3
    if-ge v1, p1, :cond_6

    iget-object v0, p0, Ld;->a:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ld;

    iget-object v2, p0, Ld;->i:Lac;

    invoke-virtual {v0, v2}, Ld;->a(Lac;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_6
    :goto_4
    return-void
.end method

.method public final a(Ld;)V
    .locals 2

    iget-object v0, p1, Ld;->b:Ld;

    if-eqz v0, :cond_0

    iget-object v1, v0, Ld;->a:Ljava/util/Vector;

    if-eqz v1, :cond_0

    iget-object v0, v0, Ld;->a:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->removeElement(Ljava/lang/Object;)Z

    :cond_0
    iget-object v0, p0, Ld;->a:Ljava/util/Vector;

    if-nez v0, :cond_1

    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Ld;->a:Ljava/util/Vector;

    new-instance v0, Lac;

    invoke-direct {v0}, Lac;-><init>()V

    iput-object v0, p0, Ld;->i:Lac;

    :cond_1
    iget-object v0, p0, Ld;->a:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    iput-object p0, p1, Ld;->b:Ld;

    return-void
.end method

.method public final a(Ljavax/microedition/lcdui/Graphics;Lac;)V
    .locals 13

    iget-boolean p2, p0, Ld;->c:Z

    if-eqz p2, :cond_5

    iget-object p2, p0, Ld;->m:[[S

    if-nez p2, :cond_0

    iget-object p2, p0, Ld;->a:Ljava/util/Vector;

    if-nez p2, :cond_0

    iget-short p2, p0, Ld;->o:S

    if-gtz p2, :cond_0

    goto/16 :goto_3

    :cond_0
    iget-object p2, p0, Ld;->m:[[S

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p2, :cond_3

    iget p2, p0, Ld;->l:I

    invoke-virtual {p1, p2}, Ljavax/microedition/lcdui/Graphics;->setColor(I)V

    iget-object p2, p0, Ld;->p:[[S

    iget-object v2, p0, Ld;->n:[I

    array-length v3, p2

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_3

    if-eqz v2, :cond_1

    aget v5, v2, v4

    invoke-virtual {p1, v5}, Ljavax/microedition/lcdui/Graphics;->setColor(I)V

    :cond_1
    aget-object v5, p2, v4

    array-length v6, v5

    shr-int/2addr v6, v1

    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_1
    add-int/lit8 v9, v6, -0x1

    if-ge v7, v9, :cond_2

    aget-short v9, v5, v8

    add-int/lit8 v10, v8, 0x1

    aget-short v10, v5, v10

    add-int/lit8 v11, v8, 0x2

    aget-short v12, v5, v11

    add-int/lit8 v8, v8, 0x3

    aget-short v8, v5, v8

    invoke-virtual {p1, v9, v10, v12, v8}, Ljavax/microedition/lcdui/Graphics;->drawLine(IIII)V

    add-int/lit8 v7, v7, 0x1

    move v8, v11

    goto :goto_1

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_3
    iget-short p2, p0, Ld;->o:S

    if-lez p2, :cond_4

    iget p2, p0, Ld;->l:I

    invoke-virtual {p1, p2}, Ljavax/microedition/lcdui/Graphics;->setColor(I)V

    iget-object p2, p0, Ld;->q:[S

    aget-short v2, p2, v0

    iget-short v3, p0, Ld;->o:S

    shr-int/2addr v3, v1

    sub-int/2addr v2, v3

    aget-short p2, p2, v1

    iget-short v3, p0, Ld;->o:S

    shr-int/lit8 v1, v3, 0x1

    sub-int/2addr p2, v1

    iget-short v1, p0, Ld;->o:S

    iget-short v3, p0, Ld;->o:S

    invoke-virtual {p1, v2, p2, v1, v3}, Ljavax/microedition/lcdui/Graphics;->fillRect(IIII)V

    :cond_4
    iget-object p2, p0, Ld;->a:Ljava/util/Vector;

    if-eqz p2, :cond_5

    iget-object p2, p0, Ld;->a:Ljava/util/Vector;

    invoke-virtual {p2}, Ljava/util/Vector;->size()I

    move-result p2

    :goto_2
    if-ge v0, p2, :cond_5

    iget-object v1, p0, Ld;->a:Ljava/util/Vector;

    invoke-virtual {v1, v0}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ld;

    const/4 v2, 0x0

    invoke-virtual {v1, p1, v2}, Ld;->a(Ljavax/microedition/lcdui/Graphics;Lac;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_5
    :goto_3
    return-void
.end method

.method public final a(Z)V
    .locals 0

    iput-boolean p1, p0, Ld;->c:Z

    return-void
.end method

.method public final a([[S[I)V
    .locals 2

    iput-object p1, p0, Ld;->m:[[S

    iput-object p2, p0, Ld;->n:[I

    if-eqz p1, :cond_0

    array-length p2, p1

    new-array p2, p2, [[S

    iput-object p2, p0, Ld;->p:[[S

    const/4 p2, 0x0

    :goto_0
    array-length v0, p1

    if-ge p2, v0, :cond_0

    iget-object v0, p0, Ld;->p:[[S

    aget-object v1, p1, p2

    array-length v1, v1

    new-array v1, v1, [S

    aput-object v1, v0, p2

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final b()I
    .locals 1

    iget v0, p0, Ld;->e:I

    return v0
.end method

.method public final c()V
    .locals 1

    const/4 v0, 0x3

    iput-short v0, p0, Ld;->o:S

    const/4 v0, 0x2

    new-array v0, v0, [S

    iput-object v0, p0, Ld;->q:[S

    return-void
.end method
