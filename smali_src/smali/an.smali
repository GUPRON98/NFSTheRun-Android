.class final Lan;
.super Lai;


# static fields
.field private static X:I

.field private static Y:I

.field private static Z:I

.field private static aB:I

.field private static aE:Z

.field private static final aL:[[I

.field private static final aN:[I

.field private static aa:I

.field private static ae:I

.field private static final ay:[I

.field public static b:I


# instance fields
.field private A:I

.field private B:I

.field private C:I

.field private D:B

.field private E:B

.field private F:Z

.field private G:Ljavax/microedition/m3g/Camera;

.field private H:Ljavax/microedition/m3g/Transform;

.field private I:[[Ljavax/microedition/m3g/Node;

.field private J:[Ljavax/microedition/m3g/Node;

.field private K:Ljavax/microedition/m3g/Node;

.field private L:Ljavax/microedition/m3g/Node;

.field private M:Ljavax/microedition/m3g/World;

.field private N:Ljavax/microedition/m3g/Transform;

.field private O:Ljavax/microedition/m3g/Transform;

.field private V:I

.field private W:[I

.field private aA:I

.field private aC:Z

.field private aD:Z

.field private aF:I

.field private aG:Ljavax/microedition/m3g/Node;

.field private aH:Ljavax/microedition/m3g/Node;

.field private aI:[[Ljavax/microedition/m3g/Node;

.field private aJ:[Z

.field private aK:[Z

.field private aM:Z

.field private aO:[I

.field private aP:I

.field private aQ:I

.field private aR:I

.field private aS:I

.field private aT:Z

.field private aU:I

.field private aV:I

.field private aW:I

.field private aX:I

.field private aY:[S

.field private ab:Laa;

.field private ac:I

.field private ad:I

.field private af:S

.field private ag:I

.field private ah:I

.field private ai:I

.field private aj:I

.field private ak:I

.field private al:I

.field private am:Lf;

.field private an:Lf;

.field private ao:Lf;

.field private ap:Lf;

.field private aq:Lf;

.field private ar:[I

.field private as:I

.field private at:I

.field private au:I

.field private av:I

.field private aw:I

.field private ax:I

.field private az:Z

.field private c:I

.field private d:I

.field private e:I

.field private y:I

.field private z:I


# direct methods
.method static constructor <clinit>()V
    .locals 8

    const/16 v0, 0x3c

    sput v0, Lan;->ae:I

    const/16 v0, 0x8

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lan;->ay:[I

    const/4 v0, 0x0

    sput v0, Lan;->aB:I

    const/4 v1, -0x1

    sput v1, Lan;->b:I

    sput-boolean v0, Lan;->aE:Z

    const/4 v1, 0x6

    new-array v2, v1, [I

    fill-array-data v2, :array_1

    new-array v3, v1, [I

    fill-array-data v3, :array_2

    new-array v4, v1, [I

    fill-array-data v4, :array_3

    new-array v5, v1, [I

    fill-array-data v5, :array_4

    new-array v6, v1, [I

    fill-array-data v6, :array_5

    new-array v7, v1, [I

    fill-array-data v7, :array_6

    new-array v1, v1, [[I

    aput-object v2, v1, v0

    const/4 v0, 0x1

    aput-object v3, v1, v0

    const/4 v0, 0x2

    aput-object v4, v1, v0

    const/4 v2, 0x3

    aput-object v5, v1, v2

    const/4 v2, 0x4

    aput-object v6, v1, v2

    const/4 v2, 0x5

    aput-object v7, v1, v2

    sput-object v1, Lan;->aL:[[I

    new-array v0, v0, [I

    sput-object v0, Lan;->aN:[I

    return-void

    :array_0
    .array-data 4
        -0x2
        -0x1
        0x0
        0x1
        0x2
        0x1
        0x0
        -0x1
    .end array-data

    :array_1
    .array-data 4
        0x11999
        0x1999
        0x0
        0x0
        0x1999
        0x0
    .end array-data

    :array_2
    .array-data 4
        0x851e
        0x1eb8
        0x947a
        0x0
        0xccc
        -0x1999
    .end array-data

    :array_3
    .array-data 4
        -0x4a3d
        0x1eb8
        0x6666
        0x4000
        -0xf5c
        -0x4ccc
    .end array-data

    :array_4
    .array-data 4
        -0x7333
        0x1999
        -0xa666
        -0x1999
        0x11eb
        -0x7851
    .end array-data

    :array_5
    .array-data 4
        -0x6666
        0x4000
        0xcccc
        0xccc
        0x3333
        0x0
    .end array-data

    :array_6
    .array-data 4
        -0x7333
        0x47ae
        0x7333
        0x0
        0xccc
        0x0
    .end array-data
.end method

.method public constructor <init>(Laf;Lm;Lh;Lad;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lai;-><init>(Laf;Lm;Lh;Lad;)V

    const/4 p1, 0x0

    iput p1, p0, Lan;->c:I

    iput p1, p0, Lan;->C:I

    const/4 p2, -0x1

    iput-byte p2, p0, Lan;->D:B

    iput-byte p2, p0, Lan;->E:B

    iput-boolean p1, p0, Lan;->F:Z

    const/4 p3, 0x0

    iput-object p3, p0, Lan;->M:Ljavax/microedition/m3g/World;

    new-instance p4, Laa;

    invoke-direct {p4, p3, p0}, Laa;-><init>(Lab;Lan;)V

    iput-object p4, p0, Lan;->ab:Laa;

    iget-object p3, p0, Lai;->P:Laf;

    invoke-virtual {p3}, Laf;->n()I

    move-result p3

    iput p3, p0, Lan;->ac:I

    iget-object p3, p0, Lai;->P:Laf;

    invoke-virtual {p3}, Laf;->o()I

    move-result p3

    iput p3, p0, Lan;->ad:I

    const/16 p3, 0x1e

    iput-short p3, p0, Lan;->af:S

    new-instance p3, Lf;

    invoke-direct {p3}, Lf;-><init>()V

    iput-object p3, p0, Lan;->am:Lf;

    new-instance p3, Lf;

    invoke-direct {p3}, Lf;-><init>()V

    iput-object p3, p0, Lan;->an:Lf;

    new-instance p3, Lf;

    invoke-direct {p3}, Lf;-><init>()V

    iput-object p3, p0, Lan;->ao:Lf;

    new-instance p3, Lf;

    invoke-direct {p3}, Lf;-><init>()V

    iput-object p3, p0, Lan;->ap:Lf;

    new-instance p3, Lf;

    invoke-direct {p3}, Lf;-><init>()V

    iput-object p3, p0, Lan;->aq:Lf;

    const/4 p3, 0x5

    new-array p3, p3, [I

    iput-object p3, p0, Lan;->ar:[I

    new-instance p3, Lf;

    invoke-direct {p3}, Lf;-><init>()V

    new-instance p3, Lf;

    invoke-direct {p3}, Lf;-><init>()V

    iput p1, p0, Lan;->as:I

    iput p1, p0, Lan;->at:I

    iput p1, p0, Lan;->au:I

    iput p1, p0, Lan;->av:I

    iput p1, p0, Lan;->aw:I

    iput p1, p0, Lan;->ax:I

    iput-boolean p1, p0, Lan;->az:Z

    const/16 p3, 0xa

    iput p3, p0, Lan;->aA:I

    iput p2, p0, Lan;->aF:I

    iput-boolean p1, p0, Lan;->aM:Z

    new-instance p3, Le;

    const/16 p4, 0x100

    invoke-direct {p3, p4}, Le;-><init>(I)V

    iput p2, p0, Lan;->aP:I

    iput p2, p0, Lan;->aQ:I

    iput p1, p0, Lan;->aR:I

    iput p2, p0, Lan;->aU:I

    iput p1, p0, Lan;->aV:I

    iput p1, p0, Lan;->aW:I

    iput p1, p0, Lan;->aX:I

    const/4 p1, 0x7

    new-array p1, p1, [S

    fill-array-data p1, :array_0

    iput-object p1, p0, Lan;->aY:[S

    return-void

    nop

    :array_0
    .array-data 2
        0x116s
        0x117s
        0x118s
        0x119s
        0x11as
        0x11bs
        0x11cs
    .end array-data
.end method

.method private a()V
    .locals 2

    iget-object v0, p0, Lai;->P:Laf;

    iget v1, p0, Lan;->c:I

    invoke-virtual {v0, v1}, Laf;->an(I)I

    move-result v0

    iput v0, p0, Lan;->aj:I

    iget-object v0, p0, Lai;->P:Laf;

    iget v1, p0, Lan;->c:I

    invoke-virtual {v0, v1}, Laf;->ao(I)I

    move-result v0

    iput v0, p0, Lan;->ak:I

    const/16 v0, 0xc8

    iput v0, p0, Lan;->al:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lan;->aD:Z

    return-void
.end method

.method private a(I)V
    .locals 2

    iget-object v0, p0, Lai;->R:Lh;

    iget v0, v0, Lh;->g:I

    const/16 v1, 0x1b

    if-ne v0, v1, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lai;->P:Laf;

    invoke-virtual {v0, p1}, Laf;->an(I)I

    move-result v0

    iput v0, p0, Lan;->aj:I

    iget-object v0, p0, Lai;->P:Laf;

    invoke-virtual {v0, p1}, Laf;->ao(I)I

    move-result p1

    iput p1, p0, Lan;->ak:I

    const/4 p1, 0x0

    iput p1, p0, Lan;->al:I

    return-void
.end method

.method private static a(Ljavax/microedition/lcdui/Graphics;IIII)V
    .locals 10

    sub-int v0, p1, p3

    sub-int v1, p2, p4

    mul-int v2, v0, v0

    mul-int v3, v1, v1

    add-int/2addr v2, v3

    invoke-static {v2}, Lam;->i(I)I

    move-result v2

    shr-int/lit8 v2, v2, 0x8

    if-eqz v2, :cond_0

    shl-int/lit8 v0, v0, 0x10

    div-int/2addr v0, v2

    shl-int/lit8 v1, v1, 0x10

    div-int/2addr v1, v2

    neg-int v1, v1

    mul-int/lit8 v2, v1, -0x2

    shr-int/lit8 v2, v2, 0x10

    add-int v4, p1, v2

    shl-int/lit8 v1, v1, 0x1

    shr-int/lit8 v1, v1, 0x10

    add-int v6, p1, v1

    add-int/2addr v2, p3

    add-int v8, p3, v1

    mul-int/lit8 v1, v0, -0x2

    shr-int/lit8 v1, v1, 0x10

    add-int v5, p2, v1

    shl-int/lit8 v0, v0, 0x1

    shr-int/lit8 v0, v0, 0x10

    add-int v7, p2, v0

    add-int/2addr v1, p4

    add-int v9, p4, v0

    move-object v3, p0

    invoke-virtual/range {v3 .. v9}, Ljavax/microedition/lcdui/Graphics;->fillTriangle(IIIIII)V

    invoke-virtual {v3, p1, p2, p3, p4}, Ljavax/microedition/lcdui/Graphics;->drawLine(IIII)V

    move v7, v1

    move v6, v2

    invoke-virtual/range {v3 .. v9}, Ljavax/microedition/lcdui/Graphics;->fillTriangle(IIIIII)V

    :cond_0
    return-void
.end method

.method private a(Z)V
    .locals 5

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    const/16 p1, 0x50

    sput p1, Lan;->X:I

    iget v1, p0, Lan;->ac:I

    sput v1, Lan;->Y:I

    iget v1, p0, Lan;->ad:I

    sub-int/2addr v1, p1

    sput v1, Lan;->Z:I

    goto :goto_0

    :cond_0
    sput v0, Lan;->X:I

    iget p1, p0, Lan;->ac:I

    sput p1, Lan;->Y:I

    iget p1, p0, Lan;->ad:I

    sput p1, Lan;->Z:I

    :goto_0
    sget p1, Lan;->Y:I

    shl-int/lit8 p1, p1, 0x10

    sget v1, Lan;->Z:I

    shl-int/lit8 v1, v1, 0x10

    invoke-static {p1, v1}, Lam;->b(II)I

    move-result p1

    sput p1, Lan;->aa:I

    new-instance p1, Ljavax/microedition/m3g/Camera;

    invoke-direct {p1}, Ljavax/microedition/m3g/Camera;-><init>()V

    iput-object p1, p0, Lan;->G:Ljavax/microedition/m3g/Camera;

    iget-object p1, p0, Lan;->G:Ljavax/microedition/m3g/Camera;

    sget v1, Lan;->aa:I

    const/high16 v2, 0x10000

    const/high16 v3, 0x280000

    const/high16 v4, 0x3a0000

    invoke-static {p1, v4, v1, v2, v3}, Laf;->a(Ljavax/microedition/m3g/Camera;IIII)V

    new-instance p1, Ljavax/microedition/m3g/World;

    invoke-direct {p1}, Ljavax/microedition/m3g/World;-><init>()V

    iput-object p1, p0, Lan;->M:Ljavax/microedition/m3g/World;

    iget-object p1, p0, Lan;->M:Ljavax/microedition/m3g/World;

    iget-object v1, p0, Lan;->G:Ljavax/microedition/m3g/Camera;

    invoke-virtual {p1, v1}, Ljavax/microedition/m3g/Group;->addChild(Ljavax/microedition/m3g/Node;)V

    iget-object p1, p0, Lan;->M:Ljavax/microedition/m3g/World;

    iget-object v1, p0, Lan;->G:Ljavax/microedition/m3g/Camera;

    invoke-virtual {p1, v1}, Ljavax/microedition/m3g/World;->setActiveCamera(Ljavax/microedition/m3g/Camera;)V

    new-instance p1, Ljavax/microedition/m3g/Background;

    invoke-direct {p1}, Ljavax/microedition/m3g/Background;-><init>()V

    invoke-virtual {p1, v0}, Ljavax/microedition/m3g/Background;->setColorClearEnable(Z)V

    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Ljavax/microedition/m3g/Background;->setDepthClearEnable(Z)V

    iget-object v1, p0, Lan;->M:Ljavax/microedition/m3g/World;

    invoke-virtual {v1, p1}, Ljavax/microedition/m3g/World;->setBackground(Ljavax/microedition/m3g/Background;)V

    iput v0, p0, Lan;->V:I

    new-instance p1, Ljavax/microedition/m3g/Transform;

    invoke-direct {p1}, Ljavax/microedition/m3g/Transform;-><init>()V

    iput-object p1, p0, Lan;->H:Ljavax/microedition/m3g/Transform;

    const/4 p1, 0x6

    new-array p1, p1, [I

    iput-object p1, p0, Lan;->W:[I

    iget-object p1, p0, Lai;->P:Laf;

    iget p1, p1, Laf;->N:I

    const/4 v1, 0x2

    if-ne p1, v1, :cond_1

    sget-object p1, Lan;->aL:[[I

    const/4 v1, 0x5

    aget-object p1, p1, v1

    iget-object v1, p0, Lan;->W:[I

    iget-object v2, p0, Lan;->W:[I

    array-length v2, v2

    invoke-static {p1, v0, v1, v0, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void

    :cond_1
    sget-object p1, Lan;->aL:[[I

    const/4 v1, 0x4

    aget-object p1, p1, v1

    iget-object v1, p0, Lan;->W:[I

    iget-object v2, p0, Lan;->W:[I

    array-length v2, v2

    invoke-static {p1, v0, v1, v0, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void
.end method

.method private a([BB)V
    .locals 4

    iput-byte p2, p0, Lan;->D:B

    iget-byte p2, p0, Lan;->D:B

    aget-byte p1, p1, p2

    iget-object p2, p0, Lai;->S:Lad;

    invoke-virtual {p2}, Lad;->b()V

    iget-object p2, p0, Lai;->P:Laf;

    iget-object v0, p0, Lai;->P:Laf;

    invoke-virtual {v0}, Laf;->J()[B

    move-result-object v0

    iget-object v1, p0, Lan;->M:Ljavax/microedition/m3g/World;

    iget-object v2, p0, Lan;->L:Ljavax/microedition/m3g/Node;

    invoke-static {v2}, Laf;->a(Ljavax/microedition/m3g/Node;)Ljavax/microedition/m3g/Node;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljavax/microedition/m3g/Group;->addChild(Ljavax/microedition/m3g/Node;)V

    invoke-virtual {p2}, Laf;->c()Lag;

    move-result-object v1

    iget-byte v2, p0, Lan;->D:B

    aget-byte v0, v0, v2

    iget-object v2, p0, Lan;->aI:[[Ljavax/microedition/m3g/Node;

    aget-object v2, v2, v0

    invoke-virtual {p2, v0}, Laf;->u(I)S

    move-result p2

    invoke-virtual {v1, p2}, Lag;->f(I)Ljavax/microedition/m3g/Image2D;

    move-result-object p2

    const/4 v1, 0x5

    aget-object v1, v2, v1

    invoke-static {v1, p2}, Laf;->a(Ljavax/microedition/m3g/Node;Ljavax/microedition/m3g/Image2D;)V

    const/16 v1, 0xb

    aget-object v1, v2, v1

    invoke-static {v1, p2}, Laf;->a(Ljavax/microedition/m3g/Node;Ljavax/microedition/m3g/Image2D;)V

    const/16 v1, 0x8

    aget-object v1, v2, v1

    invoke-static {v1, p2}, Laf;->a(Ljavax/microedition/m3g/Node;Ljavax/microedition/m3g/Image2D;)V

    const/16 v1, 0xa

    aget-object v1, v2, v1

    invoke-static {v1, p2}, Laf;->a(Ljavax/microedition/m3g/Node;Ljavax/microedition/m3g/Image2D;)V

    const/16 v1, 0x9

    aget-object v1, v2, v1

    invoke-static {v1, p2}, Laf;->a(Ljavax/microedition/m3g/Node;Ljavax/microedition/m3g/Image2D;)V

    iget-object p2, p0, Lan;->aJ:[Z

    const/4 v1, 0x0

    aput-boolean v1, p2, v0

    iget-object p2, p0, Lan;->aK:[Z

    aput-boolean v1, p2, v0

    aget-object p2, v2, v1

    invoke-static {p2, v1, v1, v1}, Laf;->b(Ljavax/microedition/m3g/Transformable;III)V

    iget-object p2, p0, Lan;->J:[Ljavax/microedition/m3g/Node;

    if-eqz p2, :cond_0

    iget-object p2, p0, Lan;->J:[Ljavax/microedition/m3g/Node;

    aget-object p2, p2, v1

    if-eqz p2, :cond_0

    iget-object p2, p0, Lan;->M:Ljavax/microedition/m3g/World;

    iget-object v0, p0, Lan;->J:[Ljavax/microedition/m3g/Node;

    aget-object v0, v0, v1

    invoke-virtual {p2, v0}, Ljavax/microedition/m3g/Group;->removeChild(Ljavax/microedition/m3g/Node;)V

    :cond_0
    const/4 p2, 0x1

    aget-object v0, v2, p2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v0, v3, v3, v3}, Ljavax/microedition/m3g/Transformable;->setScale(FFF)V

    iget-object v0, p0, Lan;->M:Ljavax/microedition/m3g/World;

    aget-object v3, v2, v1

    invoke-static {v3}, Laf;->a(Ljavax/microedition/m3g/Node;)Ljavax/microedition/m3g/Node;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljavax/microedition/m3g/Group;->addChild(Ljavax/microedition/m3g/Node;)V

    iput-object v2, p0, Lan;->J:[Ljavax/microedition/m3g/Node;

    iget-object v0, p0, Lan;->J:[Ljavax/microedition/m3g/Node;

    const/4 v2, 0x6

    aget-object v0, v0, v2

    if-eqz v0, :cond_1

    iget-object v0, p0, Lan;->J:[Ljavax/microedition/m3g/Node;

    aget-object v0, v0, v2

    invoke-virtual {v0, p2}, Ljavax/microedition/m3g/Node;->setRenderingEnable(Z)V

    :cond_1
    iget-object p2, p0, Lan;->J:[Ljavax/microedition/m3g/Node;

    const/16 v0, 0x1b

    aget-object p2, p2, v0

    if-eqz p2, :cond_2

    iget-object p2, p0, Lan;->J:[Ljavax/microedition/m3g/Node;

    aget-object p2, p2, v0

    invoke-virtual {p2, v1}, Ljavax/microedition/m3g/Node;->setRenderingEnable(Z)V

    :cond_2
    int-to-byte p1, p1

    iput-byte p1, p0, Lan;->E:B

    return-void
.end method

.method private b()V
    .locals 2

    iget-object v0, p0, Lai;->P:Laf;

    iget v0, v0, Laf;->d:I

    const/4 v1, 0x6

    if-le v0, v1, :cond_0

    iget-object v0, p0, Lai;->P:Laf;

    iget-object v1, p0, Lai;->P:Laf;

    iget v1, v1, Laf;->d:I

    invoke-virtual {v0, v1}, Laf;->at(I)I

    move-result v0

    iput v0, p0, Lan;->c:I

    iget-object v0, p0, Lai;->P:Laf;

    iget v1, p0, Lan;->c:I

    int-to-byte v1, v1

    iput-byte v1, v0, Laf;->O:B

    return-void

    :cond_0
    iget-object v0, p0, Lai;->P:Laf;

    iget v0, v0, Laf;->d:I

    iput v0, p0, Lan;->c:I

    return-void
.end method

.method private b(Ljavax/microedition/lcdui/Graphics;III)V
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    iget-object v3, v0, Lai;->P:Laf;

    invoke-virtual {v3, v2}, Laf;->ak(I)I

    move-result v3

    sget v4, Lan;->aB:I

    iget-object v5, v0, Lai;->P:Laf;

    invoke-virtual {v5, v2}, Laf;->ak(I)I

    move-result v5

    add-int/2addr v5, v4

    const/4 v6, 0x1

    sub-int/2addr v5, v6

    const/16 v7, 0x168

    div-int/2addr v7, v3

    const/16 v3, 0x2d

    const/4 v8, 0x0

    move v9, v4

    const/4 v10, 0x0

    :goto_0
    if-gt v9, v5, :cond_d

    iget v11, v0, Lan;->aA:I

    int-to-double v11, v11

    int-to-double v13, v3

    const-wide v15, 0x3f91df46a1fae711L    # 0.0174532925

    mul-double v13, v13, v15

    invoke-static {v13, v14}, Ljava/lang/Math;->cos(D)D

    move-result-wide v15

    mul-double v11, v11, v15

    double-to-int v11, v11

    add-int v11, p3, v11

    iget-object v12, v0, Lai;->P:Laf;

    invoke-virtual {v12, v2}, Laf;->an(I)I

    move-result v12

    add-int/2addr v11, v12

    const/4 v12, 0x4

    sub-int/2addr v11, v12

    iget v15, v0, Lan;->aA:I

    move-wide/from16 v16, v13

    const/4 v14, 0x4

    int-to-double v12, v15

    invoke-static/range {v16 .. v17}, Ljava/lang/Math;->sin(D)D

    move-result-wide v15

    mul-double v12, v12, v15

    double-to-int v12, v12

    add-int v12, p4, v12

    iget-object v13, v0, Lai;->P:Laf;

    invoke-virtual {v13, v2}, Laf;->ao(I)I

    move-result v13

    add-int/2addr v12, v13

    sub-int/2addr v12, v14

    iget-object v13, v0, Lan;->ar:[I

    aget v13, v13, v10

    if-ne v13, v6, :cond_0

    iget-object v13, v0, Lan;->ao:Lf;

    invoke-virtual {v13, v1, v11, v12}, Lf;->a(Ljavax/microedition/lcdui/Graphics;II)V

    goto/16 :goto_9

    :cond_0
    iget-object v13, v0, Lan;->ar:[I

    aget v13, v13, v10

    const/4 v15, 0x3

    if-ne v13, v15, :cond_c

    iget-object v13, v0, Lai;->R:Lh;

    iget v13, v13, Lh;->g:I

    const/16 v16, 0x4

    const/16 v14, 0x1b

    const/16 v6, 0x29

    const v15, 0xffffff

    if-ne v13, v14, :cond_3

    iget v13, v0, Lan;->ax:I

    if-eqz v13, :cond_c

    iget-object v13, v0, Lai;->P:Laf;

    invoke-virtual {v13}, Laf;->aN()B

    move-result v13

    if-ne v9, v13, :cond_1

    invoke-virtual {v1, v15}, Ljavax/microedition/lcdui/Graphics;->setColor(I)V

    goto :goto_1

    :cond_1
    invoke-virtual {v1, v8}, Ljavax/microedition/lcdui/Graphics;->setColor(I)V

    :goto_1
    iget-object v14, v0, Lai;->P:Laf;

    invoke-virtual {v14, v2}, Laf;->an(I)I

    move-result v14

    add-int v14, p3, v14

    add-int/lit8 v14, v14, -0x4

    iget-object v15, v0, Lai;->P:Laf;

    invoke-virtual {v15, v2}, Laf;->ao(I)I

    move-result v15

    add-int v15, p4, v15

    add-int/lit8 v15, v15, -0x4

    invoke-static {v1, v14, v15, v11, v12}, Lan;->a(Ljavax/microedition/lcdui/Graphics;IIII)V

    if-ne v9, v13, :cond_2

    iget-object v13, v0, Lai;->P:Laf;

    invoke-virtual {v13, v9}, Laf;->S(I)B

    move-result v13

    invoke-static {v1, v6, v13, v11, v12}, Lah;->a(Ljavax/microedition/lcdui/Graphics;IIII)V

    goto :goto_2

    :cond_2
    iget-object v6, v0, Lai;->P:Laf;

    invoke-virtual {v6, v9}, Laf;->S(I)B

    move-result v6

    const/16 v13, 0x2a

    invoke-static {v1, v13, v6, v11, v12}, Lah;->a(Ljavax/microedition/lcdui/Graphics;IIII)V

    :goto_2
    invoke-static {v9}, Laf;->j(I)B

    move-result v6

    packed-switch v6, :pswitch_data_0

    goto/16 :goto_9

    :pswitch_0
    const/16 v6, 0x36

    goto :goto_3

    :pswitch_1
    const/16 v6, 0x35

    :goto_3
    invoke-static {v1, v6, v8, v11, v12}, Lah;->a(Ljavax/microedition/lcdui/Graphics;IIII)V

    goto/16 :goto_9

    :pswitch_2
    const/16 v6, 0x34

    goto :goto_3

    :cond_3
    iget v13, v0, Lan;->as:I

    const/4 v14, 0x2

    if-ne v13, v14, :cond_4

    iget v13, v0, Lan;->at:I

    rem-int/lit8 v13, v13, 0x6

    const/4 v14, 0x3

    if-ge v13, v14, :cond_5

    :goto_4
    invoke-virtual {v1, v15}, Ljavax/microedition/lcdui/Graphics;->setColor(I)V

    goto :goto_5

    :cond_4
    const/4 v14, 0x3

    if-ne v9, v4, :cond_5

    iget v13, v0, Lan;->as:I

    if-ne v13, v14, :cond_5

    goto :goto_4

    :cond_5
    invoke-virtual {v1, v8}, Ljavax/microedition/lcdui/Graphics;->setColor(I)V

    :goto_5
    iget v13, v0, Lan;->as:I

    const/4 v14, 0x4

    if-eq v13, v14, :cond_6

    const/4 v13, 0x2

    iget v15, v0, Lan;->as:I

    const/4 v8, 0x1

    if-eq v15, v8, :cond_7

    iget-object v8, v0, Lai;->P:Laf;

    invoke-virtual {v8, v2}, Laf;->an(I)I

    move-result v8

    add-int v8, p3, v8

    iget-object v15, v0, Lai;->P:Laf;

    invoke-virtual {v15, v2}, Laf;->ao(I)I

    move-result v15

    add-int v15, p4, v15

    invoke-static {v1, v8, v15, v11, v12}, Lan;->a(Ljavax/microedition/lcdui/Graphics;IIII)V

    goto :goto_6

    :cond_6
    const/4 v13, 0x2

    :cond_7
    :goto_6
    if-ne v9, v4, :cond_9

    iget v8, v0, Lan;->as:I

    const/4 v15, 0x3

    if-eq v8, v15, :cond_8

    goto :goto_7

    :cond_8
    const/4 v15, 0x1

    goto :goto_8

    :cond_9
    :goto_7
    iget v8, v0, Lan;->as:I

    const/4 v15, 0x1

    if-eq v8, v15, :cond_b

    iget v8, v0, Lan;->as:I

    if-eq v8, v13, :cond_b

    iget v8, v0, Lan;->as:I

    const/4 v14, 0x4

    if-ne v8, v14, :cond_a

    goto :goto_8

    :cond_a
    iget-object v6, v0, Lai;->P:Laf;

    invoke-virtual {v6, v9}, Laf;->S(I)B

    move-result v6

    const/16 v13, 0x2a

    invoke-static {v1, v13, v6, v11, v12}, Lah;->a(Ljavax/microedition/lcdui/Graphics;IIII)V

    goto :goto_a

    :cond_b
    :goto_8
    iget-object v8, v0, Lai;->P:Laf;

    invoke-virtual {v8, v9}, Laf;->S(I)B

    move-result v8

    invoke-static {v1, v6, v8, v11, v12}, Lah;->a(Ljavax/microedition/lcdui/Graphics;IIII)V

    goto :goto_a

    :cond_c
    :goto_9
    const/4 v15, 0x1

    :goto_a
    add-int/lit8 v10, v10, 0x1

    add-int/2addr v3, v7

    add-int/lit8 v9, v9, 0x1

    const/4 v6, 0x1

    const/4 v8, 0x0

    goto/16 :goto_0

    :cond_d
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private b(Z)V
    .locals 1

    const/16 v0, 0x258

    iput v0, p0, Lan;->aS:I

    iput-boolean p1, p0, Lan;->aT:Z

    return-void
.end method

.method private b([BB)V
    .locals 1

    iput-byte p2, p0, Lan;->D:B

    iget-byte p2, p0, Lan;->D:B

    aget-byte p1, p1, p2

    iget-object p2, p0, Lan;->aK:[Z

    aget-boolean p2, p2, p1

    iget-byte v0, p0, Lan;->E:B

    if-ne p1, v0, :cond_0

    if-eqz p2, :cond_1

    :cond_0
    iget-object p2, p0, Lai;->S:Lad;

    invoke-virtual {p2}, Lad;->b()V

    int-to-byte p1, p1

    iput-byte p1, p0, Lan;->E:B

    :cond_1
    return-void
.end method

.method private c()V
    .locals 2

    iget-object v0, p0, Lai;->P:Laf;

    invoke-virtual {v0}, Laf;->aP()B

    move-result v0

    iget-object v1, p0, Lai;->P:Laf;

    invoke-virtual {v1, v0}, Laf;->al(I)I

    move-result v0

    sput v0, Lan;->aB:I

    const/16 v0, 0xa

    iput v0, p0, Lan;->aA:I

    return-void
.end method

.method private c(I)V
    .locals 13

    iget-boolean v0, p0, Lan;->az:Z

    const/4 v1, 0x3

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v0, :cond_0

    sget-object v0, Lan;->ay:[I

    iget-object v4, p0, Lai;->P:Laf;

    invoke-virtual {v4, v3, v1}, Laf;->c(II)I

    move-result v4

    shl-int/2addr v4, v2

    aget v0, v0, v4

    iput v0, p0, Lan;->ai:I

    goto :goto_0

    :cond_0
    iput v3, p0, Lan;->ai:I

    :goto_0
    iget-object v0, p0, Lai;->R:Lh;

    iget v0, v0, Lh;->g:I

    const/4 v4, 0x5

    const/4 v5, 0x2

    const/4 v6, 0x7

    const/16 v7, 0x1b

    const/16 v8, 0xa

    if-eq v0, v7, :cond_8

    iget v0, p0, Lan;->as:I

    const/4 v9, 0x4

    const/4 v10, 0x6

    const/16 v11, 0x8

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_3

    :pswitch_0
    iget-object v0, p0, Lan;->ap:Lf;

    invoke-virtual {v0}, Lf;->a()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lan;->aq:Lf;

    invoke-virtual {v0, p1}, Lf;->a(I)Z

    iget-object v0, p0, Lan;->ap:Lf;

    invoke-virtual {v0, p1}, Lf;->a(I)Z

    goto/16 :goto_3

    :cond_1
    invoke-direct {p0, v11}, Lan;->e(I)V

    iget-object v0, p0, Lai;->R:Lh;

    const/16 v3, 0xf

    invoke-virtual {v0, v3}, Lh;->f(I)V

    goto/16 :goto_3

    :pswitch_1
    iget v0, p0, Lan;->av:I

    add-int/2addr v0, v2

    iput v0, p0, Lan;->av:I

    sget v0, Lan;->b:I

    sub-int/2addr v0, v2

    invoke-direct {p0, v0}, Lan;->d(I)[I

    move-result-object v0

    iget v8, p0, Lan;->aw:I

    packed-switch v8, :pswitch_data_1

    const/4 v0, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v8, 0x0

    goto :goto_1

    :pswitch_2
    aget v5, v0, v9

    aget v4, v0, v4

    aget v8, v0, v10

    aget v0, v0, v6

    goto :goto_1

    :pswitch_3
    aget v5, v0, v5

    aget v8, v0, v1

    aget v9, v0, v9

    aget v0, v0, v4

    move v4, v8

    move v8, v9

    goto :goto_1

    :pswitch_4
    aget v4, v0, v3

    aget v8, v0, v2

    aget v5, v0, v5

    aget v0, v0, v1

    move v12, v5

    move v5, v4

    move v4, v8

    move v8, v12

    :goto_1
    sub-int/2addr v8, v5

    invoke-static {v8}, Ljava/lang/Math;->abs(I)I

    move-result v5

    sub-int/2addr v0, v4

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    iget v4, p0, Lan;->av:I

    if-le v4, v5, :cond_7

    iget v4, p0, Lan;->av:I

    if-le v4, v0, :cond_7

    iget v0, p0, Lan;->aw:I

    add-int/2addr v0, v2

    iput v0, p0, Lan;->aw:I

    iput v3, p0, Lan;->av:I

    iget v0, p0, Lan;->aw:I

    if-lt v0, v1, :cond_7

    invoke-direct {p0, v6}, Lan;->e(I)V

    goto/16 :goto_3

    :pswitch_5
    iget v0, p0, Lan;->at:I

    if-le v0, v11, :cond_7

    iget-object v0, p0, Lai;->P:Laf;

    invoke-virtual {v0}, Laf;->aN()B

    move-result v0

    if-lt v0, v10, :cond_2

    invoke-direct {p0, v11}, Lan;->e(I)V

    iget-object v0, p0, Lai;->P:Laf;

    iput v10, v0, Laf;->d:I

    iput v10, p0, Lan;->c:I

    iget-object v0, p0, Lai;->P:Laf;

    iput-byte v10, v0, Laf;->O:B

    iget-object v0, p0, Lai;->R:Lh;

    invoke-virtual {v0, v7}, Lh;->e(I)V

    goto/16 :goto_3

    :cond_2
    invoke-direct {p0, v10}, Lan;->e(I)V

    goto/16 :goto_3

    :pswitch_6
    iget v0, p0, Lan;->at:I

    if-le v0, v11, :cond_7

    iget v0, p0, Lan;->aA:I

    if-lt v0, v8, :cond_3

    iget v0, p0, Lan;->aA:I

    sub-int/2addr v0, v8

    iput v0, p0, Lan;->aA:I

    :cond_3
    iget v0, p0, Lan;->aA:I

    if-ge v0, v8, :cond_7

    invoke-direct {p0, v4}, Lan;->e(I)V

    goto/16 :goto_3

    :pswitch_7
    iget v0, p0, Lan;->at:I

    const/16 v3, 0x1e

    if-le v0, v3, :cond_7

    invoke-direct {p0, v9}, Lan;->e(I)V

    goto/16 :goto_3

    :pswitch_8
    iget v0, p0, Lan;->at:I

    if-le v0, v11, :cond_7

    invoke-direct {p0, v1}, Lan;->e(I)V

    goto/16 :goto_3

    :pswitch_9
    iget v0, p0, Lan;->at:I

    const/16 v4, 0x32

    if-lt v0, v4, :cond_5

    iget-object v0, p0, Lan;->ar:[I

    iget v4, p0, Lan;->au:I

    aget v0, v0, v4

    if-ne v0, v1, :cond_6

    iget-object v0, p0, Lan;->ao:Lf;

    iget-object v4, p0, Lai;->P:Laf;

    iget-object v8, p0, Lai;->P:Laf;

    invoke-virtual {v8}, Laf;->aN()B

    move-result v8

    iget v9, p0, Lan;->au:I

    invoke-virtual {v4, v8, v9}, Laf;->h(II)I

    move-result v4

    invoke-static {v4}, Laf;->T(I)S

    move-result v4

    invoke-virtual {v0, v4, v3}, Lf;->a(II)V

    iput v3, p0, Lan;->at:I

    iget v0, p0, Lan;->au:I

    add-int/2addr v0, v2

    iput v0, p0, Lan;->au:I

    iget v0, p0, Lan;->au:I

    iget-object v3, p0, Lai;->P:Laf;

    iget-object v4, p0, Lai;->P:Laf;

    invoke-virtual {v4}, Laf;->aN()B

    move-result v4

    invoke-virtual {v3, v4}, Laf;->ak(I)I

    move-result v3

    if-ne v0, v3, :cond_4

    invoke-direct {p0, v5}, Lan;->e(I)V

    goto :goto_3

    :cond_4
    iget-object v0, p0, Lan;->ar:[I

    iget v3, p0, Lan;->au:I

    aput v2, v0, v3

    iput-boolean v2, p0, Lan;->az:Z

    goto :goto_2

    :cond_5
    iget v0, p0, Lan;->at:I

    if-ne v0, v8, :cond_6

    iget-object v0, p0, Lan;->ar:[I

    iget v4, p0, Lan;->au:I

    aget v0, v0, v4

    if-ne v0, v2, :cond_6

    iget-object v0, p0, Lan;->ao:Lf;

    iget-object v4, p0, Lai;->P:Laf;

    iget-object v5, p0, Lai;->P:Laf;

    invoke-virtual {v5}, Laf;->aN()B

    move-result v5

    iget v8, p0, Lan;->au:I

    invoke-virtual {v4, v5, v8}, Laf;->h(II)I

    move-result v4

    invoke-static {v4}, Laf;->T(I)S

    move-result v4

    invoke-virtual {v0, v4, v3}, Lf;->a(II)V

    iget-object v0, p0, Lan;->ar:[I

    iget v4, p0, Lan;->au:I

    aput v1, v0, v4

    iput-boolean v3, p0, Lan;->az:Z

    :cond_6
    :goto_2
    iget v0, p0, Lan;->at:I

    add-int/2addr v0, v2

    iput v0, p0, Lan;->at:I

    :cond_7
    :goto_3
    iget v0, p0, Lan;->at:I

    add-int/2addr v0, v2

    iput v0, p0, Lan;->at:I

    goto :goto_4

    :cond_8
    iget-object v0, p0, Lai;->R:Lh;

    iget v0, v0, Lh;->g:I

    if-ne v0, v7, :cond_c

    iget v0, p0, Lan;->ax:I

    if-ne v0, v2, :cond_a

    iget v0, p0, Lan;->aA:I

    const/16 v2, 0x3c

    if-ge v0, v2, :cond_9

    iget v0, p0, Lan;->aA:I

    add-int/2addr v0, v4

    iput v0, p0, Lan;->aA:I

    goto :goto_4

    :cond_9
    iput v2, p0, Lan;->aA:I

    iput v5, p0, Lan;->ax:I

    goto :goto_4

    :cond_a
    iget v0, p0, Lan;->ax:I

    if-ne v0, v1, :cond_c

    iget v0, p0, Lan;->aA:I

    if-lt v0, v8, :cond_b

    iget v0, p0, Lan;->aA:I

    sub-int/2addr v0, v8

    iput v0, p0, Lan;->aA:I

    :cond_b
    iget v0, p0, Lan;->aA:I

    if-ge v0, v8, :cond_c

    invoke-direct {p0, v3}, Lan;->e(I)V

    iput v3, p0, Lan;->ax:I

    iget-object v0, p0, Lai;->R:Lh;

    const/16 v2, 0x19

    invoke-virtual {v0, v2}, Lh;->e(I)V

    iput v8, p0, Lan;->aA:I

    :cond_c
    :goto_4
    iget v0, p0, Lan;->al:I

    add-int/2addr v0, p1

    iput v0, p0, Lan;->al:I

    iget v0, p0, Lan;->ag:I

    mul-int/lit8 v0, v0, 0x7

    iget v2, p0, Lan;->aj:I

    add-int/2addr v0, v2

    shr-int/2addr v0, v1

    iget v2, p0, Lan;->ah:I

    mul-int/lit8 v2, v2, 0x7

    iget v3, p0, Lan;->ak:I

    add-int/2addr v2, v3

    shr-int/lit8 v1, v2, 0x3

    iput v0, p0, Lan;->ag:I

    iput v1, p0, Lan;->ah:I

    iget-object v0, p0, Lai;->R:Lh;

    iget v0, v0, Lh;->g:I

    if-ne v0, v7, :cond_e

    iget-object v0, p0, Lan;->ao:Lf;

    invoke-virtual {v0}, Lf;->a()Z

    move-result v0

    if-eqz v0, :cond_d

    iget-object v0, p0, Lan;->ao:Lf;

    invoke-virtual {v0, p1}, Lf;->a(I)Z

    :cond_d
    return-void

    :cond_e
    iget-object v0, p0, Lan;->an:Lf;

    invoke-virtual {v0}, Lf;->a()Z

    move-result v0

    if-eqz v0, :cond_f

    iget-object v0, p0, Lan;->an:Lf;

    invoke-virtual {v0, p1}, Lf;->a(I)Z

    :cond_f
    iget-object v0, p0, Lan;->am:Lf;

    invoke-virtual {v0}, Lf;->a()Z

    move-result v0

    if-eqz v0, :cond_10

    iget-object v0, p0, Lan;->am:Lf;

    invoke-virtual {v0, p1}, Lf;->a(I)Z

    :cond_10
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
    .end packed-switch
.end method

.method private d()V
    .locals 2

    iget-object v0, p0, Lai;->P:Laf;

    iget v1, p0, Lan;->c:I

    invoke-virtual {v0, v1}, Laf;->av(I)V

    return-void
.end method

.method private d(II)V
    .locals 2

    iget-object v0, p0, Lai;->R:Lh;

    iget v0, v0, Lh;->g:I

    const/16 v1, 0x1b

    if-ne v0, v1, :cond_0

    return-void

    :cond_0
    iput p1, p0, Lan;->aj:I

    iput p2, p0, Lan;->ak:I

    const/4 p1, 0x0

    iput p1, p0, Lan;->al:I

    return-void
.end method

.method private d(I)[I
    .locals 9

    iget-object v0, p0, Lai;->P:Laf;

    invoke-virtual {v0, p1}, Laf;->an(I)I

    move-result v1

    iget-object v0, p0, Lai;->P:Laf;

    invoke-virtual {v0, p1}, Laf;->ao(I)I

    move-result v2

    iget-object v0, p0, Lai;->P:Laf;

    invoke-virtual {v0, p1}, Laf;->ap(I)I

    move-result v3

    iget-object v0, p0, Lai;->P:Laf;

    invoke-virtual {v0, p1}, Laf;->aq(I)I

    move-result v4

    iget-object v0, p0, Lai;->P:Laf;

    invoke-virtual {v0, p1}, Laf;->ar(I)I

    move-result v5

    iget-object v0, p0, Lai;->P:Laf;

    invoke-virtual {v0, p1}, Laf;->as(I)I

    move-result v6

    iget-object v0, p0, Lai;->P:Laf;

    add-int/lit8 p1, p1, 0x1

    invoke-virtual {v0, p1}, Laf;->an(I)I

    move-result v7

    iget-object v0, p0, Lai;->P:Laf;

    invoke-virtual {v0, p1}, Laf;->ao(I)I

    move-result v8

    filled-new-array/range {v1 .. v8}, [I

    move-result-object p1

    return-object p1
.end method

.method private e(I)V
    .locals 6

    const/4 v0, -0x1

    const/4 v1, 0x1

    const/4 v2, 0x0

    packed-switch p1, :pswitch_data_0

    goto/16 :goto_0

    :pswitch_0
    sget v3, Lan;->b:I

    invoke-direct {p0, v3}, Lan;->d(I)[I

    move-result-object v3

    aget v4, v3, v2

    aget v1, v3, v1

    invoke-direct {p0, v4, v1}, Lan;->d(II)V

    iget-object v1, p0, Lai;->P:Laf;

    sget v3, Lan;->b:I

    int-to-byte v3, v3

    iput-byte v3, v1, Laf;->O:B

    sput v0, Lan;->b:I

    iget-object v0, p0, Lai;->P:Laf;

    iget-byte v0, v0, Laf;->O:B

    iput v0, p0, Lan;->c:I

    iget-object v0, p0, Lai;->P:Laf;

    iget v1, p0, Lan;->c:I

    iput v1, v0, Laf;->d:I

    iput-boolean v2, p0, Lan;->aD:Z

    goto :goto_0

    :pswitch_1
    iget-object v1, p0, Lai;->P:Laf;

    invoke-virtual {v1}, Laf;->aP()B

    move-result v1

    mul-int/lit8 v1, v1, 0x3

    add-int/lit8 v3, v1, 0x1

    sget-object v4, Ln;->w:[I

    aget v4, v4, v1

    if-eq v4, v0, :cond_1

    iget-object v4, p0, Lan;->ap:Lf;

    sget-object v5, Ln;->w:[I

    aget v1, v5, v1

    invoke-virtual {v4, v1, v2}, Lf;->a(II)V

    sget-object v1, Ln;->w:[I

    aget v1, v1, v3

    if-eq v1, v0, :cond_0

    iget-object v0, p0, Lan;->aq:Lf;

    sget-object v1, Ln;->w:[I

    aget v1, v1, v3

    invoke-virtual {v0, v1, v2}, Lf;->a(II)V

    :cond_0
    iput v2, p0, Lan;->av:I

    iput v2, p0, Lan;->aw:I

    goto :goto_0

    :cond_1
    const/16 p1, 0x8

    invoke-direct {p0, p1}, Lan;->e(I)V

    iget-object v0, p0, Lai;->R:Lh;

    const/16 v1, 0xf

    invoke-virtual {v0, v1}, Lh;->f(I)V

    goto :goto_0

    :pswitch_2
    iput v2, p0, Lan;->av:I

    iput v2, p0, Lan;->aw:I

    iput-boolean v1, p0, Lan;->aD:Z

    sget v0, Lan;->b:I

    invoke-direct {p0, v0}, Lan;->d(I)[I

    move-result-object v0

    sget v3, Lan;->b:I

    sub-int/2addr v3, v1

    invoke-direct {p0, v3}, Lan;->d(I)[I

    move-result-object v3

    aget v4, v0, v2

    aget v5, v3, v2

    add-int/2addr v4, v5

    shr-int/2addr v4, v1

    aget v0, v0, v1

    aget v3, v3, v1

    add-int/2addr v0, v3

    shr-int/2addr v0, v1

    invoke-direct {p0, v4, v0}, Lan;->d(II)V

    goto :goto_0

    :pswitch_3
    invoke-direct {p0, v2}, Lan;->q(I)V

    goto :goto_0

    :pswitch_4
    const/16 v0, 0x3c

    iput v0, p0, Lan;->aA:I

    iget-object v0, p0, Lan;->ar:[I

    aput v1, v0, v2

    iput-boolean v1, p0, Lan;->az:Z

    :goto_0
    :pswitch_5
    iput v2, p0, Lan;->at:I

    iput p1, p0, Lan;->as:I

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_4
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private e(II)V
    .locals 1

    iget-object v0, p0, Lai;->P:Laf;

    iput p1, p0, Lan;->c:I

    iget p1, p0, Lan;->c:I

    invoke-virtual {v0, p2, p1}, Laf;->i(II)V

    return-void
.end method

.method private e()Z
    .locals 1

    iget-object v0, p0, Lai;->P:Laf;

    invoke-virtual {v0}, Laf;->aT()[I

    move-result-object v0

    iput-object v0, p0, Lan;->aO:[I

    iget-object v0, p0, Lan;->aO:[I

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lan;->e(I)V

    :cond_0
    iget-object v0, p0, Lai;->P:Laf;

    invoke-virtual {v0}, Laf;->aU()V

    const/4 v0, 0x0

    return v0
.end method

.method private f()V
    .locals 3

    iget v0, p0, Lan;->aU:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_2

    iget-object v0, p0, Lai;->P:Laf;

    iget v0, v0, Laf;->N:I

    const/4 v2, 0x3

    if-ne v0, v2, :cond_0

    iget-object v0, p0, Lai;->P:Laf;

    invoke-virtual {v0}, Laf;->J()[B

    move-result-object v0

    iget v2, p0, Lan;->aU:I

    int-to-byte v2, v2

    invoke-direct {p0, v0, v2}, Lan;->b([BB)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lai;->P:Laf;

    invoke-virtual {v0}, Laf;->J()[B

    move-result-object v0

    iget v2, p0, Lan;->aU:I

    int-to-byte v2, v2

    invoke-direct {p0, v0, v2}, Lan;->a([BB)V

    :goto_0
    iget v0, p0, Lan;->aV:I

    if-lez v0, :cond_1

    iget-object v0, p0, Lai;->R:Lh;

    const/16 v2, 0xa

    goto :goto_1

    :cond_1
    iget-object v0, p0, Lai;->R:Lh;

    const/16 v2, 0x8

    :goto_1
    invoke-virtual {v0, v2}, Lh;->d(I)V

    iput v1, p0, Lan;->aU:I

    :cond_2
    return-void
.end method

.method private f(II)Z
    .locals 4

    const/16 v0, 0x14

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lah;->c(II)I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    sub-int/2addr p1, v2

    invoke-static {v0, v1}, Lah;->d(II)I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    sub-int/2addr p2, v2

    invoke-static {v0, v1}, Lah;->c(II)I

    move-result v2

    add-int/2addr v2, p1

    invoke-static {v0, v1}, Lah;->d(II)I

    move-result v0

    add-int/2addr v0, p2

    iget v3, p0, Lan;->aP:I

    if-ltz v3, :cond_0

    iget v3, p0, Lan;->aQ:I

    if-ltz v3, :cond_0

    iget v3, p0, Lan;->aP:I

    if-lt v3, p1, :cond_0

    iget p1, p0, Lan;->aP:I

    if-gt p1, v2, :cond_0

    iget p1, p0, Lan;->aQ:I

    if-lt p1, p2, :cond_0

    iget p1, p0, Lan;->aQ:I

    if-gt p1, v0, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    return v1
.end method

.method private g()S
    .locals 1

    iget-object v0, p0, Lai;->P:Laf;

    invoke-virtual {v0}, Laf;->a()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x7

    return v0

    :cond_0
    const/16 v0, 0x9

    return v0
.end method

.method private h()I
    .locals 4

    const/4 v0, 0x1

    const/4 v1, 0x1

    :goto_0
    const/4 v2, 0x7

    if-ge v0, v2, :cond_1

    iget-object v2, p0, Lai;->P:Laf;

    invoke-virtual {v2, v0}, Laf;->aA(I)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-static {v0}, Laf;->az(I)B

    move-result v2

    iget-object v3, p0, Lai;->P:Laf;

    invoke-virtual {v3}, Laf;->I()I

    move-result v3

    if-ge v2, v3, :cond_0

    add-int/lit8 v1, v1, 0x1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method private q(I)V
    .locals 2

    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x5

    if-ge v0, v1, :cond_0

    iget-object v1, p0, Lan;->ar:[I

    aput p1, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private r(I)V
    .locals 3

    sget-object v0, Lan;->aL:[[I

    aget-object p1, v0, p1

    iget-object v0, p0, Lan;->W:[I

    iget-object v1, p0, Lan;->W:[I

    array-length v1, v1

    const/4 v2, 0x0

    invoke-static {p1, v2, v0, v2, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iput v2, p0, Lan;->V:I

    return-void
.end method

.method private s(I)V
    .locals 17

    move-object/from16 v0, p0

    iget-object v1, v0, Lai;->P:Laf;

    iget v1, v1, Laf;->N:I

    iget v2, v0, Lan;->V:I

    const/4 v3, 0x2

    if-ne v1, v3, :cond_0

    shl-int/lit8 v1, p1, 0x6

    const/16 v4, 0x4ccc

    invoke-static {v4, v1}, Lam;->a(II)I

    move-result v1

    add-int/2addr v2, v1

    :cond_0
    invoke-static {v2}, Lam;->e(I)I

    move-result v1

    iput v1, v0, Lan;->V:I

    sget-object v1, Lan;->aL:[[I

    const/4 v2, 0x4

    aget-object v1, v1, v2

    sget-object v4, Lan;->aN:[I

    iget-object v5, v0, Lai;->P:Laf;

    iget v5, v5, Laf;->N:I

    const/4 v6, 0x5

    const/4 v7, 0x1

    const/4 v8, 0x0

    const/4 v9, 0x3

    if-ne v5, v3, :cond_1

    sget-object v1, Lan;->aL:[[I

    aget-object v1, v1, v6

    aget v5, v1, v8

    aget v10, v1, v3

    iget v11, v0, Lan;->V:I

    invoke-static {v5, v10, v4, v11}, Lam;->a(II[II)V

    iget-object v5, v0, Lan;->W:[I

    aget v10, v4, v8

    aput v10, v5, v8

    iget-object v5, v0, Lan;->W:[I

    aget v10, v1, v7

    aput v10, v5, v7

    iget-object v5, v0, Lan;->W:[I

    aget v10, v4, v7

    aput v10, v5, v3

    aget v5, v1, v9

    aget v10, v1, v6

    iget v11, v0, Lan;->V:I

    invoke-static {v5, v10, v4, v11}, Lam;->a(II[II)V

    iget-object v5, v0, Lan;->W:[I

    aget v10, v4, v8

    aput v10, v5, v9

    iget-object v5, v0, Lan;->W:[I

    aget v1, v1, v2

    aput v1, v5, v2

    iget-object v1, v0, Lan;->W:[I

    aget v4, v4, v7

    aput v4, v1, v6

    goto :goto_0

    :cond_1
    aget v5, v1, v8

    aget v10, v1, v3

    iget v11, v0, Lan;->V:I

    invoke-static {v5, v10, v4, v11}, Lam;->a(II[II)V

    iget-object v5, v0, Lan;->W:[I

    iget-object v10, v0, Lan;->W:[I

    aget v10, v10, v8

    mul-int/lit8 v10, v10, 0x7

    aget v11, v4, v8

    iget-byte v12, v0, Lan;->D:B

    shl-int/lit8 v12, v12, 0xf

    rsub-int v12, v12, -0x3333

    add-int/2addr v11, v12

    add-int/2addr v10, v11

    shr-int/2addr v10, v9

    aput v10, v5, v8

    iget-object v5, v0, Lan;->W:[I

    aget v10, v1, v7

    aput v10, v5, v7

    iget-object v5, v0, Lan;->W:[I

    aget v10, v4, v7

    aput v10, v5, v3

    aget v5, v1, v9

    aget v10, v1, v6

    iget v11, v0, Lan;->V:I

    invoke-static {v5, v10, v4, v11}, Lam;->a(II[II)V

    iget-object v5, v0, Lan;->W:[I

    iget-object v10, v0, Lan;->W:[I

    aget v10, v10, v9

    mul-int/lit8 v10, v10, 0x7

    aget v11, v4, v8

    iget-byte v12, v0, Lan;->D:B

    shl-int/lit8 v12, v12, 0xf

    rsub-int v12, v12, -0x3333

    add-int/2addr v11, v12

    add-int/2addr v10, v11

    shr-int/2addr v10, v9

    aput v10, v5, v9

    iget-object v5, v0, Lan;->W:[I

    aget v1, v1, v2

    aput v1, v5, v2

    iget-object v1, v0, Lan;->W:[I

    aget v4, v4, v7

    aput v4, v1, v6

    :goto_0
    iget-object v10, v0, Lan;->H:Ljavax/microedition/m3g/Transform;

    iget-object v1, v0, Lan;->W:[I

    aget v1, v1, v8

    shl-int/lit8 v11, v1, 0x3

    iget-object v1, v0, Lan;->W:[I

    aget v1, v1, v7

    shl-int/lit8 v12, v1, 0x3

    iget-object v1, v0, Lan;->W:[I

    aget v1, v1, v3

    shl-int/lit8 v13, v1, 0x3

    iget-object v1, v0, Lan;->W:[I

    aget v1, v1, v9

    shl-int/lit8 v14, v1, 0x3

    iget-object v1, v0, Lan;->W:[I

    aget v1, v1, v2

    shl-int/lit8 v15, v1, 0x3

    iget-object v1, v0, Lan;->W:[I

    aget v1, v1, v6

    shl-int/lit8 v16, v1, 0x3

    invoke-static/range {v10 .. v16}, Laf;->a(Ljavax/microedition/m3g/Transform;IIIIII)V

    iget-boolean v1, v0, Lan;->aM:Z

    if-eqz v1, :cond_2

    iput-boolean v7, v0, Lan;->F:Z

    iput-boolean v8, v0, Lan;->aM:Z

    return-void

    :cond_2
    iget-boolean v1, v0, Lan;->F:Z

    if-nez v1, :cond_3

    iput-boolean v7, v0, Lan;->aM:Z

    :cond_3
    return-void
.end method

.method private t(I)V
    .locals 6

    const/4 v0, 0x0

    iput v0, p0, Lan;->aR:I

    const/16 v1, 0xb

    const v2, 0x10040

    const v3, 0x8010

    const/4 v4, 0x2

    const/4 v5, 0x1

    packed-switch p1, :pswitch_data_0

    :pswitch_0
    goto/16 :goto_5

    :pswitch_1
    iget-object p1, p0, Lai;->R:Lh;

    iget-object v0, p0, Lai;->R:Lh;

    invoke-virtual {v0}, Lh;->g()I

    move-result v0

    invoke-virtual {p1, v0}, Lh;->j(I)I

    move-result p1

    if-ne p1, v4, :cond_4

    goto/16 :goto_2

    :pswitch_2
    iget-object p1, p0, Lai;->R:Lh;

    iget-object v0, p0, Lai;->R:Lh;

    invoke-virtual {v0}, Lh;->g()I

    move-result v0

    invoke-virtual {p1, v0}, Lh;->j(I)I

    move-result p1

    if-ne p1, v5, :cond_4

    goto/16 :goto_2

    :pswitch_3
    iget-object p1, p0, Lai;->R:Lh;

    iget-object v0, p0, Lai;->R:Lh;

    invoke-virtual {v0}, Lh;->g()I

    move-result v0

    invoke-virtual {p1, v0}, Lh;->j(I)I

    move-result p1

    if-nez p1, :cond_4

    goto/16 :goto_2

    :pswitch_4
    iget-object p1, p0, Lai;->R:Lh;

    iget-object v0, p0, Lai;->R:Lh;

    invoke-virtual {v0}, Lh;->g()I

    move-result v0

    invoke-virtual {p1, v0}, Lh;->j(I)I

    move-result p1

    if-ne p1, v4, :cond_4

    goto/16 :goto_1

    :pswitch_5
    iget-object p1, p0, Lai;->R:Lh;

    iget-object v0, p0, Lai;->R:Lh;

    invoke-virtual {v0}, Lh;->g()I

    move-result v0

    invoke-virtual {p1, v0}, Lh;->j(I)I

    move-result p1

    if-ne p1, v5, :cond_4

    goto/16 :goto_1

    :pswitch_6
    iget-object p1, p0, Lai;->R:Lh;

    iget-object v0, p0, Lai;->R:Lh;

    invoke-virtual {v0}, Lh;->g()I

    move-result v0

    invoke-virtual {p1, v0}, Lh;->j(I)I

    move-result p1

    if-nez p1, :cond_4

    goto/16 :goto_1

    :pswitch_7
    iget-object p1, p0, Lai;->R:Lh;

    iget-object v0, p0, Lai;->R:Lh;

    invoke-virtual {v0}, Lh;->g()I

    move-result v0

    invoke-virtual {p1, v0}, Lh;->j(I)I

    move-result p1

    const/4 v0, 0x6

    if-ne p1, v0, :cond_0

    :goto_0
    iget p1, p0, Lan;->aR:I

    or-int/lit16 p1, p1, 0x1020

    goto/16 :goto_3

    :cond_0
    iget-object p1, p0, Lai;->R:Lh;

    iget-object v1, p0, Lai;->R:Lh;

    invoke-virtual {v1}, Lh;->g()I

    move-result v1

    invoke-virtual {p1, v1, v0}, Lh;->b(II)V

    iget-object p1, p0, Lai;->R:Lh;

    invoke-virtual {p1, v0}, Lh;->k(I)V

    goto/16 :goto_4

    :pswitch_8
    iget-object p1, p0, Lai;->R:Lh;

    iget-object v0, p0, Lai;->R:Lh;

    invoke-virtual {v0}, Lh;->g()I

    move-result v0

    invoke-virtual {p1, v0}, Lh;->j(I)I

    move-result p1

    const/4 v0, 0x5

    if-ne p1, v0, :cond_0

    goto :goto_0

    :pswitch_9
    iget-object p1, p0, Lai;->R:Lh;

    iget-object v0, p0, Lai;->R:Lh;

    invoke-virtual {v0}, Lh;->g()I

    move-result v0

    invoke-virtual {p1, v0}, Lh;->j(I)I

    move-result p1

    const/4 v0, 0x4

    if-ne p1, v0, :cond_0

    goto :goto_0

    :pswitch_a
    iget-object p1, p0, Lai;->R:Lh;

    iget-object v0, p0, Lai;->R:Lh;

    invoke-virtual {v0}, Lh;->g()I

    move-result v0

    invoke-virtual {p1, v0}, Lh;->j(I)I

    move-result p1

    const/4 v0, 0x3

    if-ne p1, v0, :cond_0

    goto :goto_0

    :pswitch_b
    iget-object p1, p0, Lai;->R:Lh;

    iget-object v0, p0, Lai;->R:Lh;

    invoke-virtual {v0}, Lh;->g()I

    move-result v0

    invoke-virtual {p1, v0}, Lh;->j(I)I

    move-result p1

    if-ne p1, v4, :cond_1

    iget-object p1, p0, Lai;->R:Lh;

    iget p1, p1, Lh;->g:I

    if-eq p1, v1, :cond_3

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lai;->R:Lh;

    iget-object v0, p0, Lai;->R:Lh;

    invoke-virtual {v0}, Lh;->g()I

    move-result v0

    invoke-virtual {p1, v0, v4}, Lh;->b(II)V

    iget-object p1, p0, Lai;->R:Lh;

    invoke-virtual {p1, v4}, Lh;->k(I)V

    goto :goto_4

    :pswitch_c
    iget-object p1, p0, Lai;->R:Lh;

    iget-object v0, p0, Lai;->R:Lh;

    invoke-virtual {v0}, Lh;->g()I

    move-result v0

    invoke-virtual {p1, v0}, Lh;->j(I)I

    move-result p1

    if-ne p1, v5, :cond_2

    iget-object p1, p0, Lai;->R:Lh;

    iget p1, p1, Lh;->g:I

    if-eq p1, v1, :cond_3

    goto/16 :goto_0

    :cond_2
    iget-object p1, p0, Lai;->R:Lh;

    iget-object v0, p0, Lai;->R:Lh;

    invoke-virtual {v0}, Lh;->g()I

    move-result v0

    invoke-virtual {p1, v0, v5}, Lh;->b(II)V

    iget-object p1, p0, Lai;->R:Lh;

    invoke-virtual {p1, v5}, Lh;->k(I)V

    goto :goto_4

    :pswitch_d
    iget-object p1, p0, Lai;->R:Lh;

    iget-object v2, p0, Lai;->R:Lh;

    invoke-virtual {v2}, Lh;->g()I

    move-result v2

    invoke-virtual {p1, v2}, Lh;->j(I)I

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lai;->R:Lh;

    iget p1, p1, Lh;->g:I

    if-eq p1, v1, :cond_3

    goto/16 :goto_0

    :goto_1
    :pswitch_e
    iget p1, p0, Lan;->aR:I

    or-int/2addr p1, v2

    goto :goto_3

    :goto_2
    :pswitch_f
    iget p1, p0, Lan;->aR:I

    or-int/2addr p1, v3

    goto :goto_3

    :pswitch_10
    iget p1, p0, Lan;->aR:I

    or-int/lit16 p1, p1, 0x4100

    goto :goto_3

    :pswitch_11
    iget p1, p0, Lan;->aR:I

    or-int/lit16 p1, p1, 0x2004

    :goto_3
    iput p1, p0, Lan;->aR:I

    :cond_3
    :goto_4
    const/4 p1, -0x1

    iput p1, p0, Lan;->aP:I

    iput p1, p0, Lan;->aQ:I

    :cond_4
    :goto_5
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x3
        :pswitch_11
        :pswitch_10
        :pswitch_0
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method private u(I)V
    .locals 6

    iget-object v0, p0, Lai;->P:Laf;

    invoke-virtual {v0}, Laf;->J()[B

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_0

    aget-byte v4, v0, v3

    iget-byte v5, p0, Lan;->E:B

    if-eq v4, v5, :cond_0

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    add-int/2addr v3, p1

    const/4 v0, 0x1

    if-gez v3, :cond_1

    add-int/lit8 v2, v1, -0x1

    goto :goto_1

    :cond_1
    if-lt v3, v1, :cond_2

    goto :goto_1

    :cond_2
    move v2, v3

    :goto_1
    iget-object v1, p0, Lai;->P:Laf;

    invoke-virtual {v1}, Laf;->J()[B

    move-result-object v1

    array-length v1, v1

    if-le v1, v0, :cond_3

    iput v2, p0, Lan;->aU:I

    iput p1, p0, Lan;->aV:I

    iget p1, p0, Lan;->aU:I

    const/4 v0, -0x1

    if-eq p1, v0, :cond_3

    invoke-direct {p0}, Lan;->f()V

    :cond_3
    iget-object p1, p0, Lai;->P:Laf;

    const/4 v0, 0x3

    invoke-virtual {p1, v0}, Laf;->d(I)V

    return-void
.end method


# virtual methods
.method public final A()V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lan;->aR:I

    const/4 v0, -0x1

    iput v0, p0, Lan;->aP:I

    iput v0, p0, Lan;->aQ:I

    return-void
.end method

.method public final I()V
    .locals 2

    iget v0, p0, Lan;->aU:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    invoke-direct {p0}, Lan;->f()V

    :cond_0
    return-void
.end method

.method public final J()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public final K()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public final L()Z
    .locals 1

    iget-boolean v0, p0, Lan;->aT:Z

    return v0
.end method

.method public final M()V
    .locals 1

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lan;->b(Z)V

    return-void
.end method

.method public final a(ILe;)Le;
    .locals 7

    iget v0, p0, Lan;->aP:I

    iget v1, p0, Lan;->aQ:I

    invoke-static {v0, v1}, Lai;->b(II)Z

    move-result v0

    if-eqz v0, :cond_0

    iget v0, p0, Lan;->aR:I

    or-int/lit16 v0, v0, 0x2004

    iput v0, p0, Lan;->aR:I

    :cond_0
    iget v0, p0, Lan;->aP:I

    iget v1, p0, Lan;->aQ:I

    invoke-static {v0, v1}, Lai;->c(II)Z

    move-result v0

    if-eqz v0, :cond_1

    iget v0, p0, Lan;->aR:I

    or-int/lit16 v0, v0, 0x4100

    iput v0, p0, Lan;->aR:I

    :cond_1
    const-string v0, "/"

    const/4 v1, 0x3

    const/4 v2, 0x2

    const-string v3, " "

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v6, 0x0

    sparse-switch p1, :sswitch_data_0

    iget-object v0, p0, Lai;->P:Laf;

    invoke-virtual {v0, p1, p2}, Laf;->a(ILe;)Le;

    move-result-object p1

    return-object p1

    :sswitch_0
    const-string p1, " :"

    invoke-virtual {p2, p1}, Le;->a(Ljava/lang/String;)Le;

    iget-object p1, p0, Lai;->P:Laf;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p1, p0, Lai;->P:Laf;

    invoke-virtual {p1}, Laf;->I()I

    move-result p1

    rsub-int/lit8 p1, p1, 0x64

    invoke-virtual {p2, p1}, Le;->a(I)Le;

    move-result-object p1

    return-object p1

    :sswitch_1
    iget-object p1, p0, Lai;->Q:Lm;

    invoke-direct {p0}, Lan;->h()I

    move-result v0

    sub-int/2addr v0, v4

    invoke-static {v0}, Laf;->P(I)I

    move-result v0

    invoke-interface {p1, v0}, Lm;->b(I)Le;

    move-result-object p1

    invoke-virtual {p2, p1}, Le;->a(Le;)Le;

    return-object p2

    :sswitch_2
    invoke-static {}, Laf;->aI()I

    move-result p1

    invoke-virtual {p2, p1}, Le;->a(I)Le;

    invoke-virtual {p2, v0}, Le;->a(Ljava/lang/String;)Le;

    iget-object p1, p0, Lai;->P:Laf;

    invoke-virtual {p1}, Laf;->aJ()I

    move-result p1

    invoke-virtual {p2, p1}, Le;->a(I)Le;

    return-object p2

    :sswitch_3
    iget-object p1, p0, Lai;->P:Laf;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p1, p0, Lai;->P:Laf;

    invoke-virtual {p1}, Laf;->I()I

    move-result p1

    rsub-int/lit8 p1, p1, 0x64

    invoke-virtual {p2, p1}, Le;->a(I)Le;

    return-object p2

    :sswitch_4
    const-string p1, " : "

    invoke-virtual {p2, p1}, Le;->a(Ljava/lang/String;)Le;

    iget-object p1, p0, Lai;->P:Laf;

    iget-object v2, p0, Lai;->P:Laf;

    invoke-virtual {v2}, Laf;->aP()B

    move-result v2

    invoke-virtual {p1, v2}, Laf;->i(I)I

    move-result p1

    invoke-virtual {p2, p1}, Le;->a(I)Le;

    invoke-virtual {p2, v0}, Le;->a(Ljava/lang/String;)Le;

    iget-object p1, p0, Lai;->P:Laf;

    iget-object v0, p0, Lai;->P:Laf;

    invoke-virtual {v0}, Laf;->aN()B

    move-result v0

    invoke-virtual {p1, v0}, Laf;->ak(I)I

    move-result p1

    add-int/2addr p1, v4

    mul-int/lit8 p1, p1, 0x3

    invoke-virtual {p2, p1}, Le;->a(I)Le;

    return-object p2

    :sswitch_5
    iget-object p1, p0, Lai;->Q:Lm;

    iget-object p2, p0, Lai;->P:Laf;

    iget-object v0, p0, Lai;->P:Laf;

    iget v1, p0, Lan;->aW:I

    iget v2, p0, Lan;->aX:I

    invoke-virtual {v0, v1, v2}, Laf;->g(II)I

    move-result v0

    invoke-virtual {p2, v0}, Laf;->R(I)B

    move-result p2

    invoke-static {p2}, Laf;->V(I)S

    move-result p2

    invoke-interface {p1, p2}, Lm;->b(I)Le;

    move-result-object p1

    return-object p1

    :sswitch_6
    iget-object p1, p0, Lai;->Q:Lm;

    iget-object p2, p0, Lan;->aY:[S

    iget v0, p0, Lan;->aW:I

    aget-short p2, p2, v0

    invoke-interface {p1, p2}, Lm;->b(I)Le;

    move-result-object p1

    return-object p1

    :sswitch_7
    iget-byte p1, p0, Lan;->E:B

    invoke-static {v6, p1}, Laf;->j(II)I

    move-result p1

    iget-object v0, p0, Lai;->P:Laf;

    iget-byte v1, p0, Lan;->E:B

    iget-object v2, p0, Lai;->P:Laf;

    iget-byte v5, p0, Lan;->E:B

    invoke-virtual {v2, v5}, Laf;->J(I)B

    move-result v2

    sub-int/2addr v2, v4

    int-to-byte v2, v2

    invoke-virtual {v0, v1, v2}, Laf;->b(IB)I

    move-result v0

    invoke-static {v0, p1}, Lam;->a(II)I

    move-result p1

    shr-int/lit8 p1, p1, 0xc

    invoke-static {p1}, Laf;->ab(I)I

    move-result p1

    invoke-virtual {p2, p1}, Le;->a(I)Le;

    invoke-virtual {p2, v3}, Le;->a(Ljava/lang/String;)Le;

    iget-object p1, p0, Lai;->Q:Lm;

    iget-object v0, p0, Lai;->Q:Lm;

    const/16 v1, 0xf5

    invoke-interface {v0, v1}, Lm;->b(I)Le;

    move-result-object v0

    invoke-interface {p1, v0}, Lm;->a(Le;)V

    return-object p2

    :sswitch_8
    iget-object p1, p0, Lai;->P:Laf;

    invoke-virtual {p1}, Laf;->I()I

    move-result p1

    iget-object v0, p0, Lai;->P:Laf;

    invoke-virtual {v0}, Laf;->aN()B

    move-result v0

    invoke-static {v0}, Laf;->az(I)B

    move-result v0

    if-ge p1, v0, :cond_2

    invoke-virtual {p2, v3}, Le;->a(Ljava/lang/String;)Le;

    return-object p2

    :cond_2
    iget p1, p0, Lan;->as:I

    if-lez p1, :cond_3

    iget p1, p0, Lan;->as:I

    const/16 v0, 0x8

    if-ge p1, v0, :cond_3

    invoke-virtual {p2, v3}, Le;->a(Ljava/lang/String;)Le;

    return-object p2

    :cond_3
    iget-object p1, p0, Lai;->Q:Lm;

    iget-object p2, p0, Lai;->P:Laf;

    iget-object v0, p0, Lai;->P:Laf;

    invoke-virtual {v0}, Laf;->aN()B

    move-result v0

    invoke-virtual {p2, v0}, Laf;->O(I)B

    move-result p2

    invoke-static {p2}, Laf;->P(I)I

    move-result p2

    invoke-interface {p1, p2}, Lm;->b(I)Le;

    move-result-object p1

    return-object p1

    :sswitch_9
    iget-object p1, p0, Lai;->P:Laf;

    invoke-virtual {p1}, Laf;->I()I

    move-result p1

    iget-object v0, p0, Lai;->P:Laf;

    iget-byte v0, v0, Laf;->O:B

    invoke-static {v0}, Laf;->az(I)B

    move-result v0

    if-ge p1, v0, :cond_4

    new-array p1, v2, [Le;

    iget-object v0, p0, Lai;->Q:Lm;

    iget-object v1, p0, Lai;->P:Laf;

    invoke-virtual {v1}, Laf;->aP()B

    move-result v1

    invoke-static {v1}, Laf;->P(I)I

    move-result v1

    invoke-interface {v0, v1}, Lm;->b(I)Le;

    move-result-object v0

    aput-object v0, p1, v6

    new-instance v0, Le;

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget-object v2, p0, Lai;->P:Laf;

    iget-byte v2, v2, Laf;->O:B

    invoke-static {v2}, Laf;->az(I)B

    move-result v2

    rsub-int/lit8 v2, v2, 0x64

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Le;-><init>(Ljava/lang/String;)V

    aput-object v0, p1, v4

    iget-object v0, p0, Lai;->Q:Lm;

    const/16 v1, 0xc0

    invoke-interface {v0, v1}, Lm;->b(I)Le;

    move-result-object v0

    invoke-virtual {v0, p1}, Le;->a([Le;)Le;

    move-result-object p1

    goto :goto_0

    :cond_4
    iget-object p1, p0, Lai;->Q:Lm;

    iget-object v0, p0, Lai;->P:Laf;

    invoke-virtual {v0}, Laf;->aP()B

    move-result v0

    invoke-static {v0}, Laf;->Q(I)I

    move-result v0

    invoke-interface {p1, v0}, Lm;->b(I)Le;

    move-result-object p1

    :goto_0
    invoke-virtual {p2, p1}, Le;->a(Le;)Le;

    return-object p2

    :sswitch_a
    const/4 p1, 0x4

    invoke-static {p1, v6, v5}, Lw;->a(IILe;)Le;

    move-result-object p1

    return-object p1

    :sswitch_b
    invoke-static {v1, v6, v5}, Lw;->a(IILe;)Le;

    move-result-object p1

    return-object p1

    :sswitch_c
    invoke-static {v2, v6, v5}, Lw;->a(IILe;)Le;

    move-result-object p1

    return-object p1

    :sswitch_d
    invoke-static {v4, v6, v5}, Lw;->a(IILe;)Le;

    move-result-object p1

    return-object p1

    :sswitch_e
    invoke-static {v6, v6, v5}, Lw;->a(IILe;)Le;

    move-result-object p1

    return-object p1

    :sswitch_f
    iget-object p1, p0, Lai;->Q:Lm;

    iget-object p2, p0, Lai;->P:Laf;

    iget-byte v0, p0, Lan;->E:B

    invoke-virtual {p2, v0}, Laf;->p(I)S

    move-result p2

    invoke-interface {p1, p2}, Lm;->b(I)Le;

    move-result-object p1

    return-object p1

    :sswitch_10
    iget-object p1, p0, Lai;->Q:Lm;

    const/16 v0, 0x9c

    invoke-interface {p1, v0}, Lm;->b(I)Le;

    move-result-object p1

    invoke-virtual {p2, p1}, Le;->a(Le;)Le;

    return-object p2

    :sswitch_11
    iget-object p1, p0, Lai;->Q:Lm;

    const/16 v0, 0x9d

    invoke-interface {p1, v0}, Lm;->b(I)Le;

    move-result-object p1

    invoke-virtual {p2, p1}, Le;->a(Le;)Le;

    return-object p2

    :sswitch_12
    iget-object p1, p0, Lai;->Q:Lm;

    iget-object p2, p0, Lai;->P:Laf;

    iget-object v0, p0, Lai;->P:Laf;

    invoke-virtual {v0}, Laf;->aN()B

    move-result v0

    invoke-virtual {p2, v0}, Laf;->O(I)B

    move-result p2

    invoke-static {p2}, Laf;->P(I)I

    move-result p2

    invoke-interface {p1, p2}, Lm;->b(I)Le;

    move-result-object p1

    return-object p1

    :sswitch_13
    iget-object p1, p0, Lai;->Q:Lm;

    iget-object v0, p0, Lai;->P:Laf;

    invoke-virtual {v0}, Laf;->aP()B

    move-result v0

    invoke-static {v0}, Laf;->Q(I)I

    move-result v0

    invoke-interface {p1, v0}, Lm;->b(I)Le;

    move-result-object p1

    invoke-virtual {p2, p1}, Le;->a(Le;)Le;

    return-object p2

    :sswitch_14
    iget-object p1, p0, Lai;->P:Laf;

    iget-object p2, p0, Lai;->R:Lh;

    iget p2, p2, Lh;->g:I

    invoke-virtual {p1, p2}, Laf;->aB(I)Le;

    move-result-object p1

    return-object p1

    nop

    :sswitch_data_0
    .sparse-switch
        0x3 -> :sswitch_14
        0x9 -> :sswitch_13
        0xa -> :sswitch_12
        0xb -> :sswitch_11
        0xc -> :sswitch_10
        0x12 -> :sswitch_f
        0x13 -> :sswitch_e
        0x14 -> :sswitch_d
        0x15 -> :sswitch_c
        0x16 -> :sswitch_b
        0x17 -> :sswitch_a
        0x19 -> :sswitch_9
        0x1a -> :sswitch_8
        0x24 -> :sswitch_7
        0x26 -> :sswitch_6
        0x27 -> :sswitch_5
        0x2e -> :sswitch_4
        0x30 -> :sswitch_3
        0x31 -> :sswitch_2
        0x32 -> :sswitch_1
        0x39 -> :sswitch_0
    .end sparse-switch
.end method

.method public final a(ILaa;)V
    .locals 8

    sparse-switch p1, :sswitch_data_0

    goto :goto_1

    :sswitch_0
    invoke-static {}, Laa;->b()I

    move-result p1

    iget-object p2, p0, Lai;->P:Laf;

    const/4 v0, 0x5

    invoke-virtual {p2, p1, v0}, Laf;->a(II)V

    goto :goto_1

    :sswitch_1
    invoke-static {}, Laa;->c()I

    move-result v2

    invoke-static {}, Laa;->b()I

    move-result v3

    invoke-static {}, Laa;->b()I

    move-result v4

    invoke-static {}, Laa;->b()I

    move-result v5

    invoke-static {}, Laa;->b()I

    move-result p1

    invoke-static {}, Laa;->d()I

    move-result v6

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget-object v1, p0, Lai;->P:Laf;

    const v6, 0x21020

    invoke-virtual/range {v1 .. v6}, Laf;->a(IIIII)V

    goto :goto_0

    :pswitch_1
    iget-object v1, p0, Lai;->P:Laf;

    const/4 v7, 0x1

    invoke-virtual/range {v1 .. v7}, Laf;->a(IIIIIZ)V

    return-void

    :pswitch_2
    iget-object v1, p0, Lai;->P:Laf;

    const/4 v7, 0x0

    invoke-virtual/range {v1 .. v7}, Laf;->a(IIIIIZ)V

    return-void

    :pswitch_3
    iget-object v1, p0, Lai;->P:Laf;

    const v6, 0x21020

    const/4 v7, 0x1

    invoke-virtual/range {v1 .. v7}, Laf;->b(IIIIIZ)V

    return-void

    :pswitch_4
    iget-object v1, p0, Lai;->P:Laf;

    const v6, 0x21020

    const/4 v7, 0x0

    invoke-virtual/range {v1 .. v7}, Laf;->b(IIIIIZ)V

    :goto_0
    return-void

    :sswitch_2
    invoke-static {}, Laa;->b()I

    move-result p1

    const/4 p2, 0x1

    if-ne p1, p2, :cond_0

    sput-boolean p2, Lan;->aE:Z

    return-void

    :cond_0
    const/4 p1, 0x0

    sput-boolean p1, Lan;->aE:Z

    :goto_1
    return-void

    :sswitch_data_0
    .sparse-switch
        0x8 -> :sswitch_2
        0x18 -> :sswitch_1
        0x19 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final a(IS)V
    .locals 12

    iget-object v0, p0, Lai;->P:Laf;

    iget-object v1, p0, Lai;->R:Lh;

    iget v2, p0, Lan;->as:I

    const/16 v3, 0x8

    if-eq v2, v3, :cond_0

    iget v2, p0, Lan;->as:I

    if-eqz v2, :cond_0

    return-void

    :cond_0
    const/16 v2, 0x10

    const/16 v4, 0x1b

    const/4 v5, 0x7

    const/16 v6, 0x19

    const/4 v7, -0x1

    const/4 v8, 0x2

    const/4 v9, 0x0

    const/4 v10, 0x3

    const/4 v11, 0x1

    packed-switch p1, :pswitch_data_0

    :pswitch_0
    goto/16 :goto_3

    :pswitch_1
    iget p1, p0, Lan;->aX:I

    iget-object p2, p0, Lai;->P:Laf;

    iget v0, p0, Lan;->aW:I

    invoke-virtual {p2, v0}, Laf;->am(I)I

    move-result p2

    sub-int/2addr p2, v11

    if-ge p1, p2, :cond_1

    iget p1, p0, Lan;->aX:I

    add-int/2addr p1, v11

    iput p1, p0, Lan;->aX:I

    return-void

    :cond_1
    iput v9, p0, Lan;->aX:I

    goto/16 :goto_3

    :pswitch_2
    iget p1, p0, Lan;->aX:I

    if-lez p1, :cond_2

    iget p1, p0, Lan;->aX:I

    sub-int/2addr p1, v11

    iput p1, p0, Lan;->aX:I

    return-void

    :cond_2
    iget-object p1, p0, Lai;->P:Laf;

    iget p2, p0, Lan;->aW:I

    invoke-virtual {p1, p2}, Laf;->am(I)I

    move-result p1

    sub-int/2addr p1, v11

    iput p1, p0, Lan;->aX:I

    return-void

    :pswitch_3
    iget p1, p0, Lan;->aW:I

    invoke-direct {p0}, Lan;->h()I

    move-result p2

    sub-int/2addr p2, v11

    if-ge p1, p2, :cond_3

    iget p1, p0, Lan;->aW:I

    add-int/2addr p1, v11

    iput p1, p0, Lan;->aW:I

    goto :goto_0

    :cond_3
    iput v9, p0, Lan;->aW:I

    :goto_0
    iput v9, p0, Lan;->aX:I

    return-void

    :pswitch_4
    iget p1, p0, Lan;->aW:I

    if-lez p1, :cond_4

    iget p1, p0, Lan;->aW:I

    goto :goto_1

    :cond_4
    invoke-direct {p0}, Lan;->h()I

    move-result p1

    :goto_1
    sub-int/2addr p1, v11

    iput p1, p0, Lan;->aW:I

    iput v9, p0, Lan;->aX:I

    return-void

    :pswitch_5
    iget-object p1, p0, Lai;->P:Laf;

    invoke-virtual {p1}, Laf;->aO()Z

    move-result p1

    if-eqz p1, :cond_5

    sget-object p1, Ln;->o:[I

    iget-object p2, p0, Lai;->P:Laf;

    invoke-virtual {p2}, Laf;->aN()B

    move-result p2

    shl-int/2addr p2, v11

    add-int/2addr p2, v11

    aget p1, p1, p2

    if-eq p1, v7, :cond_5

    iget-object p1, p0, Lai;->P:Laf;

    iget-object p2, p0, Lai;->P:Laf;

    invoke-virtual {p2}, Laf;->aN()B

    move-result p2

    invoke-virtual {p1, p2}, Laf;->ay(I)Z

    move-result p1

    if-nez p1, :cond_5

    iget-object p1, p0, Lai;->P:Laf;

    invoke-virtual {p1}, Laf;->I()I

    move-result p1

    iget p2, p0, Lan;->c:I

    invoke-static {p2}, Laf;->az(I)B

    move-result p2

    if-lt p1, p2, :cond_5

    const/16 p1, 0x1a

    invoke-virtual {v1, p1}, Lh;->e(I)V

    return-void

    :cond_5
    iget-boolean p1, p0, Lan;->aD:Z

    if-nez p1, :cond_15

    iget p1, p0, Lan;->c:I

    invoke-virtual {v0, p1}, Laf;->aA(I)Z

    move-result p1

    if-eqz p1, :cond_15

    iget-object p1, p0, Lai;->P:Laf;

    iget p2, p0, Lan;->c:I

    invoke-virtual {p1, p2}, Laf;->ay(I)Z

    move-result p1

    if-nez p1, :cond_8

    iget p1, p0, Lan;->c:I

    if-ge p1, v5, :cond_8

    iget-object p1, p0, Lai;->P:Laf;

    invoke-virtual {p1}, Laf;->I()I

    move-result p1

    iget p2, p0, Lan;->c:I

    invoke-static {p2}, Laf;->az(I)B

    move-result p2

    if-lt p1, p2, :cond_15

    iget-object p1, p0, Lai;->P:Laf;

    invoke-virtual {p1}, Laf;->aO()Z

    move-result p1

    if-eqz p1, :cond_6

    sget-object p1, Ln;->o:[I

    iget-object p2, p0, Lai;->P:Laf;

    invoke-virtual {p2}, Laf;->aN()B

    move-result p2

    shl-int/2addr p2, v11

    add-int/2addr p2, v11

    aget p1, p1, p2

    if-eq p1, v7, :cond_6

    iget-object p1, p0, Lai;->P:Laf;

    iget-object p2, p0, Lai;->P:Laf;

    invoke-virtual {p2}, Laf;->aN()B

    move-result p2

    invoke-virtual {p1, p2}, Laf;->ay(I)Z

    move-result p1

    if-nez p1, :cond_6

    sget-object p1, Ln;->o:[I

    iget-object p2, p0, Lai;->P:Laf;

    invoke-virtual {p2}, Laf;->aN()B

    move-result p2

    shl-int/2addr p2, v11

    add-int/2addr p2, v11

    aget p1, p1, p2

    invoke-static {p1}, Laa;->a(I)V

    :cond_6
    iget p1, p0, Lan;->c:I

    invoke-direct {p0, p1, v10}, Lan;->e(II)V

    iget-object p1, p0, Lai;->P:Laf;

    iget p2, v1, Lh;->g:I

    invoke-virtual {p1, p2}, Laf;->aD(I)V

    iget-object p1, p0, Lai;->P:Laf;

    invoke-virtual {p1}, Laf;->ad()I

    move-result p1

    if-ne p1, v8, :cond_7

    invoke-static {}, Laf;->H()B

    move-result p1

    iput-byte p1, p0, Lan;->E:B

    iget-object p1, p0, Lai;->P:Laf;

    iget-byte p2, p0, Lan;->E:B

    invoke-virtual {p1, p2}, Laf;->N(I)V

    iget p1, p0, Lan;->c:I

    invoke-direct {p0, p1, v10}, Lan;->e(II)V

    invoke-direct {p0}, Lan;->d()V

    return-void

    :cond_7
    const/16 p1, 0x16

    invoke-virtual {v1, p1}, Lh;->e(I)V

    return-void

    :cond_8
    iget p1, v1, Lh;->g:I

    if-ne p1, v4, :cond_a

    iget-object p1, p0, Lai;->P:Laf;

    invoke-virtual {p1}, Laf;->ad()I

    move-result p1

    if-ne p1, v8, :cond_9

    invoke-static {}, Laf;->H()B

    move-result p1

    iput-byte p1, p0, Lan;->E:B

    iget-object p1, p0, Lai;->P:Laf;

    invoke-static {}, Laf;->H()B

    move-result p2

    invoke-virtual {p1, p2}, Laf;->N(I)V

    iget p1, p0, Lan;->c:I

    invoke-direct {p0, p1, v10}, Lan;->e(II)V

    iget-object p1, p0, Lai;->P:Laf;

    iget p2, v1, Lh;->g:I

    invoke-virtual {p1, p2}, Laf;->aD(I)V

    invoke-direct {p0}, Lan;->d()V

    return-void

    :cond_9
    iget p1, p0, Lan;->c:I

    invoke-direct {p0, p1, v10}, Lan;->e(II)V

    iget-object p1, p0, Lai;->P:Laf;

    iget p2, v1, Lh;->g:I

    invoke-virtual {p1, p2}, Laf;->aD(I)V

    const/16 p1, 0x17

    invoke-virtual {v1, p1}, Lh;->e(I)V

    return-void

    :cond_a
    invoke-virtual {v1, v4}, Lh;->e(I)V

    iget-object p1, p0, Lai;->P:Laf;

    invoke-virtual {p1}, Laf;->aN()B

    move-result p1

    iput p1, p0, Lan;->c:I

    return-void

    :pswitch_6
    iget-boolean p1, p0, Lan;->aD:Z

    if-nez p1, :cond_15

    invoke-virtual {v1}, Lh;->e()Z

    move-result p1

    if-eqz p1, :cond_15

    iget-object p1, p0, Lai;->P:Laf;

    iget p2, p0, Lan;->c:I

    invoke-virtual {p1, p2}, Laf;->aj(I)I

    move-result p1

    iput p1, p0, Lan;->c:I

    iget p1, p0, Lan;->c:I

    invoke-direct {p0, p1, v10}, Lan;->e(II)V

    iget-object p1, p0, Lai;->P:Laf;

    iget p2, p0, Lan;->c:I

    iput p2, p1, Laf;->d:I

    iget p1, p0, Lan;->c:I

    invoke-direct {p0, p1}, Lan;->a(I)V

    return-void

    :pswitch_7
    iget-boolean p1, p0, Lan;->aD:Z

    if-nez p1, :cond_15

    invoke-virtual {v1}, Lh;->e()Z

    move-result p1

    if-eqz p1, :cond_15

    iget-object p1, p0, Lai;->P:Laf;

    iget p2, p0, Lan;->c:I

    invoke-virtual {p1, p2}, Laf;->ai(I)I

    move-result p1

    iput p1, p0, Lan;->c:I

    iget p1, p0, Lan;->c:I

    invoke-direct {p0, p1, v10}, Lan;->e(II)V

    iget-object p1, p0, Lai;->P:Laf;

    iget p2, p0, Lan;->c:I

    iput p2, p1, Laf;->d:I

    iget p1, p0, Lan;->c:I

    invoke-direct {p0, p1}, Lan;->a(I)V

    return-void

    :pswitch_8
    iget-boolean p1, p0, Lan;->aD:Z

    if-nez p1, :cond_15

    invoke-virtual {v1}, Lh;->e()Z

    move-result p1

    if-eqz p1, :cond_15

    iget-object p1, p0, Lai;->P:Laf;

    iget p2, p0, Lan;->c:I

    add-int/2addr p2, v11

    invoke-virtual {p1, p2}, Laf;->aA(I)Z

    move-result p1

    if-eqz p1, :cond_15

    iget-object p1, p0, Lai;->P:Laf;

    iget p2, p0, Lan;->c:I

    invoke-virtual {p1, p2}, Laf;->ah(I)I

    move-result p1

    iput p1, p0, Lan;->c:I

    iget p1, p0, Lan;->c:I

    invoke-direct {p0, p1, v10}, Lan;->e(II)V

    iget-object p1, p0, Lai;->P:Laf;

    iget p2, p0, Lan;->c:I

    iput p2, p1, Laf;->d:I

    iget-object p1, p0, Lai;->P:Laf;

    iget p1, p1, Laf;->d:I

    if-eq p1, v5, :cond_b

    iget-object p1, p0, Lai;->S:Lad;

    invoke-virtual {p1}, Lad;->a()V

    :cond_b
    iget p1, p0, Lan;->c:I

    invoke-direct {p0, p1}, Lan;->a(I)V

    return-void

    :pswitch_9
    iget-boolean p1, p0, Lan;->aD:Z

    if-nez p1, :cond_15

    invoke-virtual {v1}, Lh;->e()Z

    move-result p1

    if-eqz p1, :cond_15

    iget-object p1, p0, Lai;->P:Laf;

    iget p2, p0, Lan;->c:I

    invoke-virtual {p1, p2}, Laf;->ag(I)I

    move-result p1

    iput p1, p0, Lan;->c:I

    iget p1, p0, Lan;->c:I

    invoke-direct {p0, p1, v10}, Lan;->e(II)V

    iget-object p1, p0, Lai;->P:Laf;

    iget p2, p0, Lan;->c:I

    iput p2, p1, Laf;->d:I

    iget-object p1, p0, Lai;->P:Laf;

    iget p1, p1, Laf;->d:I

    if-eqz p1, :cond_c

    iget-object p1, p0, Lai;->S:Lad;

    invoke-virtual {p1}, Lad;->a()V

    :cond_c
    iget p1, p0, Lan;->c:I

    invoke-direct {p0, p1}, Lan;->a(I)V

    return-void

    :pswitch_a
    iget-boolean p1, p0, Lan;->aD:Z

    if-nez p1, :cond_15

    invoke-virtual {v1}, Lh;->e()Z

    move-result p1

    if-eqz p1, :cond_15

    iget-object p1, p0, Lai;->P:Laf;

    iget p2, p0, Lan;->c:I

    invoke-virtual {p1, p2}, Laf;->af(I)I

    move-result p1

    iput p1, p0, Lan;->c:I

    iget p1, p0, Lan;->c:I

    invoke-direct {p0, p1, v10}, Lan;->e(II)V

    iget-object p1, p0, Lai;->P:Laf;

    iget p2, p0, Lan;->c:I

    iput p2, p1, Laf;->d:I

    iget-object p1, p0, Lai;->P:Laf;

    iget p2, p0, Lan;->c:I

    int-to-byte p2, p2

    iput-byte p2, p1, Laf;->O:B

    iget p1, p0, Lan;->c:I

    invoke-direct {p0, p1}, Lan;->a(I)V

    return-void

    :pswitch_b
    iget-boolean p1, p0, Lan;->aD:Z

    if-nez p1, :cond_15

    invoke-virtual {v1}, Lh;->e()Z

    move-result p1

    if-eqz p1, :cond_15

    iget-object p1, p0, Lai;->P:Laf;

    iget p2, p0, Lan;->c:I

    invoke-virtual {p1, p2}, Laf;->ae(I)I

    move-result p1

    iput p1, p0, Lan;->c:I

    iget p1, p0, Lan;->c:I

    invoke-direct {p0, p1, v10}, Lan;->e(II)V

    iget-object p1, p0, Lai;->P:Laf;

    iget p2, p0, Lan;->c:I

    iput p2, p1, Laf;->d:I

    iget-object p1, p0, Lai;->P:Laf;

    iget p2, p0, Lan;->c:I

    int-to-byte p2, p2

    iput-byte p2, p1, Laf;->O:B

    iget p1, p0, Lan;->c:I

    invoke-direct {p0, p1}, Lan;->a(I)V

    return-void

    :pswitch_c
    iget-boolean p1, p0, Lan;->aD:Z

    if-nez p1, :cond_15

    invoke-virtual {v1}, Lh;->e()Z

    move-result p1

    if-eqz p1, :cond_15

    iget-object p1, p0, Lai;->P:Laf;

    iget p2, p0, Lan;->c:I

    invoke-virtual {p1, p2}, Laf;->ad(I)I

    move-result p1

    iput p1, p0, Lan;->c:I

    iget p1, p0, Lan;->c:I

    invoke-direct {p0, p1, v10}, Lan;->e(II)V

    iget-object p1, p0, Lai;->P:Laf;

    iget p2, p0, Lan;->c:I

    iput p2, p1, Laf;->d:I

    iget-object p1, p0, Lai;->P:Laf;

    iget p2, p0, Lan;->c:I

    int-to-byte p2, p2

    iput-byte p2, p1, Laf;->O:B

    iget p1, p0, Lan;->c:I

    invoke-direct {p0, p1}, Lan;->a(I)V

    return-void

    :pswitch_d
    iget-boolean p1, p0, Lan;->aD:Z

    if-nez p1, :cond_15

    invoke-virtual {v1}, Lh;->e()Z

    move-result p1

    if-eqz p1, :cond_15

    iget-object p1, p0, Lai;->P:Laf;

    iget p2, p0, Lan;->c:I

    invoke-virtual {p1, p2}, Laf;->ac(I)I

    move-result p1

    iput p1, p0, Lan;->c:I

    iget p1, p0, Lan;->c:I

    invoke-direct {p0, p1, v10}, Lan;->e(II)V

    iget-object p1, p0, Lai;->P:Laf;

    iget p2, p0, Lan;->c:I

    iput p2, p1, Laf;->d:I

    iget-object p1, p0, Lai;->P:Laf;

    iget p2, p0, Lan;->c:I

    int-to-byte p2, p2

    iput-byte p2, p1, Laf;->O:B

    iget p1, p0, Lan;->c:I

    invoke-direct {p0, p1}, Lan;->a(I)V

    return-void

    :pswitch_e
    iget-byte p1, p0, Lan;->E:B

    invoke-virtual {v0, p1}, Laf;->N(I)V

    iget-object p1, p0, Lai;->P:Laf;

    iget p2, p0, Lan;->aW:I

    iget v2, p0, Lan;->aX:I

    invoke-virtual {p1, p2, v2}, Laf;->g(II)I

    move-result p1

    invoke-direct {p0, p1, v8}, Lan;->e(II)V

    iget p1, v1, Lh;->g:I

    invoke-virtual {v0, p1}, Laf;->aD(I)V

    invoke-direct {p0}, Lan;->d()V

    return-void

    :pswitch_f
    sget-boolean p1, Laf;->M:Z

    if-eqz p1, :cond_15

    iput-boolean v11, p0, Lan;->aC:Z

    const/16 p1, 0x12

    invoke-virtual {v1, p1}, Lh;->f(I)V

    return-void

    :pswitch_10
    sget-boolean p1, Laf;->M:Z

    if-eqz p1, :cond_d

    invoke-virtual {v1, v3}, Lh;->e(I)V

    return-void

    :cond_d
    invoke-virtual {v0}, Laf;->G()V

    invoke-virtual {v1, v2}, Lh;->e(I)V

    return-void

    :pswitch_11
    iget p1, v1, Lh;->g:I

    if-ne p1, v4, :cond_e

    iput v10, p0, Lan;->ax:I

    return-void

    :cond_e
    invoke-virtual {v1, v6}, Lh;->e(I)V

    return-void

    :pswitch_12
    iget-object p1, p0, Lai;->P:Laf;

    iput v8, p1, Laf;->N:I

    const/16 p1, 0xb

    invoke-virtual {v1, p1}, Lh;->e(I)V

    return-void

    :pswitch_13
    iget-object p1, p0, Lai;->R:Lh;

    invoke-virtual {p1, v6}, Lh;->e(I)V

    return-void

    :pswitch_14
    invoke-direct {p0}, Lan;->e()Z

    iget-object p1, p0, Lai;->R:Lh;

    iput v10, p1, Lh;->d:I

    return-void

    :pswitch_15
    iget p1, p0, Lan;->c:I

    iget-byte p2, p0, Lan;->E:B

    if-ge p1, v5, :cond_f

    invoke-static {p2}, Laf;->a(B)V

    invoke-virtual {v0}, Laf;->C()Z

    invoke-static {}, Laf;->H()B

    move-result p1

    invoke-virtual {v0, p1}, Laf;->N(I)V

    goto :goto_2

    :cond_f
    invoke-virtual {v0, p2}, Laf;->N(I)V

    :goto_2
    iget p1, p0, Lan;->c:I

    invoke-direct {p0, p1, v10}, Lan;->e(II)V

    invoke-direct {p0}, Lan;->d()V

    return-void

    :pswitch_16
    invoke-direct {p0, v11}, Lan;->u(I)V

    return-void

    :pswitch_17
    invoke-direct {p0, v7}, Lan;->u(I)V

    return-void

    :pswitch_18
    invoke-static {p2}, Lw;->b(I)Z

    iget-object p1, p0, Lai;->P:Laf;

    invoke-virtual {p1, p2}, Laf;->h(I)V

    iget-object p1, p0, Lai;->P:Laf;

    invoke-virtual {p1}, Laf;->B()Z

    iget p1, v1, Lh;->g:I

    if-nez p1, :cond_10

    invoke-virtual {v1, v11}, Lh;->e(I)V

    return-void

    :cond_10
    const/16 p1, 0xa

    invoke-virtual {v1, p1}, Lh;->e(I)V

    return-void

    :pswitch_19
    invoke-static {}, Laf;->y()Z

    move-result p1

    xor-int/2addr p1, v11

    invoke-virtual {v0, p1}, Laf;->c(Z)V

    return-void

    :pswitch_1a
    invoke-virtual {v0, v9}, Laf;->d(Z)V

    return-void

    :pswitch_1b
    invoke-virtual {v0, v11}, Laf;->d(Z)V

    return-void

    :pswitch_1c
    invoke-virtual {v0}, Laf;->j()V

    return-void

    :pswitch_1d
    invoke-virtual {v0}, Laf;->A()V

    invoke-direct {p0, v9, v10}, Lan;->e(II)V

    invoke-virtual {v0}, Laf;->C()Z

    iget-boolean p1, p0, Lan;->aC:Z

    if-eqz p1, :cond_12

    iput-boolean v9, p0, Lan;->aC:Z

    invoke-static {}, Laf;->E()Z

    move-result p1

    if-eqz p1, :cond_11

    invoke-virtual {v0}, Laf;->G()V

    invoke-virtual {v1, v2}, Lh;->e(I)V

    return-void

    :cond_11
    invoke-virtual {v1, v6}, Lh;->e(I)V

    return-void

    :cond_12
    iget-object p1, p0, Lai;->R:Lh;

    invoke-direct {p0}, Lan;->g()S

    move-result p2

    invoke-virtual {p1, p2}, Lh;->e(I)V

    return-void

    :pswitch_1e
    iget-object p1, p0, Lai;->R:Lh;

    iget p1, p1, Lh;->g:I

    if-ne p1, v6, :cond_13

    invoke-virtual {v1, v3}, Lh;->e(I)V

    return-void

    :cond_13
    iget-object p1, p0, Lai;->R:Lh;

    invoke-direct {p0}, Lan;->g()S

    move-result p2

    invoke-virtual {p1, p2}, Lh;->e(I)V

    return-void

    :pswitch_1f
    iget-object p1, p0, Lai;->P:Laf;

    invoke-virtual {p1, v7}, Laf;->aC(I)V

    iget-object p1, p0, Lai;->P:Laf;

    invoke-virtual {p1, v10}, Laf;->d(I)V

    sget p1, Laf;->R:I

    if-lez p1, :cond_15

    iget-object p1, p0, Lai;->S:Lad;

    invoke-virtual {p1}, Lad;->a()V

    return-void

    :pswitch_20
    iget-object p1, p0, Lai;->P:Laf;

    invoke-virtual {p1, v11}, Laf;->aC(I)V

    iget-object p1, p0, Lai;->P:Laf;

    invoke-virtual {p1, v10}, Laf;->d(I)V

    sget p1, Laf;->R:I

    iget-object p2, p0, Lai;->P:Laf;

    invoke-virtual {p2}, Laf;->aW()I

    move-result p2

    sub-int/2addr p2, v11

    if-ge p1, p2, :cond_15

    iget-object p1, p0, Lai;->S:Lad;

    invoke-virtual {p1}, Lad;->a()V

    return-void

    :pswitch_21
    iget-object p1, p0, Lai;->R:Lh;

    invoke-virtual {p1, p2}, Lh;->e(I)V

    return-void

    :pswitch_22
    if-nez p2, :cond_14

    invoke-virtual {v0, v11}, Laf;->d(Z)V

    :cond_14
    invoke-virtual {v1, v8}, Lh;->e(I)V

    :cond_15
    :goto_3
    return-void

    :pswitch_data_0
    .packed-switch 0x5
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public final a(I[I)V
    .locals 4

    iget-object v0, p0, Lai;->R:Lh;

    invoke-virtual {v0}, Lh;->c()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget v0, p0, Lan;->aR:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    if-nez p1, :cond_1

    aget v0, p2, v1

    iget v3, p0, Lan;->aR:I

    or-int/2addr v0, v3

    aput v0, p2, v1

    iput v2, p0, Lan;->aR:I

    :cond_1
    iget-object v0, p0, Lai;->R:Lh;

    invoke-virtual {v0, p1, p2}, Lh;->a(I[I)V

    iget-object v0, p0, Lai;->S:Lad;

    invoke-virtual {v0, p1, p2}, Lad;->a(I[I)V

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    aget p1, p2, v2

    const/4 v0, 0x2

    if-nez p1, :cond_2

    aget p1, p2, v1

    iput p1, p0, Lan;->aP:I

    aget p1, p2, v0

    iput p1, p0, Lan;->aQ:I

    return-void

    :cond_2
    aget p1, p2, v2

    if-ne p1, v0, :cond_3

    const/4 p1, -0x1

    iput p1, p0, Lan;->aP:I

    iput p1, p0, Lan;->aQ:I

    nop

    :cond_3
    :goto_0
    :pswitch_1
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final a(Ljavax/microedition/lcdui/Graphics;)V
    .locals 8

    iget-object v0, p0, Lai;->P:Laf;

    invoke-virtual {v0}, Laf;->n()I

    move-result v0

    iput v0, p0, Lan;->ac:I

    iget-object v0, p0, Lai;->P:Laf;

    invoke-virtual {v0}, Laf;->o()I

    move-result v0

    iput v0, p0, Lan;->ad:I

    iget-object v1, p0, Lai;->R:Lh;

    iget v5, p0, Lan;->ac:I

    iget v6, p0, Lan;->ad:I

    const/4 v7, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v2, p1

    invoke-virtual/range {v1 .. v7}, Lh;->a(Ljavax/microedition/lcdui/Graphics;IIIIZ)V

    iget-object p1, p0, Lai;->P:Laf;

    invoke-virtual {p1, v2}, Laf;->b(Ljavax/microedition/lcdui/Graphics;)V

    return-void
.end method

.method public final a(Ljavax/microedition/lcdui/Graphics;III)V
    .locals 12

    move/from16 v3, p4

    const/4 v0, 0x7

    const/4 v1, 0x0

    sparse-switch p2, :sswitch_data_0

    goto/16 :goto_5

    :sswitch_0
    invoke-static {}, Laf;->f()Laf;

    move-result-object p2

    invoke-static {p1, v1}, Lah;->a(Ljavax/microedition/lcdui/Graphics;I)V

    invoke-virtual {p2}, Laf;->n()I

    move-result v0

    invoke-virtual {p2}, Laf;->o()I

    move-result v2

    invoke-virtual {p1, v1, v1, v0, v2}, Ljavax/microedition/lcdui/Graphics;->fillRect(IIII)V

    const/16 v0, 0x48

    invoke-static {v0, v1}, Lah;->c(II)I

    move-result v2

    invoke-static {v0, v1}, Lah;->d(II)I

    move-result v3

    const/4 v4, 0x0

    :goto_0
    invoke-virtual {p2}, Laf;->n()I

    move-result v5

    if-gt v4, v5, :cond_1

    const/4 v5, 0x0

    :goto_1
    invoke-virtual {p2}, Laf;->o()I

    move-result v6

    if-gt v5, v6, :cond_0

    invoke-static {p1, v0, v1, v4, v5}, Lah;->a(Ljavax/microedition/lcdui/Graphics;IIII)V

    add-int/2addr v5, v3

    goto :goto_1

    :cond_0
    add-int/2addr v4, v2

    goto :goto_0

    :cond_1
    return-void

    :sswitch_1
    iget-object p2, p0, Lai;->P:Laf;

    invoke-virtual {p2, p1}, Laf;->a(Ljavax/microedition/lcdui/Graphics;)V

    goto/16 :goto_5

    :sswitch_2
    iget-object p2, p0, Lai;->P:Laf;

    invoke-virtual {p2}, Laf;->I()I

    move-result p2

    iget-object v2, p0, Lai;->P:Laf;

    invoke-virtual {v2}, Laf;->aN()B

    move-result v2

    invoke-static {v2}, Laf;->az(I)B

    move-result v2

    if-lt p2, v2, :cond_7

    iget p2, p0, Lan;->as:I

    if-lez p2, :cond_2

    iget p2, p0, Lan;->as:I

    const/16 v2, 0x8

    if-lt p2, v2, :cond_7

    :cond_2
    iget-object p2, p0, Lai;->Q:Lm;

    iget-object v2, p0, Lai;->P:Laf;

    iget-object v4, p0, Lai;->P:Laf;

    invoke-virtual {v4}, Laf;->aN()B

    move-result v4

    invoke-virtual {v2, v4}, Laf;->O(I)B

    move-result v2

    invoke-static {v2}, Laf;->P(I)I

    move-result v2

    invoke-interface {p2, v2}, Lm;->c(I)I

    move-result p2

    add-int/2addr p2, v0

    int-to-short p2, p2

    invoke-virtual {p1, v1}, Ljavax/microedition/lcdui/Graphics;->setColor(I)V

    sub-int v0, p3, p2

    iget-object v2, p0, Lai;->Q:Lm;

    invoke-interface {v2, v1}, Lm;->a(I)I

    move-result v1

    invoke-virtual {p1, v0, v3, p2, v1}, Ljavax/microedition/lcdui/Graphics;->fillRect(IIII)V

    return-void

    :sswitch_3
    const/high16 p2, 0xff0000

    invoke-virtual {p1, p2}, Ljavax/microedition/lcdui/Graphics;->setColor(I)V

    iget-short p2, p0, Lan;->af:S

    int-to-double v1, p2

    sget p2, Lan;->ae:I

    int-to-double v4, p2

    const-wide v6, 0x3f91df46a1fae711L    # 0.0174532925

    mul-double v4, v4, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->cos(D)D

    move-result-wide v4

    mul-double v1, v1, v4

    double-to-int p2, v1

    add-int/2addr p2, p3

    iget-short v1, p0, Lan;->af:S

    int-to-double v1, v1

    sget v4, Lan;->ae:I

    int-to-double v4, v4

    mul-double v4, v4, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    mul-double v1, v1, v4

    double-to-int v1, v1

    add-int/2addr v1, v3

    iget-short v2, p0, Lan;->af:S

    add-int/2addr v2, v0

    int-to-double v4, v2

    sget v2, Lan;->ae:I

    int-to-double v8, v2

    mul-double v8, v8, v6

    invoke-static {v8, v9}, Ljava/lang/Math;->cos(D)D

    move-result-wide v8

    mul-double v4, v4, v8

    double-to-int v2, v4

    add-int/2addr v2, p3

    iget-short v4, p0, Lan;->af:S

    add-int/2addr v4, v0

    int-to-double v4, v4

    sget v0, Lan;->ae:I

    int-to-double v8, v0

    mul-double v8, v8, v6

    invoke-static {v8, v9}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    mul-double v4, v4, v6

    double-to-int v0, v4

    add-int/2addr v0, v3

    invoke-static {p1, p2, v1, v2, v0}, Laf;->a(Ljavax/microedition/lcdui/Graphics;IIII)V

    return-void

    :sswitch_4
    iget-byte p2, p0, Lan;->E:B

    invoke-static {p2}, Laf;->H(I)I

    move-result v5

    iget-object p2, p0, Lai;->P:Laf;

    iget-byte v0, p0, Lan;->E:B

    invoke-virtual {p2, v0}, Laf;->D(I)I

    move-result v4

    const/4 v6, 0x5

    const/4 v7, 0x0

    move-object v1, p1

    move v2, p3

    invoke-static/range {v1 .. v7}, Laf;->a(Ljavax/microedition/lcdui/Graphics;IIIIIZ)V

    return-void

    :sswitch_5
    iget-byte p2, p0, Lan;->E:B

    invoke-static {p2}, Laf;->I(I)I

    move-result v5

    iget-object p2, p0, Lai;->P:Laf;

    iget-byte v0, p0, Lan;->E:B

    invoke-virtual {p2, v0}, Laf;->E(I)I

    move-result v4

    const/4 v6, 0x5

    const/4 v7, 0x0

    move-object v1, p1

    move v2, p3

    move/from16 v3, p4

    invoke-static/range {v1 .. v7}, Laf;->a(Ljavax/microedition/lcdui/Graphics;IIIIIZ)V

    return-void

    :sswitch_6
    iget-byte p2, p0, Lan;->E:B

    invoke-static {p2}, Laf;->G(I)I

    move-result v5

    iget-object p2, p0, Lai;->P:Laf;

    iget-byte v0, p0, Lan;->E:B

    invoke-virtual {p2, v0}, Laf;->C(I)I

    move-result v4

    const/4 v6, 0x5

    const/4 v7, 0x0

    move-object v1, p1

    move v2, p3

    move/from16 v3, p4

    invoke-static/range {v1 .. v7}, Laf;->a(Ljavax/microedition/lcdui/Graphics;IIIIIZ)V

    return-void

    :sswitch_7
    iget-byte p2, p0, Lan;->E:B

    invoke-static {p2}, Laf;->F(I)I

    move-result v5

    iget-object p2, p0, Lai;->P:Laf;

    iget-byte v0, p0, Lan;->E:B

    invoke-virtual {p2, v0}, Laf;->B(I)I

    move-result v4

    const/4 v6, 0x5

    const/4 v7, 0x0

    move-object v1, p1

    move v2, p3

    move/from16 v3, p4

    invoke-static/range {v1 .. v7}, Laf;->a(Ljavax/microedition/lcdui/Graphics;IIIIIZ)V

    return-void

    :sswitch_8
    iget-object p1, p0, Lai;->P:Laf;

    iget-object p2, p0, Lai;->P:Laf;

    invoke-virtual {p2}, Laf;->aN()B

    move-result p2

    invoke-virtual {p1, p2}, Laf;->aA(I)Z

    :sswitch_9
    return-void

    :sswitch_a
    sget v2, Lan;->X:I

    sget v3, Lan;->Y:I

    sget v4, Lan;->Z:I

    iget-object v5, p0, Lai;->P:Laf;

    invoke-virtual {v5}, Laf;->b()Ljavax/microedition/m3g/Graphics3D;

    move-result-object v5

    invoke-static {p1, v1}, Lah;->a(Ljavax/microedition/lcdui/Graphics;I)V

    iget v6, p0, Lan;->ac:I

    iget v7, p0, Lan;->ad:I

    invoke-virtual {p1, v1, v1, v6, v7}, Ljavax/microedition/lcdui/Graphics;->fillRect(IIII)V

    :try_start_0
    invoke-virtual {v5, p1}, Ljavax/microedition/m3g/Graphics3D;->bindTarget(Ljava/lang/Object;)V

    invoke-virtual {v5, v1, v2, v3, v4}, Ljavax/microedition/m3g/Graphics3D;->setViewport(IIII)V

    iget-object v2, p0, Lai;->P:Laf;

    iget v2, v2, Laf;->N:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v3, p0, Lan;->G:Ljavax/microedition/m3g/Camera;

    const/16 v4, 0xc

    const/4 v6, 0x4

    const/4 v7, 0x0

    const/high16 v8, 0x280000

    const/high16 v9, 0x10000

    const/4 v10, 0x1

    const/4 v11, 0x3

    if-ne v2, v11, :cond_4

    :try_start_1
    sget v2, Lan;->aa:I

    const/high16 v11, 0x3a0000

    invoke-static {v3, v11, v2, v9, v8}, Laf;->a(Ljavax/microedition/m3g/Camera;IIII)V

    iget-object v2, p0, Lan;->G:Ljavax/microedition/m3g/Camera;

    iget-object v3, p0, Lan;->H:Ljavax/microedition/m3g/Transform;

    invoke-virtual {v5, v2, v3}, Ljavax/microedition/m3g/Graphics3D;->setCamera(Ljavax/microedition/m3g/Camera;Ljavax/microedition/m3g/Transform;)V

    iget-object v2, p0, Lan;->G:Ljavax/microedition/m3g/Camera;

    iget-object v3, p0, Lan;->H:Ljavax/microedition/m3g/Transform;

    invoke-virtual {v2, v3}, Ljavax/microedition/m3g/Transformable;->setTransform(Ljavax/microedition/m3g/Transform;)V

    iget-object v2, p0, Lan;->G:Ljavax/microedition/m3g/Camera;

    iget-object v3, p0, Lan;->H:Ljavax/microedition/m3g/Transform;

    invoke-virtual {v2, v3}, Ljavax/microedition/m3g/Transformable;->setTransform(Ljavax/microedition/m3g/Transform;)V

    iget-boolean v2, p0, Lan;->F:Z

    if-eqz v2, :cond_6

    iget-object v2, p0, Lan;->K:Ljavax/microedition/m3g/Node;

    invoke-virtual {v2, v10}, Ljavax/microedition/m3g/Node;->setRenderingEnable(Z)V

    const/4 v2, 0x0

    :goto_2
    iget-object v3, p0, Lan;->I:[[Ljavax/microedition/m3g/Node;

    array-length v3, v3

    if-ge v2, v3, :cond_3

    iget-object v3, p0, Lan;->I:[[Ljavax/microedition/m3g/Node;

    aget-object v3, v3, v2

    aget-object v3, v3, v1

    invoke-virtual {v3, v10}, Ljavax/microedition/m3g/Node;->setRenderingEnable(Z)V

    iget-object v3, p0, Lan;->I:[[Ljavax/microedition/m3g/Node;

    aget-object v3, v3, v2

    aget-object v3, v3, v0

    invoke-virtual {v3, v10}, Ljavax/microedition/m3g/Node;->setRenderingEnable(Z)V

    iget-object v3, p0, Lan;->I:[[Ljavax/microedition/m3g/Node;

    aget-object v3, v3, v2

    aget-object v3, v3, v6

    invoke-virtual {v3, v10}, Ljavax/microedition/m3g/Node;->setRenderingEnable(Z)V

    iget-object v3, p0, Lan;->I:[[Ljavax/microedition/m3g/Node;

    aget-object v3, v3, v2

    aget-object v3, v3, v4

    invoke-virtual {v3, v10}, Ljavax/microedition/m3g/Node;->setRenderingEnable(Z)V

    iget-object v3, p0, Lan;->I:[[Ljavax/microedition/m3g/Node;

    aget-object v3, v3, v2

    aget-object v3, v3, v1

    invoke-virtual {v3, v7}, Ljavax/microedition/m3g/Transformable;->setTransform(Ljavax/microedition/m3g/Transform;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_3
    :goto_3
    iget-object v0, p0, Lan;->M:Ljavax/microedition/m3g/World;

    invoke-virtual {v5, v0}, Ljavax/microedition/m3g/Graphics3D;->render(Ljavax/microedition/m3g/World;)V

    goto :goto_4

    :cond_4
    sget v2, Lan;->aa:I

    const/high16 v11, 0x5a0000

    invoke-static {v3, v11, v2, v9, v8}, Laf;->a(Ljavax/microedition/m3g/Camera;IIII)V

    iget-object v2, p0, Lan;->G:Ljavax/microedition/m3g/Camera;

    iget-object v3, p0, Lan;->H:Ljavax/microedition/m3g/Transform;

    invoke-virtual {v5, v2, v3}, Ljavax/microedition/m3g/Graphics3D;->setCamera(Ljavax/microedition/m3g/Camera;Ljavax/microedition/m3g/Transform;)V

    iget-object v2, p0, Lan;->G:Ljavax/microedition/m3g/Camera;

    iget-object v3, p0, Lan;->H:Ljavax/microedition/m3g/Transform;

    invoke-virtual {v2, v3}, Ljavax/microedition/m3g/Transformable;->setTransform(Ljavax/microedition/m3g/Transform;)V

    iget-object v2, p0, Lan;->L:Ljavax/microedition/m3g/Node;

    invoke-virtual {v2, v10}, Ljavax/microedition/m3g/Node;->setRenderingEnable(Z)V

    iget-boolean v2, p0, Lan;->F:Z

    if-eqz v2, :cond_5

    iget-object v2, p0, Lan;->J:[Ljavax/microedition/m3g/Node;

    aget-object v2, v2, v1

    invoke-virtual {v2, v10}, Ljavax/microedition/m3g/Node;->setRenderingEnable(Z)V

    iget-object v2, p0, Lan;->J:[Ljavax/microedition/m3g/Node;

    aget-object v0, v2, v0

    invoke-virtual {v0, v10}, Ljavax/microedition/m3g/Node;->setRenderingEnable(Z)V

    iget-object v0, p0, Lan;->J:[Ljavax/microedition/m3g/Node;

    aget-object v0, v0, v6

    invoke-virtual {v0, v10}, Ljavax/microedition/m3g/Node;->setRenderingEnable(Z)V

    iget-object v0, p0, Lan;->J:[Ljavax/microedition/m3g/Node;

    aget-object v0, v0, v4

    invoke-virtual {v0, v10}, Ljavax/microedition/m3g/Node;->setRenderingEnable(Z)V

    :cond_5
    iget-object v0, p0, Lan;->J:[Ljavax/microedition/m3g/Node;

    aget-object v0, v0, v1

    invoke-virtual {v0, v7}, Ljavax/microedition/m3g/Transformable;->setTransform(Ljavax/microedition/m3g/Transform;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_3

    :cond_6
    :goto_4
    invoke-virtual {v5}, Ljavax/microedition/m3g/Graphics3D;->releaseTarget()V

    iget v0, p0, Lan;->ac:I

    iget v2, p0, Lan;->ad:I

    invoke-virtual {p1, v1, v1, v0, v2}, Ljavax/microedition/lcdui/Graphics;->setClip(IIII)V

    return-void

    :catchall_0
    move-exception v0

    invoke-virtual {v5}, Ljavax/microedition/m3g/Graphics3D;->releaseTarget()V

    iget v2, p0, Lan;->ac:I

    iget v3, p0, Lan;->ad:I

    invoke-virtual {p1, v1, v1, v2, v3}, Ljavax/microedition/lcdui/Graphics;->setClip(IIII)V

    throw v0

    :cond_7
    :goto_5
    return-void

    :sswitch_data_0
    .sparse-switch
        0x2 -> :sswitch_a
        0x3 -> :sswitch_9
        0x4 -> :sswitch_9
        0x7 -> :sswitch_8
        0x8 -> :sswitch_7
        0x9 -> :sswitch_6
        0xa -> :sswitch_5
        0xb -> :sswitch_4
        0x14 -> :sswitch_3
        0x16 -> :sswitch_2
        0x1a -> :sswitch_1
        0x22 -> :sswitch_0
    .end sparse-switch
.end method

.method public final a(Ljavax/microedition/lcdui/Graphics;IIIIIZ)V
    .locals 31

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    const/4 v13, 0x0

    packed-switch v2, :pswitch_data_0

    goto/16 :goto_1d

    :pswitch_0
    add-int/lit8 v14, v6, -0x37

    sub-int v15, v5, v3

    shr-int/lit8 v16, v15, 0x1

    add-int v16, v16, v3

    const/16 v17, 0x4

    iget v9, v0, Lan;->ag:I

    sub-int v9, v16, v9

    sub-int/2addr v14, v4

    shr-int/lit8 v16, v14, 0x1

    add-int v16, v16, v4

    iget v8, v0, Lan;->ah:I

    sub-int v8, v16, v8

    const/16 v16, 0x2

    const/16 v11, 0x48

    invoke-static {v11, v13}, Lah;->c(II)I

    move-result v18

    invoke-static {v11, v13}, Lah;->d(II)I

    move-result v19

    const/16 v20, 0x1

    iget v12, v0, Lan;->ai:I

    add-int/2addr v12, v9

    iget v7, v0, Lan;->ac:I

    sub-int v7, v12, v7

    rem-int v7, v7, v18

    iget v10, v0, Lan;->ad:I

    sub-int v10, v8, v10

    rem-int v10, v10, v19

    :goto_0
    iget v11, v0, Lan;->ac:I

    if-gt v7, v11, :cond_1

    move v11, v10

    move/from16 v22, v11

    :goto_1
    iget v10, v0, Lan;->ad:I

    if-gt v11, v10, :cond_0

    const/16 v10, 0x48

    invoke-static {v1, v10, v13, v7, v11}, Lah;->a(Ljavax/microedition/lcdui/Graphics;IIII)V

    add-int v11, v11, v19

    goto :goto_1

    :cond_0
    const/16 v10, 0x48

    add-int v7, v7, v18

    move/from16 v10, v22

    goto :goto_0

    :cond_1
    const/16 v7, 0x18

    invoke-static {v1, v7, v13, v12, v8}, Lah;->a(Ljavax/microedition/lcdui/Graphics;IIII)V

    const/4 v7, 0x1

    :goto_2
    const/16 v10, 0x8

    const/16 v18, 0x3

    const/4 v11, 0x7

    if-ge v7, v11, :cond_5

    sget v11, Lan;->b:I

    if-ne v11, v7, :cond_2

    iget v11, v0, Lan;->as:I

    if-lt v11, v10, :cond_3

    :cond_2
    iget-object v10, v0, Lai;->P:Laf;

    invoke-virtual {v10, v7}, Laf;->aA(I)Z

    move-result v10

    if-eqz v10, :cond_3

    iget-object v10, v0, Lai;->P:Laf;

    add-int/lit8 v11, v7, -0x1

    invoke-virtual {v10, v11}, Laf;->an(I)I

    move-result v10

    add-int/2addr v10, v12

    iget-object v13, v0, Lai;->P:Laf;

    invoke-virtual {v13, v11}, Laf;->ao(I)I

    move-result v13

    add-int/2addr v13, v8

    mul-int/lit8 v11, v11, 0x3

    add-int/lit8 v11, v11, 0x2

    move/from16 v21, v7

    const/4 v7, -0x1

    if-eq v11, v7, :cond_4

    sget-object v7, Ln;->w:[I

    aget v7, v7, v11

    const/4 v11, 0x0

    invoke-static {v1, v7, v11, v10, v13}, Lah;->a(Ljavax/microedition/lcdui/Graphics;IIII)V

    goto :goto_3

    :cond_3
    move/from16 v21, v7

    :cond_4
    :goto_3
    add-int/lit8 v7, v21, 0x1

    const/4 v13, 0x0

    goto :goto_2

    :cond_5
    iget-object v7, v0, Lai;->R:Lh;

    iget v7, v7, Lh;->g:I

    const v13, 0xff00

    const/16 v10, 0x1b

    if-eq v7, v10, :cond_6

    invoke-virtual {v1, v13}, Ljavax/microedition/lcdui/Graphics;->setColor(I)V

    goto :goto_4

    :cond_6
    const v7, 0x666666

    invoke-virtual {v1, v7}, Ljavax/microedition/lcdui/Graphics;->setColor(I)V

    :goto_4
    const/4 v7, 0x1

    :goto_5
    const/16 v22, 0x5

    if-ge v7, v11, :cond_9

    sget v13, Lan;->b:I

    if-ne v13, v7, :cond_7

    iget v13, v0, Lan;->as:I

    if-lt v13, v11, :cond_8

    :cond_7
    iget-object v13, v0, Lai;->P:Laf;

    invoke-virtual {v13, v7}, Laf;->aA(I)Z

    move-result v13

    if-eqz v13, :cond_8

    add-int/lit8 v13, v7, -0x1

    invoke-direct {v0, v13}, Lan;->d(I)[I

    move-result-object v13

    const/16 v19, 0x0

    aget v24, v13, v19

    const/16 v25, 0x7

    add-int v11, v12, v24

    aget v24, v13, v20

    const/16 v26, 0x6

    add-int v10, v8, v24

    aget v24, v13, v16

    move/from16 v27, v7

    add-int v7, v12, v24

    aget v24, v13, v18

    move/from16 v28, v12

    add-int v12, v8, v24

    invoke-static {v1, v11, v10, v7, v12}, Lan;->a(Ljavax/microedition/lcdui/Graphics;IIII)V

    aget v7, v13, v16

    add-int v12, v28, v7

    aget v7, v13, v18

    add-int/2addr v7, v8

    aget v10, v13, v17

    add-int v10, v28, v10

    aget v11, v13, v22

    add-int/2addr v11, v8

    invoke-static {v1, v12, v7, v10, v11}, Lan;->a(Ljavax/microedition/lcdui/Graphics;IIII)V

    aget v7, v13, v17

    add-int v12, v28, v7

    aget v7, v13, v22

    add-int/2addr v7, v8

    aget v10, v13, v26

    add-int v10, v28, v10

    aget v11, v13, v25

    add-int/2addr v11, v8

    invoke-static {v1, v12, v7, v10, v11}, Lan;->a(Ljavax/microedition/lcdui/Graphics;IIII)V

    goto :goto_6

    :cond_8
    move/from16 v27, v7

    move/from16 v28, v12

    const/16 v25, 0x7

    :goto_6
    add-int/lit8 v7, v27, 0x1

    move/from16 v12, v28

    const/4 v11, 0x7

    const v13, 0xff00

    goto :goto_5

    :cond_9
    move/from16 v28, v12

    const/16 v25, 0x7

    const/16 v26, 0x6

    iget v7, v0, Lan;->as:I

    const/4 v10, 0x6

    if-ne v7, v10, :cond_10

    const v7, 0xff00

    invoke-virtual {v1, v7}, Ljavax/microedition/lcdui/Graphics;->setColor(I)V

    sget v7, Lan;->b:I

    add-int/lit8 v7, v7, -0x1

    invoke-direct {v0, v7}, Lan;->d(I)[I

    move-result-object v7

    iget v11, v0, Lan;->aw:I

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    :goto_7
    if-ltz v11, :cond_10

    packed-switch v11, :pswitch_data_1

    goto :goto_9

    :pswitch_1
    aget v12, v7, v17

    aget v13, v7, v22

    aget v23, v7, v10

    aget v24, v7, v25

    goto :goto_9

    :pswitch_2
    aget v10, v7, v16

    aget v12, v7, v18

    aget v23, v7, v17

    aget v24, v7, v22

    goto :goto_8

    :pswitch_3
    const/16 v19, 0x0

    aget v10, v7, v19

    aget v12, v7, v20

    aget v23, v7, v16

    aget v24, v7, v18

    :goto_8
    move v13, v12

    move v12, v10

    :goto_9
    sub-int v10, v23, v12

    sub-int v27, v24, v13

    move-object/from16 v29, v7

    iget v7, v0, Lan;->aw:I

    if-ne v7, v11, :cond_f

    const/high16 v23, -0x10000

    if-nez v10, :cond_b

    if-lez v27, :cond_a

    :goto_a
    const/high16 v27, 0x10000

    goto :goto_c

    :cond_a
    const/high16 v27, -0x10000

    goto :goto_c

    :cond_b
    if-nez v27, :cond_d

    if-lez v10, :cond_c

    :goto_b
    const/high16 v10, 0x10000

    goto :goto_c

    :cond_c
    const/high16 v10, -0x10000

    goto :goto_c

    :cond_d
    invoke-static {v10}, Ljava/lang/Math;->abs(I)I

    move-result v7

    move/from16 v30, v10

    invoke-static/range {v27 .. v27}, Ljava/lang/Math;->abs(I)I

    move-result v10

    if-le v7, v10, :cond_e

    shl-int/lit8 v7, v27, 0x10

    invoke-static/range {v30 .. v30}, Ljava/lang/Math;->abs(I)I

    move-result v10

    div-int v27, v7, v10

    if-lez v30, :cond_c

    goto :goto_b

    :cond_e
    shl-int/lit8 v7, v30, 0x10

    invoke-static/range {v27 .. v27}, Ljava/lang/Math;->abs(I)I

    move-result v10

    div-int v10, v7, v10

    if-lez v27, :cond_a

    goto :goto_a

    :goto_c
    iget v7, v0, Lan;->av:I

    mul-int v10, v10, v7

    shr-int/lit8 v7, v10, 0x10

    add-int/2addr v7, v12

    iget v10, v0, Lan;->av:I

    mul-int v27, v27, v10

    shr-int/lit8 v10, v27, 0x10

    add-int/2addr v10, v13

    move/from16 v23, v7

    move/from16 v24, v10

    :cond_f
    add-int v7, v28, v12

    add-int v10, v8, v13

    move/from16 v27, v11

    add-int v11, v28, v23

    move/from16 v30, v12

    add-int v12, v8, v24

    invoke-static {v1, v7, v10, v11, v12}, Lan;->a(Ljavax/microedition/lcdui/Graphics;IIII)V

    add-int/lit8 v11, v27, -0x1

    move-object/from16 v7, v29

    move/from16 v12, v30

    const/4 v10, 0x6

    goto/16 :goto_7

    :cond_10
    invoke-virtual {v1, v3, v4, v15, v14}, Ljavax/microedition/lcdui/Graphics;->setClip(IIII)V

    iget-object v7, v0, Lai;->P:Laf;

    invoke-virtual {v7}, Laf;->aP()B

    move-result v7

    iget-object v10, v0, Lai;->R:Lh;

    iget v10, v10, Lh;->g:I

    const/16 v11, 0x15

    const/16 v12, 0x1b

    if-eq v10, v12, :cond_20

    iget-object v10, v0, Lai;->P:Laf;

    invoke-virtual {v10, v7}, Laf;->an(I)I

    move-result v10

    add-int/2addr v10, v9

    iget-object v12, v0, Lai;->P:Laf;

    invoke-virtual {v12, v7}, Laf;->ao(I)I

    move-result v12

    add-int/2addr v12, v8

    iget v13, v0, Lan;->as:I

    const/16 v14, 0x13

    if-eqz v13, :cond_15

    invoke-direct {v0, v1, v7, v9, v8}, Lan;->b(Ljavax/microedition/lcdui/Graphics;III)V

    iget v13, v0, Lan;->as:I

    const/4 v15, 0x5

    if-eq v13, v15, :cond_13

    iget v13, v0, Lan;->as:I

    const/4 v15, 0x1

    if-eq v13, v15, :cond_13

    iget v13, v0, Lan;->as:I

    const/4 v15, 0x2

    if-ne v13, v15, :cond_11

    goto :goto_d

    :cond_11
    iget-object v13, v0, Lai;->P:Laf;

    invoke-virtual {v13}, Laf;->I()I

    move-result v13

    iget-object v15, v0, Lai;->P:Laf;

    invoke-virtual {v15}, Laf;->aN()B

    move-result v15

    invoke-static {v15}, Laf;->az(I)B

    move-result v15

    if-ge v13, v15, :cond_12

    goto :goto_e

    :cond_12
    invoke-static {v1, v11, v7, v10, v12}, Lah;->a(Ljavax/microedition/lcdui/Graphics;IIII)V

    goto :goto_f

    :cond_13
    :goto_d
    iget-object v13, v0, Lai;->P:Laf;

    invoke-virtual {v13}, Laf;->I()I

    move-result v13

    iget-object v15, v0, Lai;->P:Laf;

    invoke-virtual {v15}, Laf;->aN()B

    move-result v15

    invoke-static {v15}, Laf;->az(I)B

    move-result v15

    if-ge v13, v15, :cond_14

    :goto_e
    const/4 v13, 0x0

    invoke-static {v1, v14, v13, v10, v12}, Lah;->a(Ljavax/microedition/lcdui/Graphics;IIII)V

    goto :goto_f

    :cond_14
    const/16 v13, 0x14

    invoke-static {v1, v13, v7, v10, v12}, Lah;->a(Ljavax/microedition/lcdui/Graphics;IIII)V

    :cond_15
    :goto_f
    iget v7, v0, Lan;->as:I

    const/4 v13, 0x7

    if-ne v7, v13, :cond_16

    iget-object v7, v0, Lan;->aq:Lf;

    invoke-virtual {v7, v1, v10, v12}, Lf;->a(Ljavax/microedition/lcdui/Graphics;II)V

    iget-object v7, v0, Lan;->ap:Lf;

    invoke-virtual {v7, v1, v10, v12}, Lf;->a(Ljavax/microedition/lcdui/Graphics;II)V

    :cond_16
    iget v7, v0, Lan;->as:I

    if-ltz v7, :cond_23

    iget v7, v0, Lan;->as:I

    const/16 v10, 0x8

    if-gt v7, v10, :cond_23

    const/4 v7, 0x0

    :goto_10
    const/4 v13, 0x7

    if-ge v7, v13, :cond_23

    iget-object v10, v0, Lai;->P:Laf;

    invoke-virtual {v10, v7}, Laf;->an(I)I

    move-result v10

    add-int/2addr v10, v9

    iget-object v12, v0, Lai;->P:Laf;

    invoke-virtual {v12, v7}, Laf;->ao(I)I

    move-result v12

    add-int/2addr v12, v8

    iget-object v13, v0, Lai;->P:Laf;

    invoke-virtual {v13, v7}, Laf;->aA(I)Z

    move-result v13

    if-eqz v13, :cond_1f

    iget v13, v0, Lan;->as:I

    if-eqz v13, :cond_17

    iget v13, v0, Lan;->as:I

    const/16 v15, 0x8

    if-ne v13, v15, :cond_19

    :cond_17
    iget-object v13, v0, Lai;->P:Laf;

    invoke-virtual {v13}, Laf;->aN()B

    move-result v13

    if-ne v7, v13, :cond_19

    iget-object v13, v0, Lan;->an:Lf;

    invoke-virtual {v13}, Lf;->a()Z

    move-result v13

    iget-object v15, v0, Lan;->an:Lf;

    if-eqz v13, :cond_18

    invoke-virtual {v15, v1, v10, v12}, Lf;->a(Ljavax/microedition/lcdui/Graphics;II)V

    goto :goto_11

    :cond_18
    const/16 v13, 0x3c

    const/4 v11, 0x4

    invoke-virtual {v15, v13, v11}, Lf;->a(II)V

    :cond_19
    :goto_11
    sget v11, Lan;->b:I

    if-ne v11, v7, :cond_1a

    iget v11, v0, Lan;->as:I

    const/4 v13, 0x7

    if-eq v11, v13, :cond_1a

    iget v11, v0, Lan;->as:I

    const/16 v15, 0x8

    if-ne v11, v15, :cond_1f

    goto :goto_12

    :cond_1a
    const/16 v15, 0x8

    :goto_12
    iget-object v11, v0, Lai;->P:Laf;

    invoke-virtual {v11}, Laf;->aN()B

    move-result v11

    if-ne v7, v11, :cond_1c

    iget-object v11, v0, Lai;->P:Laf;

    invoke-virtual {v11}, Laf;->I()I

    move-result v11

    invoke-static {v7}, Laf;->az(I)B

    move-result v13

    if-ge v11, v13, :cond_1b

    const/4 v13, 0x0

    goto :goto_13

    :cond_1b
    const/16 v11, 0x14

    const/4 v13, 0x0

    goto :goto_14

    :cond_1c
    const/4 v13, 0x0

    iget-object v11, v0, Lai;->P:Laf;

    invoke-virtual {v11}, Laf;->I()I

    move-result v11

    invoke-static {v7}, Laf;->az(I)B

    move-result v15

    if-ge v11, v15, :cond_1d

    :goto_13
    invoke-static {v1, v14, v13, v10, v12}, Lah;->a(Ljavax/microedition/lcdui/Graphics;IIII)V

    goto :goto_15

    :cond_1d
    const/16 v11, 0x15

    :goto_14
    invoke-static {v1, v11, v7, v10, v12}, Lah;->a(Ljavax/microedition/lcdui/Graphics;IIII)V

    :goto_15
    iget-object v10, v0, Lan;->am:Lf;

    invoke-virtual {v10}, Lf;->a()Z

    move-result v10

    if-eqz v10, :cond_1e

    iget-object v10, v0, Lan;->am:Lf;

    iget-object v11, v0, Lai;->P:Laf;

    const/4 v12, 0x6

    invoke-virtual {v11, v12}, Laf;->an(I)I

    move-result v11

    add-int/2addr v11, v9

    iget-object v13, v0, Lai;->P:Laf;

    invoke-virtual {v13, v12}, Laf;->ao(I)I

    move-result v13

    add-int/2addr v13, v8

    add-int/lit8 v13, v13, -0x1e

    invoke-virtual {v10, v1, v11, v13}, Lf;->a(Ljavax/microedition/lcdui/Graphics;II)V

    goto :goto_16

    :cond_1e
    iget-object v10, v0, Lai;->P:Laf;

    invoke-virtual {v10}, Laf;->aR()Z

    move-result v10

    if-eqz v10, :cond_1f

    const/16 v10, 0xd

    invoke-static {v10}, Lah;->a(I)I

    move-result v10

    const/16 v20, 0x1

    add-int/lit8 v10, v10, -0x1

    iget-object v11, v0, Lai;->P:Laf;

    const/4 v12, 0x6

    invoke-virtual {v11, v12}, Laf;->an(I)I

    move-result v11

    add-int/2addr v11, v9

    iget-object v13, v0, Lai;->P:Laf;

    invoke-virtual {v13, v12}, Laf;->ao(I)I

    move-result v13

    add-int/2addr v13, v8

    add-int/lit8 v13, v13, -0x1e

    const/16 v15, 0xd

    invoke-static {v1, v15, v10, v11, v13}, Lah;->a(Ljavax/microedition/lcdui/Graphics;IIII)V

    goto :goto_17

    :cond_1f
    :goto_16
    const/4 v12, 0x6

    :goto_17
    add-int/lit8 v7, v7, 0x1

    const/16 v11, 0x15

    const/16 v17, 0x4

    goto/16 :goto_10

    :cond_20
    iget-object v10, v0, Lai;->R:Lh;

    iget v10, v10, Lh;->g:I

    const/16 v12, 0x1b

    if-ne v10, v12, :cond_23

    invoke-direct {v0, v1, v7, v9, v8}, Lan;->b(Ljavax/microedition/lcdui/Graphics;III)V

    iget-object v10, v0, Lai;->P:Laf;

    invoke-virtual {v10, v7}, Laf;->an(I)I

    move-result v10

    add-int/2addr v10, v9

    iget-object v11, v0, Lai;->P:Laf;

    invoke-virtual {v11, v7}, Laf;->ao(I)I

    move-result v11

    add-int/2addr v11, v8

    iget-object v12, v0, Lai;->P:Laf;

    invoke-virtual {v12}, Laf;->aN()B

    move-result v12

    if-ne v7, v12, :cond_21

    const/16 v13, 0x14

    invoke-static {v1, v13, v7, v10, v11}, Lah;->a(Ljavax/microedition/lcdui/Graphics;IIII)V

    goto :goto_18

    :cond_21
    const/16 v12, 0x15

    invoke-static {v1, v12, v7, v10, v11}, Lah;->a(Ljavax/microedition/lcdui/Graphics;IIII)V

    :goto_18
    invoke-static {v7}, Laf;->j(I)B

    move-result v12

    packed-switch v12, :pswitch_data_2

    goto :goto_1a

    :pswitch_4
    const/16 v12, 0x39

    const/4 v13, 0x0

    goto :goto_19

    :pswitch_5
    const/4 v13, 0x0

    const/16 v12, 0x38

    goto :goto_19

    :pswitch_6
    const/4 v13, 0x0

    const/16 v12, 0x37

    :goto_19
    invoke-static {v1, v12, v13, v10, v11}, Lah;->a(Ljavax/microedition/lcdui/Graphics;IIII)V

    :goto_1a
    const/4 v10, 0x0

    const/4 v13, 0x7

    :goto_1b
    if-ge v10, v13, :cond_23

    iget-object v11, v0, Lai;->P:Laf;

    invoke-virtual {v11, v10}, Laf;->an(I)I

    move-result v11

    add-int/2addr v11, v9

    iget-object v12, v0, Lai;->P:Laf;

    invoke-virtual {v12, v10}, Laf;->ao(I)I

    move-result v12

    add-int/2addr v12, v8

    if-eq v10, v7, :cond_22

    const/16 v14, 0x5d

    const/4 v15, 0x0

    invoke-static {v1, v14, v15, v11, v12}, Lah;->a(Ljavax/microedition/lcdui/Graphics;IIII)V

    goto :goto_1c

    :cond_22
    const/4 v15, 0x0

    :goto_1c
    add-int/lit8 v10, v10, 0x1

    goto :goto_1b

    :cond_23
    const/4 v15, 0x0

    iget v7, v0, Lan;->ac:I

    iget v8, v0, Lan;->ad:I

    invoke-virtual {v1, v15, v15, v7, v8}, Ljavax/microedition/lcdui/Graphics;->setClip(IIII)V

    :goto_1d
    if-eqz p7, :cond_2c

    iget-object v1, v0, Lai;->R:Lh;

    iget v1, v1, Lh;->g:I

    const/16 v12, 0x1b

    if-eq v1, v12, :cond_24

    iget-object v1, v0, Lai;->R:Lh;

    iget v1, v1, Lh;->g:I

    const/16 v7, 0x19

    if-eq v1, v7, :cond_24

    iget v1, v0, Lan;->aP:I

    if-ltz v1, :cond_2c

    iget v1, v0, Lan;->aQ:I

    if-ltz v1, :cond_2c

    iget v1, v0, Lan;->aP:I

    if-lt v1, v3, :cond_2c

    iget v1, v0, Lan;->aP:I

    if-gt v1, v5, :cond_2c

    iget v1, v0, Lan;->aQ:I

    if-lt v1, v4, :cond_2c

    iget v1, v0, Lan;->aQ:I

    if-gt v1, v6, :cond_2c

    invoke-direct {v0, v2}, Lan;->t(I)V

    return-void

    :cond_24
    iget-object v1, v0, Lai;->R:Lh;

    iget v1, v1, Lh;->g:I

    const/16 v12, 0x1b

    if-ne v1, v12, :cond_2a

    iget-object v1, v0, Lai;->P:Laf;

    invoke-virtual {v1}, Laf;->aP()B

    move-result v1

    iget-object v2, v0, Lai;->P:Laf;

    invoke-virtual {v2, v1}, Laf;->ak(I)I

    move-result v2

    sget v3, Lan;->aB:I

    iget-object v4, v0, Lai;->P:Laf;

    invoke-virtual {v4, v1}, Laf;->ak(I)I

    move-result v4

    add-int/2addr v4, v3

    const/16 v20, 0x1

    add-int/lit8 v4, v4, -0x1

    const/16 v5, 0x168

    div-int/2addr v5, v2

    iget v2, v0, Lan;->ac:I

    const/16 v16, 0x2

    div-int/lit8 v2, v2, 0x2

    iget v6, v0, Lan;->ad:I

    div-int/lit8 v6, v6, 0x2

    const/4 v11, 0x0

    const/16 v13, 0x14

    invoke-static {v13, v11}, Lah;->d(II)I

    move-result v7

    div-int/lit8 v7, v7, 0x2

    sub-int/2addr v6, v7

    invoke-direct {v0, v2, v6}, Lan;->f(II)Z

    move-result v2

    if-eqz v2, :cond_26

    iget-object v2, v0, Lai;->P:Laf;

    iget-byte v2, v2, Laf;->O:B

    if-eq v2, v1, :cond_25

    iget-object v2, v0, Lai;->P:Laf;

    int-to-byte v1, v1

    iput-byte v1, v2, Laf;->O:B

    iput v1, v0, Lan;->c:I

    goto/16 :goto_21

    :cond_25
    iget v1, v0, Lan;->aR:I

    or-int/lit16 v1, v1, 0x1020

    iput v1, v0, Lan;->aR:I

    goto/16 :goto_21

    :goto_1e
    iput v7, v0, Lan;->aP:I

    iput v7, v0, Lan;->aQ:I

    return-void

    :cond_26
    const/16 v1, 0x2d

    :goto_1f
    if-gt v3, v4, :cond_29

    int-to-double v6, v1

    const-wide v8, 0x3f91df46a1fae711L    # 0.0174532925

    mul-double v6, v6, v8

    invoke-static {v6, v7}, Ljava/lang/Math;->cos(D)D

    move-result-wide v8

    const-wide/high16 v10, 0x404e000000000000L    # 60.0

    mul-double v8, v8, v10

    double-to-int v2, v8

    iget v8, v0, Lan;->ac:I

    const/16 v16, 0x2

    div-int/lit8 v8, v8, 0x2

    add-int/2addr v2, v8

    const/16 v17, 0x4

    add-int/lit8 v2, v2, -0x4

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    mul-double v6, v6, v10

    double-to-int v6, v6

    iget v7, v0, Lan;->ad:I

    div-int/lit8 v7, v7, 0x2

    add-int/2addr v6, v7

    const/4 v11, 0x0

    const/16 v13, 0x14

    invoke-static {v13, v11}, Lah;->d(II)I

    move-result v7

    div-int/lit8 v7, v7, 0x2

    sub-int/2addr v6, v7

    add-int/lit8 v6, v6, -0x4

    invoke-direct {v0, v2, v6}, Lan;->f(II)Z

    move-result v2

    if-eqz v2, :cond_28

    iget-object v2, v0, Lai;->P:Laf;

    iget-byte v2, v2, Laf;->O:B

    if-eq v2, v3, :cond_27

    iget-object v2, v0, Lai;->P:Laf;

    int-to-byte v6, v3

    iput-byte v6, v2, Laf;->O:B

    iput v6, v0, Lan;->c:I

    goto :goto_20

    :cond_27
    iget v2, v0, Lan;->aR:I

    or-int/lit16 v2, v2, 0x1020

    iput v2, v0, Lan;->aR:I

    :goto_20
    const/4 v7, -0x1

    iput v7, v0, Lan;->aP:I

    iput v7, v0, Lan;->aQ:I

    :cond_28
    add-int/2addr v1, v5

    add-int/lit8 v3, v3, 0x1

    goto :goto_1f

    :cond_29
    return-void

    :cond_2a
    iget v1, v0, Lan;->ac:I

    const/16 v16, 0x2

    div-int/lit8 v1, v1, 0x2

    iget v7, v0, Lan;->ad:I

    div-int/lit8 v7, v7, 0x2

    const/4 v11, 0x0

    const/16 v13, 0x14

    invoke-static {v13, v11}, Lah;->d(II)I

    move-result v8

    div-int/lit8 v8, v8, 0x2

    sub-int/2addr v7, v8

    invoke-direct {v0, v1, v7}, Lan;->f(II)Z

    move-result v1

    if-eqz v1, :cond_2b

    iget v1, v0, Lan;->aR:I

    or-int/lit16 v1, v1, 0x1020

    iput v1, v0, Lan;->aR:I

    :goto_21
    const/4 v7, -0x1

    goto/16 :goto_1e

    :cond_2b
    iget v1, v0, Lan;->aP:I

    if-ltz v1, :cond_2c

    iget v1, v0, Lan;->aQ:I

    if-ltz v1, :cond_2c

    iget v1, v0, Lan;->aP:I

    if-lt v1, v3, :cond_2c

    iget v1, v0, Lan;->aP:I

    if-gt v1, v5, :cond_2c

    iget v1, v0, Lan;->aQ:I

    if-lt v1, v4, :cond_2c

    iget v1, v0, Lan;->aQ:I

    if-gt v1, v6, :cond_2c

    invoke-direct {v0, v2}, Lan;->t(I)V

    :cond_2c
    return-void

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x1
        :pswitch_6
        :pswitch_5
        :pswitch_4
    .end packed-switch
.end method

.method public final b(I)V
    .locals 30

    move-object/from16 v1, p0

    move/from16 v2, p1

    :try_start_0
    iget-object v0, v1, Lai;->P:Laf;

    iget-object v3, v1, Lai;->R:Lh;

    invoke-virtual {v3, v2}, Lh;->b(I)V

    iget v3, v1, Lan;->aS:I

    const/4 v4, 0x0

    if-lez v3, :cond_0

    iget v3, v1, Lan;->aS:I

    sub-int/2addr v3, v2

    iput v3, v1, Lan;->aS:I

    iget v3, v1, Lan;->aS:I

    if-gtz v3, :cond_0

    iget-boolean v3, v1, Lan;->aT:Z

    if-eqz v3, :cond_0

    iget-object v3, v1, Lai;->R:Lh;

    invoke-virtual {v3}, Lh;->b()V

    iput-boolean v4, v1, Lan;->aT:Z

    :cond_0
    iget-object v3, v1, Lai;->R:Lh;

    iget v3, v3, Lh;->g:I

    const/16 v5, 0x19

    const/4 v6, 0x3

    const/4 v7, 0x0

    const/4 v8, 0x2

    const/4 v9, 0x1

    sparse-switch v3, :sswitch_data_0

    iget-object v0, v1, Lai;->S:Lad;

    goto/16 :goto_c

    :sswitch_0
    invoke-direct/range {p0 .. p1}, Lan;->c(I)V

    iget-object v0, v1, Lai;->S:Lad;

    iget-object v2, v1, Lai;->P:Laf;

    iget v3, v1, Lan;->c:I

    invoke-virtual {v2, v3}, Laf;->aA(I)Z

    move-result v2

    invoke-virtual {v0, v2}, Lad;->a(Z)V

    return-void

    :sswitch_1
    iget-object v0, v1, Lan;->ab:Laa;

    invoke-virtual {v0, v2, v7}, Laa;->a(ILab;)V

    sget-boolean v0, Lan;->aE:Z

    if-nez v0, :cond_16

    iget v0, v1, Lan;->c:I

    invoke-direct {v1, v0, v6}, Lan;->e(II)V

    iget-object v0, v1, Lai;->P:Laf;

    invoke-virtual {v0, v5}, Laf;->aD(I)V

    iget-object v0, v1, Lai;->P:Laf;

    invoke-virtual {v0}, Laf;->ad()I

    move-result v0

    if-ne v0, v8, :cond_1

    invoke-static {}, Laf;->H()B

    move-result v0

    iput-byte v0, v1, Lan;->E:B

    iget-object v0, v1, Lai;->P:Laf;

    iget-byte v2, v1, Lan;->E:B

    invoke-virtual {v0, v2}, Laf;->N(I)V

    iget v0, v1, Lan;->c:I

    invoke-direct {v1, v0, v6}, Lan;->e(II)V

    invoke-direct {v1}, Lan;->d()V

    return-void

    :cond_1
    iget-object v0, v1, Lai;->R:Lh;

    const/16 v2, 0x16

    invoke-virtual {v0, v2}, Lh;->e(I)V

    return-void

    :sswitch_2
    iget-object v0, v1, Lan;->ab:Laa;

    invoke-virtual {v0, v2, v7}, Laa;->a(ILab;)V

    invoke-direct/range {p0 .. p1}, Lan;->c(I)V

    iget-object v0, v1, Lai;->S:Lad;

    iget-object v2, v1, Lai;->P:Laf;

    iget v3, v1, Lan;->c:I

    invoke-virtual {v2, v3}, Laf;->aA(I)Z

    move-result v2

    invoke-virtual {v0, v2}, Lad;->a(Z)V

    return-void

    :sswitch_3
    iget-object v0, v1, Lan;->ab:Laa;

    invoke-virtual {v0, v2, v7}, Laa;->a(ILab;)V

    sget-boolean v0, Lan;->aE:Z

    if-nez v0, :cond_16

    iget-object v0, v1, Lai;->R:Lh;

    const/16 v2, 0xf

    invoke-virtual {v0, v2}, Lh;->e(I)V

    return-void

    :sswitch_4
    iget-object v0, v1, Lai;->S:Lad;

    invoke-virtual {v0, v9}, Lad;->a(Z)V

    iget-object v0, v1, Lan;->I:[[Ljavax/microedition/m3g/Node;

    if-eqz v0, :cond_16

    invoke-direct/range {p0 .. p1}, Lan;->s(I)V

    return-void

    :sswitch_5
    invoke-virtual {v0}, Laf;->j()V

    return-void

    :sswitch_6
    invoke-direct/range {p0 .. p1}, Lan;->s(I)V

    return-void

    :sswitch_7
    iget-object v3, v1, Lai;->P:Laf;

    invoke-virtual {v3}, Laf;->c()Lag;

    move-result-object v7
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    const-wide/16 v10, 0xa

    :try_start_1
    invoke-static {v10, v11}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    :catch_0
    move-exception v0

    :goto_0
    :try_start_2
    invoke-static {}, Ljava/lang/Thread;->yield()V

    iget v0, v1, Lan;->y:I

    const-wide/16 v10, 0x0

    const-wide/16 v12, 0x2

    const/16 v14, 0xa

    const/16 v15, 0x8

    if-ge v0, v14, :cond_4

    invoke-virtual {v3, v8}, Laf;->f(I)V

    iput v4, v1, Lan;->e:I

    iput v4, v1, Lan;->z:I

    iput v4, v1, Lan;->d:I

    :goto_1
    iget-short v0, v3, Laf;->K:S

    if-ge v4, v0, :cond_3

    shl-int/lit8 v0, v4, 0x1

    sget-object v2, Laf;->L:[J

    add-int/2addr v0, v9

    aget-wide v5, v2, v0

    and-long/2addr v5, v12

    cmp-long v0, v5, v10

    if-eqz v0, :cond_2

    iget v0, v1, Lan;->z:I

    add-int/2addr v0, v9

    iput v0, v1, Lan;->z:I

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_3
    invoke-virtual {v3}, Laf;->P()I

    move-result v0

    new-array v2, v0, [[Ljavax/microedition/m3g/Node;

    iput-object v2, v1, Lan;->aI:[[Ljavax/microedition/m3g/Node;

    new-array v2, v0, [Z

    iput-object v2, v1, Lan;->aK:[Z

    new-array v2, v0, [Z

    iput-object v2, v1, Lan;->aJ:[Z

    add-int/2addr v0, v15

    iput v0, v1, Lan;->A:I

    iput v14, v1, Lan;->y:I

    return-void

    :cond_4
    iget v0, v1, Lan;->y:I

    const/16 v5, 0x3c

    if-ge v0, v5, :cond_b

    iget v0, v1, Lan;->C:I

    if-lez v0, :cond_5

    iget v0, v1, Lan;->C:I

    sub-int/2addr v0, v2

    iput v0, v1, Lan;->C:I

    return-void

    :cond_5
    const/4 v0, 0x0

    :goto_2
    if-gtz v0, :cond_9

    iget v2, v1, Lan;->d:I

    iget-short v6, v3, Laf;->K:S

    if-ge v2, v6, :cond_9

    iget v2, v1, Lan;->d:I

    shl-int/2addr v2, v9

    sget-object v6, Laf;->L:[J

    move-wide/from16 v17, v10

    aget-wide v10, v6, v2

    long-to-int v6, v10

    sget-object v8, Laf;->L:[J

    add-int/lit8 v2, v2, 0x1

    aget-wide v10, v8, v2

    and-long/2addr v10, v12

    cmp-long v2, v10, v17

    if-eqz v2, :cond_7

    invoke-static {v7, v6}, Lah;->a(Lag;I)Z

    move-result v2

    if-eqz v2, :cond_6

    add-int/lit8 v0, v0, 0x1

    iget v2, v1, Lan;->e:I

    add-int/2addr v2, v9

    iput v2, v1, Lan;->e:I

    goto :goto_3

    :cond_6
    const/4 v2, 0x1

    goto :goto_4

    :cond_7
    :goto_3
    const/4 v2, 0x0

    :goto_4
    if-nez v2, :cond_8

    iget v2, v1, Lan;->d:I

    add-int/2addr v2, v9

    iput v2, v1, Lan;->d:I

    iput v4, v1, Lan;->C:I

    :cond_8
    move-wide/from16 v10, v17

    goto :goto_2

    :cond_9
    iget v0, v1, Lan;->z:I

    if-lez v0, :cond_a

    iget v0, v1, Lan;->e:I

    mul-int/lit8 v0, v0, 0x32

    iget v2, v1, Lan;->z:I

    div-int/2addr v0, v2

    add-int/2addr v0, v14

    iput v0, v1, Lan;->y:I

    return-void

    :cond_a
    iput v5, v1, Lan;->y:I

    return-void

    :cond_b
    iget v0, v1, Lan;->y:I

    const/16 v2, 0x5f

    if-ge v0, v2, :cond_d

    iget v0, v1, Lan;->B:I

    const/16 v3, 0x48

    packed-switch v0, :pswitch_data_0

    iget v0, v1, Lan;->B:I

    goto/16 :goto_5

    :pswitch_0
    const/16 v0, 0x49

    invoke-virtual {v7, v0}, Lag;->f(I)Ljavax/microedition/m3g/Image2D;

    move-result-object v0

    const/16 v3, 0x5b

    invoke-static {v3}, Lag;->e(I)Ljavax/microedition/m3g/Node;

    move-result-object v3

    iput-object v3, v1, Lan;->K:Ljavax/microedition/m3g/Node;

    iget-object v3, v1, Lan;->K:Ljavax/microedition/m3g/Node;

    invoke-static {v3, v0}, Laf;->a(Ljavax/microedition/m3g/Node;Ljavax/microedition/m3g/Image2D;)V

    const/16 v3, 0x5c

    invoke-static {v3}, Lag;->e(I)Ljavax/microedition/m3g/Node;

    move-result-object v3

    iput-object v3, v1, Lan;->L:Ljavax/microedition/m3g/Node;

    iget-object v3, v1, Lan;->L:Ljavax/microedition/m3g/Node;

    invoke-static {v3, v0}, Laf;->a(Ljavax/microedition/m3g/Node;Ljavax/microedition/m3g/Image2D;)V

    iget-object v0, v1, Lan;->K:Ljavax/microedition/m3g/Node;

    const v3, 0x3dcccccd    # 0.1f

    invoke-virtual {v0, v3, v3, v3}, Ljavax/microedition/m3g/Transformable;->setScale(FFF)V

    iget-object v0, v1, Lan;->L:Ljavax/microedition/m3g/Node;

    invoke-virtual {v0, v3, v3, v3}, Ljavax/microedition/m3g/Transformable;->setScale(FFF)V

    new-instance v0, Ljavax/microedition/m3g/Transform;

    invoke-direct {v0}, Ljavax/microedition/m3g/Transform;-><init>()V

    iput-object v0, v1, Lan;->N:Ljavax/microedition/m3g/Transform;

    iget-object v0, v1, Lan;->N:Ljavax/microedition/m3g/Transform;

    const/high16 v3, 0x3f800000    # 1.0f

    const/high16 v4, -0x40800000    # -1.0f

    invoke-virtual {v0, v4, v4, v3}, Ljavax/microedition/m3g/Transform;->postScale(FFF)V

    new-instance v0, Ljavax/microedition/m3g/Transform;

    invoke-direct {v0}, Ljavax/microedition/m3g/Transform;-><init>()V

    iput-object v0, v1, Lan;->O:Ljavax/microedition/m3g/Transform;

    iget-object v0, v1, Lan;->O:Ljavax/microedition/m3g/Transform;

    const/high16 v4, 0x43340000    # 180.0f

    const/4 v6, 0x0

    invoke-virtual {v0, v4, v6, v3, v6}, Ljavax/microedition/m3g/Transform;->postRotate(FFFF)V

    goto/16 :goto_6

    :pswitch_1
    invoke-virtual {v7, v3}, Lag;->f(I)Ljavax/microedition/m3g/Image2D;

    move-result-object v0

    const/16 v3, 0x414

    invoke-virtual {v7, v3}, Lag;->h(I)Ljavax/microedition/m3g/Node;

    move-result-object v3

    const/16 v4, 0x405

    invoke-virtual {v7, v4}, Lag;->h(I)Ljavax/microedition/m3g/Node;

    move-result-object v4

    invoke-static {v3, v0}, Laf;->a(Ljavax/microedition/m3g/Node;Ljavax/microedition/m3g/Image2D;)V

    invoke-static {v3, v15}, Laf;->a(Ljavax/microedition/m3g/Node;I)V

    iput-object v3, v1, Lan;->aG:Ljavax/microedition/m3g/Node;

    invoke-static {v4, v0}, Laf;->a(Ljavax/microedition/m3g/Node;Ljavax/microedition/m3g/Image2D;)V

    invoke-static {v4, v15}, Laf;->a(Ljavax/microedition/m3g/Node;I)V

    iput-object v4, v1, Lan;->aH:Ljavax/microedition/m3g/Node;

    goto/16 :goto_6

    :pswitch_2
    invoke-virtual {v7, v8, v9}, Lag;->b(II)Ljava/lang/Object;

    goto/16 :goto_6

    :pswitch_3
    invoke-virtual {v7, v6, v9}, Lag;->b(II)Ljava/lang/Object;

    goto/16 :goto_6

    :pswitch_4
    const/16 v0, 0x46

    invoke-virtual {v7, v0, v8}, Lag;->b(II)Ljava/lang/Object;

    goto/16 :goto_6

    :pswitch_5
    const/16 v0, 0x44

    invoke-virtual {v7, v0, v8}, Lag;->b(II)Ljava/lang/Object;

    goto :goto_6

    :pswitch_6
    invoke-virtual {v7, v3}, Lag;->f(I)Ljavax/microedition/m3g/Image2D;

    goto :goto_6

    :goto_5
    sub-int/2addr v0, v15

    iget-object v6, v1, Lai;->P:Laf;

    invoke-virtual {v6}, Laf;->c()Lag;

    move-result-object v7

    invoke-virtual {v6, v0}, Laf;->u(I)S

    move-result v8

    invoke-virtual {v7, v8}, Lag;->f(I)Ljavax/microedition/m3g/Image2D;

    move-result-object v8

    invoke-virtual {v6, v0}, Laf;->q(I)S

    move-result v10

    invoke-virtual {v7, v10}, Lag;->h(I)Ljavax/microedition/m3g/Node;

    move-result-object v10

    invoke-static {v10}, Lag;->a(Ljavax/microedition/m3g/Node;)V

    invoke-virtual {v6, v0}, Laf;->r(I)S

    move-result v11

    invoke-virtual {v7, v11}, Lag;->h(I)Ljavax/microedition/m3g/Node;

    move-result-object v11

    invoke-virtual {v6, v0}, Laf;->s(I)S

    move-result v12

    invoke-virtual {v7, v12}, Lag;->h(I)Ljavax/microedition/m3g/Node;

    move-result-object v12

    invoke-static {v10, v8}, Laf;->a(Ljavax/microedition/m3g/Node;Ljavax/microedition/m3g/Image2D;)V

    invoke-static {v11, v8}, Laf;->a(Ljavax/microedition/m3g/Node;Ljavax/microedition/m3g/Image2D;)V

    if-eqz v12, :cond_c

    invoke-virtual {v7, v3}, Lag;->f(I)Ljavax/microedition/m3g/Image2D;

    invoke-static {v12, v8}, Laf;->a(Ljavax/microedition/m3g/Node;Ljavax/microedition/m3g/Image2D;)V

    :cond_c
    iget-object v3, v1, Lan;->aG:Ljavax/microedition/m3g/Node;

    iget-object v7, v1, Lan;->aH:Ljavax/microedition/m3g/Node;

    const/16 v28, 0x0

    const/16 v29, 0x1

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    move/from16 v17, v0

    move-object/from16 v26, v3

    move-object/from16 v16, v6

    move-object/from16 v27, v7

    move-object/from16 v18, v10

    move-object/from16 v19, v11

    move-object/from16 v20, v12

    invoke-virtual/range {v16 .. v29}, Laf;->a(ILjavax/microedition/m3g/Node;Ljavax/microedition/m3g/Node;Ljavax/microedition/m3g/Node;Ljavax/microedition/m3g/Node;Ljavax/microedition/m3g/Node;Ljavax/microedition/m3g/Node;Ljavax/microedition/m3g/Node;Ljavax/microedition/m3g/Node;Ljavax/microedition/m3g/Node;Ljavax/microedition/m3g/Node;Ljavax/microedition/m3g/Node;Z)[Ljavax/microedition/m3g/Node;

    move-result-object v0

    iget-object v3, v1, Lan;->aI:[[Ljavax/microedition/m3g/Node;

    aput-object v0, v3, v17

    iget-object v0, v1, Lan;->aJ:[Z

    aput-boolean v4, v0, v17

    iget-object v0, v1, Lan;->aK:[Z

    aput-boolean v4, v0, v17

    :goto_6
    :pswitch_7
    iget v0, v1, Lan;->B:I

    add-int/2addr v0, v9

    iput v0, v1, Lan;->B:I

    iget v0, v1, Lan;->A:I

    const/16 v3, 0x23

    div-int/2addr v3, v0

    iget v0, v1, Lan;->B:I

    mul-int v3, v3, v0

    add-int/2addr v3, v5

    iput v3, v1, Lan;->y:I

    iget v0, v1, Lan;->B:I

    iget v3, v1, Lan;->A:I

    if-ne v0, v3, :cond_15

    iput v2, v1, Lan;->y:I

    return-void

    :cond_d
    iget v0, v1, Lan;->y:I

    const/16 v2, 0x64

    if-ge v0, v2, :cond_e

    iget-object v0, v1, Lai;->P:Laf;

    invoke-virtual {v0, v8}, Laf;->c(I)V

    invoke-virtual {v0, v4}, Laf;->c(I)V

    invoke-virtual {v0, v9}, Laf;->c(I)V

    iput v2, v1, Lan;->y:I

    return-void

    :cond_e
    iget v0, v1, Lan;->y:I

    if-lt v0, v2, :cond_15

    invoke-virtual {v3}, Laf;->aK()Z

    move-result v0

    const/4 v2, -0x1

    if-nez v0, :cond_12

    invoke-virtual {v3}, Laf;->aM()Z

    move-result v0

    if-eqz v0, :cond_f

    goto :goto_8

    :cond_f
    invoke-virtual {v3}, Laf;->aL()I

    move-result v0

    if-ne v0, v8, :cond_11

    iget-object v0, v1, Lai;->P:Laf;

    invoke-virtual {v0}, Laf;->aX()I

    move-result v0

    iget-object v3, v1, Lai;->R:Lh;

    if-eq v0, v2, :cond_10

    goto :goto_7

    :cond_10
    invoke-direct {v1}, Lan;->g()S

    move-result v0

    :goto_7
    invoke-virtual {v3, v0}, Lh;->e(I)V

    return-void

    :cond_11
    iget-object v0, v1, Lai;->R:Lh;

    invoke-direct {v1}, Lan;->g()S

    move-result v2

    invoke-virtual {v0, v2}, Lh;->e(I)V

    goto :goto_b

    :cond_12
    :goto_8
    iget-object v0, v1, Lai;->P:Laf;

    invoke-virtual {v0}, Laf;->aX()I

    move-result v0

    iget-object v3, v1, Lai;->P:Laf;

    invoke-virtual {v3}, Laf;->I()I

    move-result v3

    const/16 v4, 0x63

    if-lt v3, v4, :cond_13

    iget-object v3, v1, Lai;->P:Laf;

    invoke-virtual {v3}, Laf;->aR()Z

    move-result v3

    if-nez v3, :cond_13

    iget-object v0, v1, Lai;->P:Laf;

    iget-object v3, v1, Lai;->P:Laf;

    const/4 v4, 0x6

    iput-byte v4, v3, Laf;->O:B

    iput v4, v0, Laf;->d:I

    iput v4, v1, Lan;->c:I

    const/16 v5, 0x19

    goto :goto_9

    :cond_13
    move v5, v0

    :goto_9
    iget-object v0, v1, Lai;->R:Lh;

    if-eq v5, v2, :cond_14

    if-eqz v5, :cond_14

    goto :goto_a

    :cond_14
    const/16 v5, 0x15

    :goto_a
    invoke-virtual {v0, v5}, Lh;->e(I)V

    :cond_15
    :goto_b
    return-void

    :goto_c
    invoke-virtual {v0, v9}, Lad;->a(Z)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    :cond_16
    return-void

    :catch_1
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0x5 -> :sswitch_7
        0x6 -> :sswitch_7
        0xb -> :sswitch_6
        0x14 -> :sswitch_5
        0x16 -> :sswitch_4
        0x17 -> :sswitch_4
        0x18 -> :sswitch_3
        0x19 -> :sswitch_2
        0x1a -> :sswitch_1
        0x1b -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_7
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final f(I)V
    .locals 14

    iget-object v0, p0, Lai;->P:Laf;

    const/16 v1, 0x9

    const/16 v2, 0xa

    const/4 v3, 0x3

    const/4 v4, 0x7

    const/16 v5, 0x8

    const/16 v6, 0x3c

    const/4 v7, 0x6

    const/4 v8, 0x1

    const/4 v9, 0x0

    packed-switch p1, :pswitch_data_0

    :pswitch_0
    goto/16 :goto_2

    :pswitch_1
    invoke-direct {p0}, Lan;->b()V

    invoke-direct {p0}, Lan;->a()V

    invoke-direct {p0}, Lan;->c()V

    invoke-direct {p0, v3}, Lan;->q(I)V

    iput v9, p0, Lan;->aF:I

    iget-object p1, p0, Lai;->P:Laf;

    iget v0, p0, Lan;->aF:I

    invoke-virtual {p1, v0}, Laf;->e(I)V

    iget-object p1, p0, Lai;->P:Laf;

    sget v0, Lan;->aB:I

    int-to-byte v0, v0

    iput-byte v0, p1, Laf;->O:B

    sget p1, Lan;->aB:I

    iput p1, p0, Lan;->c:I

    iput v8, p0, Lan;->ax:I

    return-void

    :pswitch_2
    sget-object p1, Ln;->o:[I

    iget-object v0, p0, Lai;->P:Laf;

    invoke-virtual {v0}, Laf;->aN()B

    move-result v0

    shl-int/2addr v0, v8

    add-int/2addr v0, v8

    aget p1, p1, v0

    invoke-static {p1}, Laa;->a(I)V

    return-void

    :pswitch_3
    invoke-direct {p0}, Lan;->b()V

    invoke-direct {p0}, Lan;->a()V

    iput-boolean v9, p0, Lan;->az:Z

    invoke-direct {p0}, Lan;->c()V

    iput v9, p0, Lan;->aF:I

    iget-object p1, p0, Lai;->P:Laf;

    iget v0, p0, Lan;->aF:I

    invoke-virtual {p1, v0}, Laf;->e(I)V

    iget-object p1, p0, Lai;->P:Laf;

    iget-object v0, p0, Lai;->P:Laf;

    invoke-virtual {v0}, Laf;->aP()B

    move-result v0

    iput-byte v0, p1, Laf;->O:B

    iget-object p1, p0, Lai;->P:Laf;

    invoke-virtual {p1}, Laf;->aN()B

    move-result p1

    iput p1, p0, Lan;->c:I

    goto/16 :goto_2

    :pswitch_4
    const/16 p1, 0x20

    invoke-static {p1}, Laa;->a(I)V

    return-void

    :pswitch_5
    invoke-direct {p0, v9}, Lan;->a(Z)V

    iget-object p1, p0, Lai;->P:Laf;

    invoke-virtual {p1}, Laf;->ad()I

    move-result p1

    const/4 v4, 0x2

    if-ne p1, v4, :cond_0

    invoke-static {}, Laf;->H()B

    move-result p1

    iput-byte p1, p0, Lan;->E:B

    iget-object p1, p0, Lai;->P:Laf;

    iget-byte v0, p0, Lan;->E:B

    invoke-virtual {p1, v0}, Laf;->N(I)V

    iget p1, p0, Lan;->c:I

    invoke-direct {p0, p1, v3}, Lan;->e(II)V

    invoke-direct {p0}, Lan;->d()V

    return-void

    :cond_0
    iget-object p1, p0, Lai;->P:Laf;

    invoke-virtual {p1}, Laf;->ae()[B

    move-result-object p1

    invoke-virtual {v0, p1}, Laf;->a([B)V

    iget-object v0, p0, Lan;->K:Ljavax/microedition/m3g/Node;

    invoke-static {v0}, Laf;->a(Ljavax/microedition/m3g/Node;)Ljavax/microedition/m3g/Node;

    iget-object v0, p0, Lan;->M:Ljavax/microedition/m3g/World;

    iget-object v3, p0, Lan;->K:Ljavax/microedition/m3g/Node;

    invoke-static {v3}, Laf;->a(Ljavax/microedition/m3g/Node;)Ljavax/microedition/m3g/Node;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljavax/microedition/m3g/Group;->addChild(Ljavax/microedition/m3g/Node;)V

    array-length v0, p1

    new-array v0, v0, [[Ljavax/microedition/m3g/Node;

    iput-object v0, p0, Lan;->I:[[Ljavax/microedition/m3g/Node;

    iget-object v0, p0, Lai;->P:Laf;

    invoke-virtual {v0}, Laf;->c()Lag;

    move-result-object v3

    const/4 v6, 0x0

    :goto_0
    array-length v10, p1

    const/4 v11, 0x5

    if-ge v6, v10, :cond_4

    aget-byte v10, p1, v6

    iget-object v12, p0, Lan;->aI:[[Ljavax/microedition/m3g/Node;

    aget-object v12, v12, v10

    invoke-virtual {v0, v10}, Laf;->u(I)S

    move-result v13

    invoke-virtual {v3, v13}, Lag;->f(I)Ljavax/microedition/m3g/Image2D;

    move-result-object v13

    aget-object v11, v12, v11

    invoke-static {v11, v13}, Laf;->a(Ljavax/microedition/m3g/Node;Ljavax/microedition/m3g/Image2D;)V

    const/16 v11, 0xb

    aget-object v11, v12, v11

    invoke-static {v11, v13}, Laf;->a(Ljavax/microedition/m3g/Node;Ljavax/microedition/m3g/Image2D;)V

    aget-object v11, v12, v5

    invoke-static {v11, v13}, Laf;->a(Ljavax/microedition/m3g/Node;Ljavax/microedition/m3g/Image2D;)V

    aget-object v11, v12, v2

    invoke-static {v11, v13}, Laf;->a(Ljavax/microedition/m3g/Node;Ljavax/microedition/m3g/Image2D;)V

    aget-object v11, v12, v1

    invoke-static {v11, v13}, Laf;->a(Ljavax/microedition/m3g/Node;Ljavax/microedition/m3g/Image2D;)V

    iget-object v11, p0, Lan;->aJ:[Z

    aput-boolean v9, v11, v10

    iget-object v11, p0, Lan;->aK:[Z

    aput-boolean v9, v11, v10

    iget-object v10, p0, Lan;->I:[[Ljavax/microedition/m3g/Node;

    aput-object v12, v10, v6

    aget-object v10, v12, v9

    const/high16 v11, 0x40000

    mul-int v11, v11, v6

    const/high16 v13, -0x20000

    sub-int/2addr v13, v11

    invoke-static {v10, v13, v9, v9}, Laf;->b(Ljavax/microedition/m3g/Transformable;III)V

    iget-object v10, p0, Lan;->I:[[Ljavax/microedition/m3g/Node;

    if-eqz v10, :cond_1

    iget-object v10, p0, Lan;->I:[[Ljavax/microedition/m3g/Node;

    aget-object v10, v10, v6

    aget-object v10, v10, v9

    if-eqz v10, :cond_1

    iget-object v10, p0, Lan;->M:Ljavax/microedition/m3g/World;

    iget-object v11, p0, Lan;->I:[[Ljavax/microedition/m3g/Node;

    aget-object v11, v11, v6

    aget-object v11, v11, v9

    invoke-virtual {v10, v11}, Ljavax/microedition/m3g/Group;->removeChild(Ljavax/microedition/m3g/Node;)V

    :cond_1
    aget-object v10, v12, v9

    invoke-static {v10}, Laf;->a(Ljavax/microedition/m3g/Node;)Ljavax/microedition/m3g/Node;

    iget-object v10, p0, Lan;->M:Ljavax/microedition/m3g/World;

    aget-object v11, v12, v9

    invoke-virtual {v10, v11}, Ljavax/microedition/m3g/Group;->addChild(Ljavax/microedition/m3g/Node;)V

    aget-object v10, v12, v8

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-virtual {v10, v11, v11, v11}, Ljavax/microedition/m3g/Transformable;->setScale(FFF)V

    iget-object v10, p0, Lan;->I:[[Ljavax/microedition/m3g/Node;

    aget-object v10, v10, v6

    aget-object v10, v10, v7

    if-eqz v10, :cond_2

    iget-object v10, p0, Lan;->I:[[Ljavax/microedition/m3g/Node;

    aget-object v10, v10, v6

    aget-object v10, v10, v7

    invoke-virtual {v10, v8}, Ljavax/microedition/m3g/Node;->setRenderingEnable(Z)V

    :cond_2
    iget-object v10, p0, Lan;->I:[[Ljavax/microedition/m3g/Node;

    aget-object v10, v10, v6

    const/16 v11, 0x1b

    aget-object v10, v10, v11

    if-eqz v10, :cond_3

    iget-object v10, p0, Lan;->I:[[Ljavax/microedition/m3g/Node;

    aget-object v10, v10, v6

    aget-object v10, v10, v11

    invoke-virtual {v10, v9}, Ljavax/microedition/m3g/Node;->setRenderingEnable(Z)V

    :cond_3
    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_0

    :cond_4
    array-length v0, p1

    sub-int/2addr v0, v8

    int-to-byte v0, v0

    invoke-direct {p0, p1, v0}, Lan;->b([BB)V

    iget-object p1, p0, Lai;->P:Laf;

    iget p1, p1, Laf;->N:I

    if-ne p1, v4, :cond_5

    invoke-direct {p0, v11}, Lan;->r(I)V

    return-void

    :cond_5
    const/4 p1, 0x4

    invoke-direct {p0, p1}, Lan;->r(I)V

    return-void

    :pswitch_6
    iget-object p1, p0, Lai;->P:Laf;

    invoke-virtual {p1, v8}, Laf;->e(Z)V

    return-void

    :pswitch_7
    invoke-static {}, Laf;->aV()V

    return-void

    :pswitch_8
    iput v9, p0, Lan;->aX:I

    iput v9, p0, Lan;->aW:I

    invoke-direct {p0, v8}, Lan;->a(Z)V

    iput v9, p0, Lan;->aF:I

    iget-object v1, p0, Lai;->P:Laf;

    iget v2, p0, Lan;->aF:I

    invoke-virtual {v1, v2}, Laf;->e(I)V

    new-array v1, v4, [B

    const/4 v2, 0x0

    :goto_1
    if-gt v2, v7, :cond_6

    int-to-byte v3, v2

    aput-byte v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_6
    invoke-virtual {v0, v1}, Laf;->a([B)V

    invoke-direct {p0, v1, v9}, Lan;->a([BB)V

    iget-object v0, p0, Lai;->R:Lh;

    iget-object v1, p0, Lai;->R:Lh;

    invoke-virtual {v1, p1}, Lh;->i(I)I

    move-result p1

    invoke-virtual {v0, p1, v9}, Lh;->b(II)V

    return-void

    :pswitch_9
    iget-object p1, p0, Lai;->R:Lh;

    iget p1, p1, Lh;->e:I

    if-eq p1, v4, :cond_7

    iget-object p1, p0, Lai;->R:Lh;

    iget p1, p1, Lh;->e:I

    if-ne p1, v1, :cond_8

    :cond_7
    iget-object p1, p0, Lai;->R:Lh;

    iget-object v0, p0, Lai;->R:Lh;

    invoke-virtual {v0, v2}, Lh;->i(I)I

    move-result v0

    invoke-virtual {p1, v0, v9}, Lh;->b(II)V

    return-void

    :pswitch_a
    iput v9, p0, Lan;->aF:I

    iget-object p1, p0, Lai;->P:Laf;

    iget v0, p0, Lan;->aF:I

    invoke-virtual {p1, v0}, Laf;->e(I)V

    return-void

    :pswitch_b
    sput v6, Lan;->ae:I

    invoke-virtual {v0}, Laf;->t()V

    return-void

    :pswitch_c
    sput v6, Lan;->ae:I

    invoke-virtual {v0, v5}, Laf;->g(I)V

    :cond_8
    :goto_2
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x5
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_0
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_0
        :pswitch_7
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_6
        :pswitch_0
        :pswitch_0
        :pswitch_5
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public final g(I)V
    .locals 0

    return-void
.end method

.method public final h(I)V
    .locals 3

    iget-object v0, p0, Lai;->R:Lh;

    iget v0, v0, Lh;->g:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget-object v0, p0, Lai;->R:Lh;

    invoke-direct {p0}, Lan;->g()S

    move-result v1

    invoke-virtual {v0, v1}, Lh;->e(I)V

    iget-object v0, p0, Lai;->P:Laf;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Laf;->a(Z)V

    iget-object v0, p0, Lai;->P:Laf;

    iput-boolean v1, v0, Laf;->c:Z

    :goto_0
    iget-object v0, p0, Lai;->R:Lh;

    iget v0, v0, Lh;->g:I

    const/4 v1, 0x0

    sparse-switch v0, :sswitch_data_0

    goto :goto_1

    :sswitch_0
    invoke-direct {p0}, Lan;->e()Z

    iget-object v0, p0, Lai;->P:Laf;

    invoke-virtual {v0}, Laf;->I()I

    move-result v0

    const/16 v2, 0x63

    if-lt v0, v2, :cond_0

    iget-object v0, p0, Lai;->P:Laf;

    invoke-virtual {v0}, Laf;->aR()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lai;->P:Laf;

    invoke-virtual {v0}, Laf;->aS()V

    iget-object v0, p0, Lan;->am:Lf;

    const/16 v2, 0xd

    invoke-virtual {v0, v2, v1}, Lf;->a(II)V

    goto :goto_1

    :sswitch_1
    invoke-direct {p0}, Lan;->e()Z

    :cond_0
    :goto_1
    :sswitch_2
    iget-object v0, p0, Lai;->R:Lh;

    invoke-virtual {v0, p1}, Lh;->i(I)I

    move-result p1

    const/4 v0, -0x1

    if-eq p1, v0, :cond_1

    invoke-direct {p0, v1}, Lan;->b(Z)V

    :cond_1
    return-void

    :pswitch_data_0
    .packed-switch 0x13
        :pswitch_0
    .end packed-switch

    :sswitch_data_0
    .sparse-switch
        0x15 -> :sswitch_1
        0x19 -> :sswitch_0
        0x1b -> :sswitch_2
    .end sparse-switch
.end method

.method public final i(I)I
    .locals 0

    const/4 p1, -0x2

    return p1
.end method

.method public final j(I)I
    .locals 1

    iget-object v0, p0, Lai;->R:Lh;

    invoke-virtual {v0}, Lh;->d()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, -0x5

    return p1

    :cond_0
    sparse-switch p1, :sswitch_data_0

    const/4 p1, -0x3

    return p1

    :sswitch_0
    const/4 p1, -0x1

    return p1

    nop

    :sswitch_data_0
    .sparse-switch
        0x2 -> :sswitch_0
        0x3 -> :sswitch_0
        0x4 -> :sswitch_0
        0x2e -> :sswitch_0
        0x2f -> :sswitch_0
    .end sparse-switch
.end method

.method public final j()V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lan;->y:I

    return-void
.end method

.method public final k(I)Le;
    .locals 1

    iget-object v0, p0, Lai;->Q:Lm;

    invoke-interface {v0}, Lm;->b()Le;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lan;->a(ILe;)Le;

    move-result-object p1

    return-object p1
.end method

.method public final k()V
    .locals 1

    iget-object v0, p0, Lai;->P:Laf;

    invoke-virtual {v0}, Laf;->z()V

    return-void
.end method

.method public final l(I)I
    .locals 0

    return p1
.end method

.method public final l()V
    .locals 3

    iget-object v0, p0, Lai;->R:Lh;

    iget v0, v0, Lh;->g:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    const/4 v1, 0x0

    iput v1, p0, Lan;->y:I

    :goto_0
    const-wide/16 v1, 0x1f4

    :try_start_0
    invoke-static {v1, v2}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v1

    :goto_1
    const/16 v1, 0x13

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lai;->P:Laf;

    iget v1, p0, Lan;->aF:I

    invoke-virtual {v0, v1}, Laf;->e(I)V

    :cond_0
    return-void

    :pswitch_data_0
    .packed-switch 0x5
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public final m(I)I
    .locals 0

    return p1
.end method

.method public final m()V
    .locals 4

    iget-object v0, p0, Lai;->P:Laf;

    invoke-virtual {v0}, Laf;->c()Lag;

    move-result-object v1

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Lag;->i(I)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lag;->i(I)V

    const/4 v2, 0x5

    invoke-virtual {v1, v2}, Lag;->i(I)V

    const-wide/16 v1, 0x2

    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, Laf;->a(JI)V

    invoke-virtual {v0, v3}, Laf;->b(Z)V

    return-void
.end method

.method public final n(I)I
    .locals 1

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget-object p1, p0, Lai;->P:Laf;

    invoke-virtual {p1}, Laf;->I()I

    move-result p1

    iget-object v0, p0, Lai;->P:Laf;

    invoke-virtual {v0}, Laf;->aN()B

    move-result v0

    invoke-static {v0}, Laf;->az(I)B

    move-result v0

    if-ge p1, v0, :cond_0

    const/4 p1, -0x1

    return p1

    :cond_0
    :goto_0
    const/4 p1, 0x0

    return p1

    :pswitch_data_0
    .packed-switch 0x4
        :pswitch_0
    .end packed-switch
.end method

.method public final o(I)Z
    .locals 1

    iget-object v0, p0, Lai;->P:Laf;

    packed-switch p1, :pswitch_data_0

    const/4 p1, 0x1

    return p1

    :pswitch_0
    invoke-virtual {v0}, Laf;->a()Z

    move-result p1

    return p1

    :pswitch_data_0
    .packed-switch 0x3
        :pswitch_0
    .end packed-switch
.end method
