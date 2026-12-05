.class public final Lah;
.super Ljava/lang/Object;

# interfaces
.implements Ll;


# static fields
.field private static a:[B

.field private static b:[[S

.field private static c:[[Ljavax/microedition/lcdui/Image;

.field private static d:[[S

.field private static e:[[S

.field private static g:[[S


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/4 v0, 0x2

    new-array v0, v0, [I

    const/4 v1, 0x1

    const/4 v2, 0x6

    aput v2, v0, v1

    const/4 v2, 0x0

    aput v1, v0, v2

    const-class v1, Ljavax/microedition/lcdui/Image;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[Ljavax/microedition/lcdui/Image;

    sput-object v0, Lah;->c:[[Ljavax/microedition/lcdui/Image;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final a(I)I
    .locals 1

    and-int/lit16 p0, p0, -0x4001

    sget-object v0, Lah;->d:[[S

    aget-object p0, v0, p0

    array-length p0, p0

    return p0
.end method

.method public static final a(Ljavax/microedition/lcdui/Graphics;I)V
    .locals 3

    mul-int/lit8 p1, p1, 0x3

    sget-object v0, Lah;->a:[B

    aget-byte v1, v0, p1

    and-int/lit16 v1, v1, 0xff

    add-int/lit8 v2, p1, 0x1

    aget-byte v2, v0, v2

    and-int/lit16 v2, v2, 0xff

    add-int/lit8 p1, p1, 0x2

    aget-byte p1, v0, p1

    and-int/lit16 p1, p1, 0xff

    invoke-virtual {p0, v1, v2, p1}, Ljavax/microedition/lcdui/Graphics;->setColor(III)V

    return-void
.end method

.method public static final a(Ljavax/microedition/lcdui/Graphics;IIII)V
    .locals 26

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    if-gez v1, :cond_0

    return-void

    :cond_0
    and-int/lit16 v3, v1, 0x4000

    const/4 v10, 0x7

    const/16 v11, 0xb

    const v12, 0xffff

    const/4 v13, 0x0

    const/4 v14, 0x4

    const/4 v15, 0x3

    const/4 v7, 0x2

    const/16 v16, 0x1

    if-eqz v3, :cond_7

    and-int/lit16 v1, v1, -0x4001

    sget-object v3, Lah;->c:[[Ljavax/microedition/lcdui/Image;

    aget-object v17, v3, v13

    sget-object v18, Lah;->b:[[S

    sget-object v3, Lah;->g:[[S

    aget-object v19, v3, v1

    sget-object v3, Lah;->e:[[S

    aget-object v3, v3, v1

    aget-short v3, v3, v2

    invoke-static {v1, v2}, Lah;->e(II)I

    move-result v8

    move v9, v3

    :goto_0
    if-ge v9, v8, :cond_6

    aget-short v1, v19, v9

    if-eqz v1, :cond_4

    if-ne v1, v11, :cond_1

    goto/16 :goto_3

    :cond_1
    if-eq v1, v7, :cond_2

    if-eq v1, v10, :cond_2

    aget-short v2, v19, v9

    packed-switch v2, :pswitch_data_0

    :pswitch_0
    goto/16 :goto_1

    :pswitch_1
    add-int/lit8 v2, v9, 0x1

    aget-short v2, v19, v2

    invoke-static {v0, v2}, Lah;->a(Ljavax/microedition/lcdui/Graphics;I)V

    goto/16 :goto_1

    :pswitch_2
    add-int/lit8 v2, v9, 0x1

    aget-short v2, v19, v2

    sub-int v2, p3, v2

    add-int/lit8 v3, v9, 0x2

    aget-short v3, v19, v3

    add-int v3, p4, v3

    add-int/lit8 v4, v9, 0x3

    aget-short v4, v19, v4

    sub-int v4, p3, v4

    add-int/lit8 v5, v9, 0x4

    aget-short v5, v19, v5

    add-int v5, p4, v5

    invoke-virtual {v0, v2, v3, v4, v5}, Ljavax/microedition/lcdui/Graphics;->drawLine(IIII)V

    goto :goto_1

    :pswitch_3
    add-int/lit8 v3, v9, 0x3

    aget-short v3, v19, v3

    add-int/lit8 v4, v9, 0x4

    aget-short v4, v19, v4

    add-int/lit8 v5, v9, 0x1

    aget-short v5, v19, v5

    add-int/2addr v5, v3

    sub-int v5, p3, v5

    add-int/lit8 v6, v9, 0x2

    aget-short v6, v19, v6

    add-int v6, p4, v6

    packed-switch v2, :pswitch_data_1

    goto :goto_1

    :pswitch_4
    move v2, v1

    move v1, v5

    const/4 v5, 0x0

    move/from16 v20, v2

    move v2, v6

    const/16 v6, 0x168

    invoke-virtual/range {v0 .. v6}, Ljavax/microedition/lcdui/Graphics;->fillArc(IIIIII)V

    move-object/from16 v0, p0

    goto :goto_2

    :pswitch_5
    move/from16 v20, v1

    move v1, v5

    move v2, v6

    add-int/lit8 v3, v3, -0x1

    add-int/lit8 v4, v4, -0x1

    const/4 v5, 0x0

    const/16 v6, 0x168

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v6}, Ljavax/microedition/lcdui/Graphics;->drawArc(IIIIII)V

    goto :goto_2

    :pswitch_6
    move/from16 v20, v1

    move v1, v5

    move v2, v6

    invoke-virtual {v0, v1, v2, v3, v4}, Ljavax/microedition/lcdui/Graphics;->fillRect(IIII)V

    goto :goto_2

    :pswitch_7
    move/from16 v20, v1

    move v1, v5

    move v2, v6

    add-int/lit8 v3, v3, -0x1

    add-int/lit8 v4, v4, -0x1

    invoke-virtual {v0, v1, v2, v3, v4}, Ljavax/microedition/lcdui/Graphics;->drawRect(IIII)V

    goto :goto_2

    :cond_2
    :goto_1
    move/from16 v20, v1

    :cond_3
    :goto_2
    move/from16 v22, v8

    move/from16 v23, v9

    const/4 v12, 0x2

    const v24, 0xffff

    goto :goto_5

    :cond_4
    :goto_3
    move/from16 v20, v1

    add-int/lit8 v1, v9, 0x3

    aget-short v1, v19, v1

    aget-object v1, v18, v1

    aget-short v2, v1, v13

    and-int/2addr v2, v12

    aget-object v2, v17, v2

    if-eqz v2, :cond_3

    add-int/lit8 v3, v9, 0x1

    aget-short v3, v19, v3

    sub-int v3, p3, v3

    aget-short v4, v1, v15

    sub-int/2addr v3, v4

    add-int/lit8 v4, v9, 0x2

    aget-short v4, v19, v4

    add-int v4, p4, v4

    if-nez v20, :cond_5

    const/4 v6, 0x2

    goto :goto_4

    :cond_5
    const/4 v6, 0x0

    :goto_4
    move-object v5, v1

    move-object v1, v2

    aget-short v2, v5, v16

    move v7, v3

    const/16 v21, 0x2

    aget-short v3, v5, v21

    move/from16 v22, v8

    move v8, v4

    aget-short v4, v5, v15

    aget-short v5, v5, v14

    move/from16 v23, v9

    const/16 v9, 0x14

    const/4 v12, 0x2

    const v24, 0xffff

    invoke-virtual/range {v0 .. v9}, Ljavax/microedition/lcdui/Graphics;->drawRegion(Ljavax/microedition/lcdui/Image;IIIIIIII)V

    :goto_5
    invoke-static/range {v20 .. v20}, Lah;->b(I)I

    move-result v0

    add-int v9, v23, v0

    move/from16 v8, v22

    const/4 v7, 0x2

    const v12, 0xffff

    move-object/from16 v0, p0

    goto/16 :goto_0

    :cond_6
    return-void

    :cond_7
    const/4 v12, 0x2

    const v24, 0xffff

    sget-object v0, Lah;->c:[[Ljavax/microedition/lcdui/Image;

    aget-object v17, v0, v13

    sget-object v18, Lah;->b:[[S

    sget-object v0, Lah;->g:[[S

    aget-object v19, v0, v1

    sget-object v0, Lah;->e:[[S

    aget-object v0, v0, v1

    aget-short v0, v0, v2

    invoke-static/range {p1 .. p2}, Lah;->e(II)I

    move-result v7

    move v8, v0

    :goto_6
    if-ge v8, v7, :cond_d

    aget-short v9, v19, v8

    if-eqz v9, :cond_b

    if-ne v9, v11, :cond_8

    goto/16 :goto_9

    :cond_8
    if-eq v9, v12, :cond_9

    if-eq v9, v10, :cond_9

    aget-short v0, v19, v8

    packed-switch v0, :pswitch_data_2

    :pswitch_8
    goto/16 :goto_7

    :pswitch_9
    add-int/lit8 v0, v8, 0x1

    aget-short v0, v19, v0

    add-int v0, p3, v0

    add-int/lit8 v1, v8, 0x2

    aget-short v1, v19, v1

    add-int v1, p4, v1

    add-int/lit8 v2, v8, 0x3

    aget-short v2, v19, v2

    add-int v2, p3, v2

    add-int/lit8 v3, v8, 0x4

    aget-short v3, v19, v3

    add-int v3, p4, v3

    add-int/lit8 v4, v8, 0x5

    aget-short v4, v19, v4

    sub-int v5, v0, v2

    sub-int v6, v1, v3

    mul-int v20, v5, v5

    mul-int v21, v6, v6

    add-int v20, v20, v21

    invoke-static/range {v20 .. v20}, Lam;->i(I)I

    move-result v20

    shr-int/lit8 v20, v20, 0x8

    shl-int/lit8 v5, v5, 0x10

    div-int v5, v5, v20

    shl-int/lit8 v6, v6, 0x10

    div-int v6, v6, v20

    neg-int v6, v6

    shr-int/lit8 v4, v4, 0x1

    neg-int v10, v4

    mul-int v21, v10, v6

    shr-int/lit8 v21, v21, 0x10

    move/from16 v22, v1

    add-int v1, v0, v21

    mul-int v6, v6, v4

    shr-int/lit8 v6, v6, 0x10

    move/from16 v23, v3

    add-int v3, v0, v6

    add-int v21, v2, v21

    add-int/2addr v6, v2

    mul-int v10, v10, v5

    shr-int/lit8 v10, v10, 0x10

    move/from16 v25, v2

    add-int v2, v22, v10

    mul-int v4, v4, v5

    shr-int/lit8 v4, v4, 0x10

    move v5, v4

    add-int v4, v22, v5

    add-int v10, v23, v10

    add-int v5, v23, v5

    move v11, v6

    move v6, v5

    move v5, v11

    move v11, v0

    move/from16 v12, v22

    move/from16 v14, v23

    move/from16 v13, v25

    const/16 v22, 0x2

    const/16 v23, 0x0

    const/16 v25, 0x4

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v6}, Ljavax/microedition/lcdui/Graphics;->fillTriangle(IIIIII)V

    invoke-virtual {v0, v11, v12, v13, v14}, Ljavax/microedition/lcdui/Graphics;->drawLine(IIII)V

    move v4, v10

    move/from16 v3, v21

    invoke-virtual/range {v0 .. v6}, Ljavax/microedition/lcdui/Graphics;->fillTriangle(IIIIII)V

    move-object v1, v0

    goto/16 :goto_8

    :pswitch_a
    const/16 v22, 0x2

    const/16 v23, 0x0

    const/16 v25, 0x4

    move-object/from16 v1, p0

    add-int/lit8 v0, v8, 0x1

    aget-short v0, v19, v0

    invoke-static {v1, v0}, Lah;->a(Ljavax/microedition/lcdui/Graphics;I)V

    goto/16 :goto_8

    :pswitch_b
    const/16 v22, 0x2

    const/16 v23, 0x0

    const/16 v25, 0x4

    move-object/from16 v1, p0

    add-int/lit8 v0, v8, 0x1

    aget-short v0, v19, v0

    add-int v0, p3, v0

    add-int/lit8 v2, v8, 0x2

    aget-short v2, v19, v2

    add-int v2, p4, v2

    add-int/lit8 v3, v8, 0x3

    aget-short v3, v19, v3

    add-int v3, p3, v3

    add-int/lit8 v4, v8, 0x4

    aget-short v4, v19, v4

    add-int v4, p4, v4

    invoke-virtual {v1, v0, v2, v3, v4}, Ljavax/microedition/lcdui/Graphics;->drawLine(IIII)V

    goto/16 :goto_8

    :pswitch_c
    const/16 v22, 0x2

    const/16 v23, 0x0

    const/16 v25, 0x4

    move-object/from16 v1, p0

    add-int/lit8 v2, v8, 0x1

    aget-short v2, v19, v2

    add-int v2, p3, v2

    add-int/lit8 v3, v8, 0x2

    aget-short v3, v19, v3

    add-int v3, p4, v3

    add-int/lit8 v4, v8, 0x3

    aget-short v4, v19, v4

    add-int/lit8 v5, v8, 0x4

    aget-short v5, v19, v5

    packed-switch v0, :pswitch_data_3

    move-object v0, v1

    goto :goto_8

    :pswitch_d
    move v1, v2

    move v2, v3

    move v3, v4

    move v4, v5

    const/4 v5, 0x0

    const/16 v6, 0x168

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v6}, Ljavax/microedition/lcdui/Graphics;->fillArc(IIIIII)V

    goto :goto_8

    :pswitch_e
    move v1, v2

    move v2, v3

    move v3, v4

    move v4, v5

    add-int/lit8 v3, v3, -0x1

    add-int/lit8 v4, v4, -0x1

    const/4 v5, 0x0

    const/16 v6, 0x168

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v6}, Ljavax/microedition/lcdui/Graphics;->drawArc(IIIIII)V

    goto :goto_8

    :pswitch_f
    move-object v0, v1

    move v1, v2

    move v2, v3

    move v3, v4

    move v4, v5

    invoke-virtual {v0, v1, v2, v3, v4}, Ljavax/microedition/lcdui/Graphics;->fillRect(IIII)V

    goto :goto_8

    :pswitch_10
    move-object v0, v1

    move v1, v2

    move v2, v3

    move v3, v4

    move v4, v5

    add-int/lit8 v3, v3, -0x1

    add-int/lit8 v5, v4, -0x1

    invoke-virtual {v0, v1, v2, v3, v5}, Ljavax/microedition/lcdui/Graphics;->drawRect(IIII)V

    goto :goto_8

    :cond_9
    :goto_7
    const/16 v22, 0x2

    const/16 v23, 0x0

    const/16 v25, 0x4

    move-object/from16 v0, p0

    :cond_a
    :goto_8
    move v10, v7

    move v11, v8

    move v12, v9

    goto :goto_b

    :cond_b
    :goto_9
    const/16 v22, 0x2

    const/16 v23, 0x0

    const/16 v25, 0x4

    move-object/from16 v0, p0

    add-int/lit8 v1, v8, 0x3

    aget-short v1, v19, v1

    aget-object v1, v18, v1

    aget-short v2, v1, v23

    and-int v2, v2, v24

    aget-object v2, v17, v2

    if-eqz v2, :cond_a

    add-int/lit8 v3, v8, 0x1

    aget-short v3, v19, v3

    add-int v3, p3, v3

    add-int/lit8 v4, v8, 0x2

    aget-short v4, v19, v4

    add-int v4, p4, v4

    if-nez v9, :cond_c

    const/4 v6, 0x0

    goto :goto_a

    :cond_c
    const/4 v6, 0x2

    :goto_a
    move-object v5, v1

    move-object v1, v2

    aget-short v2, v5, v16

    move v10, v7

    move v7, v3

    aget-short v3, v5, v22

    move v11, v8

    move v8, v4

    aget-short v4, v5, v15

    aget-short v5, v5, v25

    move v12, v9

    const/16 v9, 0x14

    invoke-virtual/range {v0 .. v9}, Ljavax/microedition/lcdui/Graphics;->drawRegion(Ljavax/microedition/lcdui/Image;IIIIIIII)V

    :goto_b
    invoke-static {v12}, Lah;->b(I)I

    move-result v0

    add-int v8, v11, v0

    move v7, v10

    const/4 v10, 0x7

    const/16 v11, 0xb

    const/4 v12, 0x2

    const/4 v13, 0x0

    const/4 v14, 0x4

    goto/16 :goto_6

    :cond_d
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_0
        :pswitch_2
        :pswitch_0
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_2
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x3
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x3
        :pswitch_c
        :pswitch_c
        :pswitch_c
        :pswitch_c
        :pswitch_8
        :pswitch_b
        :pswitch_8
        :pswitch_a
        :pswitch_8
        :pswitch_8
        :pswitch_9
    .end packed-switch

    :pswitch_data_3
    .packed-switch 0x3
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
    .end packed-switch
.end method

.method public static final a(II)Z
    .locals 3

    const/4 p1, 0x0

    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x6

    if-ge v0, v1, :cond_0

    sget-object v2, Ll;->f:[S

    aget-short v2, v2, v0

    if-eq p0, v2, :cond_0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    if-ne v1, v0, :cond_1

    return p1

    :cond_1
    sget-object p0, Lah;->c:[[Ljavax/microedition/lcdui/Image;

    aget-object p0, p0, p1

    aget-object p0, p0, v0

    if-nez p0, :cond_2

    return p1

    :cond_2
    sget-object p0, Lah;->c:[[Ljavax/microedition/lcdui/Image;

    aget-object p0, p0, p1

    const/4 p1, 0x0

    aput-object p1, p0, v0

    const/4 p0, 0x1

    return p0
.end method

.method public static final a(Lag;)Z
    .locals 2

    new-instance v0, Ljava/io/DataInputStream;

    const/16 v1, 0x23

    invoke-virtual {p0, v1}, Lag;->c(I)Ljava/io/InputStream;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    sget-object p0, Lq;->a_:[I

    aget p0, p0, v1

    new-array p0, p0, [B

    sput-object p0, Lah;->a:[B

    :try_start_0
    sget-object p0, Lah;->a:[B

    invoke-virtual {v0, p0}, Ljava/io/DataInputStream;->read([B)I

    invoke-virtual {v0}, Ljava/io/DataInputStream;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 p0, 0x1

    return p0

    :catchall_0
    move-exception p0

    const/4 p0, 0x0

    return p0
.end method

.method public static final a(Lag;I)Z
    .locals 3

    const/4 p0, 0x0

    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x6

    if-ge v0, v1, :cond_0

    sget-object v2, Ll;->f:[S

    aget-short v2, v2, v0

    if-eq p1, v2, :cond_0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    if-ne v1, v0, :cond_1

    return p0

    :cond_1
    sget-object v1, Lah;->c:[[Ljavax/microedition/lcdui/Image;

    aget-object v1, v1, p0

    aget-object v2, v1, v0

    if-nez v2, :cond_2

    invoke-static {p1}, Lag;->b(I)Ljavax/microedition/lcdui/Image;

    move-result-object p1

    aput-object p1, v1, v0

    if-nez p1, :cond_2

    return p0

    :cond_2
    const/4 p0, 0x1

    return p0
.end method

.method private static final b(I)I
    .locals 0

    packed-switch p0, :pswitch_data_0

    :pswitch_0
    const/4 p0, 0x0

    return p0

    :pswitch_1
    const/4 p0, 0x2

    return p0

    :pswitch_2
    const/4 p0, 0x6

    return p0

    :pswitch_3
    const/4 p0, 0x3

    return p0

    :pswitch_4
    const/4 p0, 0x5

    return p0

    :pswitch_5
    const/4 p0, 0x4

    return p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_0
        :pswitch_1
        :pswitch_5
        :pswitch_2
        :pswitch_2
    .end packed-switch
.end method

.method public static final b(II)S
    .locals 1

    and-int/lit16 p0, p0, -0x4001

    sget-object v0, Lah;->d:[[S

    aget-object p0, v0, p0

    aget-short p0, p0, p1

    return p0
.end method

.method public static final b(Lag;)Z
    .locals 9

    const/4 v0, 0x2

    const/4 v1, 0x0

    :try_start_0
    new-array v2, v0, [I

    const/4 v3, 0x1

    const/4 v4, 0x5

    aput v4, v2, v3

    const/16 v4, 0xa2

    aput v4, v2, v1

    sget-object v5, Ljava/lang/Short;->TYPE:Ljava/lang/Class;

    invoke-static {v5, v2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [[S

    new-instance v5, Ljava/io/DataInputStream;

    const/16 v6, 0x2e

    invoke-virtual {p0, v6}, Lag;->c(I)Ljava/io/InputStream;

    move-result-object p0

    invoke-direct {v5, p0}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    const/4 p0, 0x0

    :goto_0
    if-ge p0, v4, :cond_0

    aget-object v6, v2, p0

    invoke-virtual {v5}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v7

    int-to-short v7, v7

    aput-short v7, v6, v1

    invoke-virtual {v5}, Ljava/io/DataInputStream;->readShort()S

    move-result v7

    aput-short v7, v6, v3

    invoke-virtual {v5}, Ljava/io/DataInputStream;->readShort()S

    move-result v7

    aput-short v7, v6, v0

    invoke-virtual {v5}, Ljava/io/DataInputStream;->readShort()S

    move-result v7

    const/4 v8, 0x3

    aput-short v7, v6, v8

    invoke-virtual {v5}, Ljava/io/DataInputStream;->readShort()S

    move-result v7

    const/4 v8, 0x4

    aput-short v7, v6, v8

    add-int/lit8 p0, p0, 0x1

    goto :goto_0

    :cond_0
    sput-object v2, Lah;->b:[[S

    invoke-virtual {v5}, Ljava/io/DataInputStream;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v3

    :catchall_0
    move-exception p0

    return v1
.end method

.method public static final c(II)I
    .locals 8

    and-int/lit16 p0, p0, -0x4001

    sget-object p1, Lah;->g:[[S

    aget-object p1, p1, p0

    sget-object v0, Lah;->e:[[S

    aget-object v0, v0, p0

    const/4 v1, 0x0

    aget-short v0, v0, v1

    invoke-static {p0, v1}, Lah;->e(II)I

    move-result p0

    if-ne v0, p0, :cond_0

    return v1

    :cond_0
    const v2, 0x7fffffff

    const/high16 v3, -0x80000000

    :goto_0
    if-ge v0, p0, :cond_4

    aget-short v4, p1, v0

    const/16 v5, 0xa

    if-eq v4, v5, :cond_3

    aget-short v5, p1, v0

    packed-switch v5, :pswitch_data_0

    :pswitch_0
    const/4 v5, 0x0

    goto :goto_1

    :pswitch_1
    add-int/lit8 v5, v0, 0x1

    aget-short v5, p1, v5

    add-int/lit8 v6, v0, 0x3

    aget-short v6, p1, v6

    if-ge v5, v6, :cond_1

    goto :goto_1

    :cond_1
    move v5, v6

    goto :goto_1

    :pswitch_2
    add-int/lit8 v5, v0, 0x1

    aget-short v5, p1, v5

    :goto_1
    aget-short v6, p1, v0

    packed-switch v6, :pswitch_data_1

    :pswitch_3
    const/4 v6, 0x0

    goto :goto_2

    :pswitch_4
    add-int/lit8 v6, v0, 0x3

    aget-short v6, p1, v6

    add-int/lit8 v7, v0, 0x1

    aget-short v7, p1, v7

    sub-int/2addr v6, v7

    goto :goto_2

    :pswitch_5
    add-int/lit8 v6, v0, 0x1

    aget-short v6, p1, v6

    add-int/lit8 v7, v0, 0x3

    aget-short v7, p1, v7

    sub-int/2addr v6, v7

    invoke-static {v6}, Ljava/lang/Math;->abs(I)I

    move-result v6

    goto :goto_2

    :pswitch_6
    add-int/lit8 v6, v0, 0x3

    aget-short v6, p1, v6

    goto :goto_2

    :pswitch_7
    add-int/lit8 v6, v0, 0x3

    aget-short v6, p1, v6

    const v7, 0xffff

    and-int/2addr v6, v7

    sget-object v7, Lah;->b:[[S

    aget-object v6, v7, v6

    const/4 v7, 0x3

    aget-short v6, v6, v7

    :goto_2
    add-int/2addr v6, v5

    if-ge v5, v2, :cond_2

    move v2, v5

    :cond_2
    if-le v6, v3, :cond_3

    move v3, v6

    :cond_3
    invoke-static {v4}, Lah;->b(I)I

    move-result v4

    add-int/2addr v0, v4

    goto :goto_0

    :cond_4
    sub-int/2addr v3, v2

    return v3

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_1
        :pswitch_2
        :pswitch_0
        :pswitch_2
        :pswitch_2
        :pswitch_1
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_7
        :pswitch_6
        :pswitch_6
        :pswitch_6
        :pswitch_6
        :pswitch_6
        :pswitch_6
        :pswitch_3
        :pswitch_5
        :pswitch_3
        :pswitch_3
        :pswitch_7
        :pswitch_4
        :pswitch_5
    .end packed-switch
.end method

.method public static final c(Lag;)Z
    .locals 22

    move-object/from16 v0, p0

    :try_start_0
    new-instance v2, Ljava/io/DataInputStream;

    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Lag;->c(I)Ljava/io/InputStream;

    move-result-object v4

    invoke-direct {v2, v4}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    const/16 v4, 0x5e

    new-array v5, v4, [[S

    new-array v6, v4, [[S

    new-array v7, v4, [[S

    const/4 v8, 0x0

    :goto_0
    if-eq v8, v4, :cond_3

    invoke-virtual {v2}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v9

    const/4 v10, 0x0

    const/4 v11, 0x0

    :goto_1
    if-ge v10, v9, :cond_2

    invoke-virtual {v2}, Ljava/io/DataInputStream;->readShort()S

    invoke-virtual {v2}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v12

    const/4 v13, 0x0

    :goto_2
    if-ge v13, v12, :cond_1

    invoke-virtual {v2}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v14
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    packed-switch v14, :pswitch_data_0

    :pswitch_0
    const/4 v15, 0x0

    goto :goto_3

    :pswitch_1
    const/4 v15, 0x1

    goto :goto_3

    :pswitch_2
    const/16 v15, 0x9

    goto :goto_3

    :pswitch_3
    const/4 v15, 0x4

    goto :goto_3

    :pswitch_4
    const/16 v15, 0x8

    goto :goto_3

    :pswitch_5
    const/4 v15, 0x6

    :goto_3
    const/4 v1, 0x0

    const/16 v16, 0x0

    :goto_4
    if-ge v1, v15, :cond_0

    :try_start_1
    invoke-virtual {v2}, Ljava/io/DataInputStream;->readByte()B

    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    :cond_0
    invoke-static {v14}, Lah;->b(I)I

    move-result v1

    add-int/2addr v11, v1

    add-int/lit8 v13, v13, 0x1

    goto :goto_2

    :cond_1
    const/16 v16, 0x0

    add-int/lit8 v10, v10, 0x1

    goto :goto_1

    :cond_2
    const/16 v16, 0x0

    new-array v1, v9, [S

    aput-object v1, v5, v8

    new-array v1, v9, [S

    aput-object v1, v6, v8

    new-array v1, v11, [S

    aput-object v1, v7, v8

    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    :cond_3
    const/16 v16, 0x0

    sput-object v5, Lah;->d:[[S

    sput-object v6, Lah;->e:[[S

    sput-object v7, Lah;->g:[[S

    invoke-virtual {v2}, Ljava/io/DataInputStream;->close()V

    new-instance v1, Ljava/io/DataInputStream;

    invoke-virtual {v0, v3}, Lag;->c(I)Ljava/io/InputStream;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    const/4 v0, 0x0

    :goto_5
    if-eq v0, v4, :cond_8

    aget-object v2, v7, v0

    aget-object v8, v5, v0

    aget-object v9, v6, v0

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v10

    const/4 v11, 0x0

    const/4 v12, 0x0

    :goto_6
    if-ge v11, v10, :cond_7

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readShort()S

    move-result v13

    aput-short v13, v8, v11

    int-to-short v13, v12

    aput-short v13, v9, v11

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v13

    const/4 v14, 0x0

    :goto_7
    if-ge v14, v13, :cond_6

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v15

    packed-switch v15, :pswitch_data_1

    :pswitch_6
    move/from16 v21, v0

    const/16 v18, 0x1

    goto/16 :goto_8

    :pswitch_7
    add-int/lit8 v17, v12, 0x1

    const/16 v18, 0x1

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v3

    int-to-short v3, v3

    aput-short v3, v2, v17

    :cond_4
    move/from16 v21, v0

    goto/16 :goto_8

    :pswitch_8
    const/16 v18, 0x1

    add-int/lit8 v3, v12, 0x1

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readShort()S

    move-result v17

    aput-short v17, v2, v3

    add-int/lit8 v17, v12, 0x2

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readShort()S

    move-result v19

    aput-short v19, v2, v17

    add-int/lit8 v19, v12, 0x3

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readShort()S

    move-result v20

    aput-short v20, v2, v19

    add-int/lit8 v20, v12, 0x4

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readShort()S

    move-result v21

    aput-short v21, v2, v20

    add-int/lit8 v21, v12, 0x5

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readUnsignedByte()I

    move-result v4

    int-to-short v4, v4

    aput-short v4, v2, v21

    const/16 v4, 0xc

    if-ne v15, v4, :cond_4

    aget-short v4, v2, v3

    move/from16 v21, v0

    aget-short v0, v2, v19

    if-ge v4, v0, :cond_5

    aget-short v0, v2, v3

    aget-short v4, v2, v19

    aput-short v4, v2, v3

    aput-short v0, v2, v19

    aget-short v0, v2, v17

    aget-short v3, v2, v20

    aput-short v3, v2, v17

    aput-short v0, v2, v20

    goto :goto_8

    :pswitch_9
    move/from16 v21, v0

    const/16 v18, 0x1

    add-int/lit8 v0, v12, 0x1

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readShort()S

    move-result v3

    aput-short v3, v2, v0

    add-int/lit8 v0, v12, 0x2

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readShort()S

    move-result v3

    aput-short v3, v2, v0

    goto :goto_8

    :pswitch_a
    move/from16 v21, v0

    const/16 v18, 0x1

    add-int/lit8 v0, v12, 0x1

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readShort()S

    move-result v3

    aput-short v3, v2, v0

    add-int/lit8 v0, v12, 0x2

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readShort()S

    move-result v3

    aput-short v3, v2, v0

    add-int/lit8 v0, v12, 0x3

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readShort()S

    move-result v3

    aput-short v3, v2, v0

    add-int/lit8 v0, v12, 0x4

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readShort()S

    move-result v3

    aput-short v3, v2, v0

    goto :goto_8

    :pswitch_b
    move/from16 v21, v0

    const/16 v18, 0x1

    add-int/lit8 v0, v12, 0x3

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readShort()S

    move-result v3

    aput-short v3, v2, v0

    add-int/lit8 v0, v12, 0x1

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readShort()S

    move-result v3

    aput-short v3, v2, v0

    add-int/lit8 v0, v12, 0x2

    invoke-virtual {v1}, Ljava/io/DataInputStream;->readShort()S

    move-result v3

    aput-short v3, v2, v0

    :cond_5
    :goto_8
    int-to-short v0, v15

    aput-short v0, v2, v12

    invoke-static {v15}, Lah;->b(I)I

    move-result v0

    add-int/2addr v12, v0

    add-int/lit8 v14, v14, 0x1

    move/from16 v0, v21

    const/4 v3, 0x1

    const/16 v4, 0x5e

    goto/16 :goto_7

    :cond_6
    move/from16 v21, v0

    const/16 v18, 0x1

    add-int/lit8 v11, v11, 0x1

    const/4 v3, 0x1

    const/16 v4, 0x5e

    goto/16 :goto_6

    :cond_7
    move/from16 v21, v0

    const/16 v18, 0x1

    add-int/lit8 v0, v21, 0x1

    const/4 v3, 0x1

    const/16 v4, 0x5e

    goto/16 :goto_5

    :cond_8
    const/16 v18, 0x1

    invoke-virtual {v1}, Ljava/io/DataInputStream;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    return v18

    :catch_0
    move-exception v0

    goto :goto_9

    :catch_1
    move-exception v0

    const/16 v16, 0x0

    :goto_9
    return v16

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_0
        :pswitch_1
        :pswitch_5
        :pswitch_2
        :pswitch_2
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_b
        :pswitch_a
        :pswitch_a
        :pswitch_a
        :pswitch_a
        :pswitch_a
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_6
        :pswitch_7
        :pswitch_b
        :pswitch_8
        :pswitch_8
    .end packed-switch
.end method

.method public static final d(II)I
    .locals 8

    and-int/lit16 p0, p0, -0x4001

    sget-object p1, Lah;->g:[[S

    aget-object p1, p1, p0

    sget-object v0, Lah;->e:[[S

    aget-object v0, v0, p0

    const/4 v1, 0x0

    aget-short v0, v0, v1

    invoke-static {p0, v1}, Lah;->e(II)I

    move-result p0

    if-ne v0, p0, :cond_0

    return v1

    :cond_0
    const v2, 0x7fffffff

    const/high16 v3, -0x80000000

    :goto_0
    if-ge v0, p0, :cond_4

    aget-short v4, p1, v0

    const/16 v5, 0xa

    if-eq v4, v5, :cond_3

    aget-short v5, p1, v0

    packed-switch v5, :pswitch_data_0

    :pswitch_0
    const/4 v5, 0x0

    goto :goto_1

    :pswitch_1
    add-int/lit8 v5, v0, 0x2

    aget-short v5, p1, v5

    add-int/lit8 v6, v0, 0x4

    aget-short v6, p1, v6

    if-ge v5, v6, :cond_1

    goto :goto_1

    :cond_1
    move v5, v6

    goto :goto_1

    :pswitch_2
    add-int/lit8 v5, v0, 0x2

    aget-short v5, p1, v5

    :goto_1
    aget-short v6, p1, v0

    packed-switch v6, :pswitch_data_1

    :pswitch_3
    const/4 v6, 0x0

    goto :goto_2

    :pswitch_4
    add-int/lit8 v6, v0, 0x4

    aget-short v6, p1, v6

    add-int/lit8 v7, v0, 0x2

    aget-short v7, p1, v7

    sub-int/2addr v6, v7

    goto :goto_2

    :pswitch_5
    add-int/lit8 v6, v0, 0x2

    aget-short v6, p1, v6

    add-int/lit8 v7, v0, 0x4

    aget-short v7, p1, v7

    sub-int/2addr v6, v7

    invoke-static {v6}, Ljava/lang/Math;->abs(I)I

    move-result v6

    goto :goto_2

    :pswitch_6
    add-int/lit8 v6, v0, 0x4

    aget-short v6, p1, v6

    goto :goto_2

    :pswitch_7
    add-int/lit8 v6, v0, 0x3

    aget-short v6, p1, v6

    const v7, 0xffff

    and-int/2addr v6, v7

    sget-object v7, Lah;->b:[[S

    aget-object v6, v7, v6

    const/4 v7, 0x4

    aget-short v6, v6, v7

    :goto_2
    add-int/2addr v6, v5

    if-ge v5, v2, :cond_2

    move v2, v5

    :cond_2
    if-le v6, v3, :cond_3

    move v3, v6

    :cond_3
    invoke-static {v4}, Lah;->b(I)I

    move-result v4

    add-int/2addr v0, v4

    goto :goto_0

    :cond_4
    sub-int/2addr v3, v2

    return v3

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_1
        :pswitch_2
        :pswitch_0
        :pswitch_2
        :pswitch_2
        :pswitch_1
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_7
        :pswitch_6
        :pswitch_6
        :pswitch_6
        :pswitch_6
        :pswitch_6
        :pswitch_6
        :pswitch_3
        :pswitch_5
        :pswitch_3
        :pswitch_3
        :pswitch_7
        :pswitch_4
        :pswitch_5
    .end packed-switch
.end method

.method private static final e(II)I
    .locals 2

    sget-object v0, Lah;->e:[[S

    aget-object v0, v0, p0

    array-length v1, v0

    add-int/lit8 v1, v1, -0x1

    if-ge p1, v1, :cond_0

    add-int/lit8 p1, p1, 0x1

    aget-short p0, v0, p1

    return p0

    :cond_0
    sget-object p1, Lah;->g:[[S

    aget-object p0, p1, p0

    array-length p0, p0

    return p0
.end method
