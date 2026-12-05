.class public interface abstract Ls;
.super Ljava/lang/Object;


# static fields
.field public static final b:[S

.field public static final f_:[S


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/4 v0, 0x4

    new-array v1, v0, [S

    fill-array-data v1, :array_0

    sput-object v1, Ls;->f_:[S

    new-array v0, v0, [S

    fill-array-data v0, :array_1

    sput-object v0, Ls;->b:[S

    return-void

    :array_0
    .array-data 2
        0x60s
        0x62s
        0x64s
        0x5es
    .end array-data

    :array_1
    .array-data 2
        0x5fs
        0x61s
        0x63s
        0x5ds
    .end array-data
.end method
