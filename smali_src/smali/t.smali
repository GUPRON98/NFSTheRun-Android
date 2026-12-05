.class public final Lt;
.super Ljava/lang/Object;


# instance fields
.field private a:I

.field private b:I

.field private c:I

.field private d:I

.field private e:Ljavax/microedition/m3g/World;

.field private f:Ljavax/microedition/m3g/Image2D;

.field private g:Ljavax/microedition/m3g/CompositingMode;

.field private final h:[B


# direct methods
.method public constructor <init>()V
    .locals 3

    new-instance v0, Ljavax/microedition/m3g/Image2D;

    const/16 v1, 0x64

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2, v2}, Ljavax/microedition/m3g/Image2D;-><init>(III)V

    invoke-direct {p0, v0}, Lt;-><init>(Ljavax/microedition/m3g/Image2D;)V

    return-void
.end method

.method private constructor <init>(Ljavax/microedition/m3g/Image2D;)V
    .locals 1

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-direct {p0, p1, v0}, Lt;-><init>(Ljavax/microedition/m3g/Image2D;F)V

    return-void
.end method

.method private constructor <init>(Ljavax/microedition/m3g/Image2D;F)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p2, 0x1

    iput p2, p0, Lt;->c:I

    iput p2, p0, Lt;->d:I

    const/4 v0, 0x4

    new-array v0, v0, [B

    iput-object v0, p0, Lt;->h:[B

    new-instance v0, Ljavax/microedition/m3g/Appearance;

    invoke-direct {v0}, Ljavax/microedition/m3g/Appearance;-><init>()V

    new-instance v1, Ljavax/microedition/m3g/CompositingMode;

    invoke-direct {v1}, Ljavax/microedition/m3g/CompositingMode;-><init>()V

    iput-object v1, p0, Lt;->g:Ljavax/microedition/m3g/CompositingMode;

    iget-object v1, p0, Lt;->g:Ljavax/microedition/m3g/CompositingMode;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljavax/microedition/m3g/CompositingMode;->setDepthTestEnable(Z)V

    iget-object v1, p0, Lt;->g:Ljavax/microedition/m3g/CompositingMode;

    invoke-virtual {v1, v2}, Ljavax/microedition/m3g/CompositingMode;->setDepthWriteEnable(Z)V

    iget-object v1, p0, Lt;->g:Ljavax/microedition/m3g/CompositingMode;

    invoke-virtual {v0, v1}, Ljavax/microedition/m3g/Appearance;->setCompositingMode(Ljavax/microedition/m3g/CompositingMode;)V

    iput-object p1, p0, Lt;->f:Ljavax/microedition/m3g/Image2D;

    new-instance p1, Ljavax/microedition/m3g/Sprite3D;

    iget-object v1, p0, Lt;->f:Ljavax/microedition/m3g/Image2D;

    invoke-direct {p1, p2, v1, v0}, Ljavax/microedition/m3g/Sprite3D;-><init>(ZLjavax/microedition/m3g/Image2D;Ljavax/microedition/m3g/Appearance;)V

    const/high16 p2, 0x42c80000    # 100.0f

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p1, p2, p2, v0}, Ljavax/microedition/m3g/Transformable;->setScale(FFF)V

    invoke-virtual {p1, v0}, Ljavax/microedition/m3g/Node;->setAlphaFactor(F)V

    new-instance p2, Ljavax/microedition/m3g/World;

    invoke-direct {p2}, Ljavax/microedition/m3g/World;-><init>()V

    iput-object p2, p0, Lt;->e:Ljavax/microedition/m3g/World;

    new-instance p2, Ljavax/microedition/m3g/Camera;

    invoke-direct {p2}, Ljavax/microedition/m3g/Camera;-><init>()V

    iget-object v1, p0, Lt;->e:Ljavax/microedition/m3g/World;

    invoke-virtual {v1, p2}, Ljavax/microedition/m3g/Group;->addChild(Ljavax/microedition/m3g/Node;)V

    iget-object v1, p0, Lt;->e:Ljavax/microedition/m3g/World;

    invoke-virtual {v1, p2}, Ljavax/microedition/m3g/World;->setActiveCamera(Ljavax/microedition/m3g/Camera;)V

    new-instance v1, Ljavax/microedition/m3g/Background;

    invoke-direct {v1}, Ljavax/microedition/m3g/Background;-><init>()V

    invoke-virtual {v1, v2}, Ljavax/microedition/m3g/Background;->setColorClearEnable(Z)V

    invoke-virtual {v1, v2}, Ljavax/microedition/m3g/Background;->setDepthClearEnable(Z)V

    iget-object v2, p0, Lt;->e:Ljavax/microedition/m3g/World;

    invoke-virtual {v2, v1}, Ljavax/microedition/m3g/World;->setBackground(Ljavax/microedition/m3g/Background;)V

    iget-object v1, p0, Lt;->e:Ljavax/microedition/m3g/World;

    invoke-virtual {v1, p1}, Ljavax/microedition/m3g/Group;->addChild(Ljavax/microedition/m3g/Node;)V

    const/high16 p1, 0x42b40000    # 90.0f

    const/high16 v1, -0x40800000    # -1.0f

    invoke-virtual {p2, p1, v0, v1, v0}, Ljavax/microedition/m3g/Camera;->setParallel(FFFF)V

    return-void
.end method


# virtual methods
.method public final a(I)V
    .locals 8

    iget-object v0, p0, Lt;->h:[B

    shr-int/lit8 v1, p1, 0x10

    int-to-byte v1, v1

    const/4 v2, 0x0

    aput-byte v1, v0, v2

    iget-object v0, p0, Lt;->h:[B

    shr-int/lit8 v1, p1, 0x8

    int-to-byte v1, v1

    const/4 v2, 0x1

    aput-byte v1, v0, v2

    iget-object v0, p0, Lt;->h:[B

    const/4 v1, 0x2

    int-to-byte v2, p1

    aput-byte v2, v0, v1

    iget-object v0, p0, Lt;->h:[B

    shr-int/lit8 p1, p1, 0x18

    const/4 v1, 0x3

    aput-byte p1, v0, v1

    iget-object v2, p0, Lt;->f:Ljavax/microedition/m3g/Image2D;

    const/4 v6, 0x1

    iget-object v7, p0, Lt;->h:[B

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x1

    invoke-virtual/range {v2 .. v7}, Ljavax/microedition/m3g/Image2D;->set(IIII[B)V

    return-void
.end method

.method public final a(II)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lt;->a:I

    iput v0, p0, Lt;->b:I

    iput p1, p0, Lt;->c:I

    iput p2, p0, Lt;->d:I

    return-void
.end method

.method public final a(Ljavax/microedition/lcdui/Graphics;)V
    .locals 3

    invoke-static {}, Ljavax/microedition/m3g/Graphics3D;->getInstance()Ljavax/microedition/m3g/Graphics3D;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljavax/microedition/m3g/Graphics3D;->bindTarget(Ljava/lang/Object;)V

    iget p1, p0, Lt;->c:I

    iget v1, p0, Lt;->d:I

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v2, p1, v1}, Ljavax/microedition/m3g/Graphics3D;->setViewport(IIII)V

    iget-object p1, p0, Lt;->e:Ljavax/microedition/m3g/World;

    invoke-virtual {v0, p1}, Ljavax/microedition/m3g/Graphics3D;->render(Ljavax/microedition/m3g/World;)V

    invoke-virtual {v0}, Ljavax/microedition/m3g/Graphics3D;->releaseTarget()V

    return-void
.end method

.method public final b(I)V
    .locals 1

    iget-object v0, p0, Lt;->g:Ljavax/microedition/m3g/CompositingMode;

    invoke-virtual {v0, p1}, Ljavax/microedition/m3g/CompositingMode;->setBlending(I)V

    return-void
.end method
