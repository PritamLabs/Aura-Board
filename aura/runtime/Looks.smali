.class final Ldev/pritam/prism/Looks;
.super Ljava/lang/Object;
.source "Looks.java"


# static fields
.field static final last:[F

.field static final names:[Ljava/lang/String;

.field static final rows:[[Ljava/lang/String;

.field static final spec:[[I


# direct methods
.method static constructor <clinit>()V
    .registers 11

    .line 3
    const-string v0, "Mint Orbit"

    const-string v1, "Violet Nova"

    const-string v2, "Rainbow Wave"

    const-string v3, "Polar Silk"

    const-string v4, "Solar Flare"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldev/pritam/prism/Looks;->names:[Ljava/lang/String;

    .line 4
    const/16 v0, 0xd

    new-array v1, v0, [I

    fill-array-data v1, :array_9e

    new-array v2, v0, [I

    fill-array-data v2, :array_bc

    new-array v3, v0, [I

    fill-array-data v3, :array_da

    new-array v4, v0, [I

    fill-array-data v4, :array_f8

    new-array v0, v0, [I

    fill-array-data v0, :array_116

    filled-new-array {v1, v2, v3, v4, v0}, [[I

    move-result-object v0

    sput-object v0, Ldev/pritam/prism/Looks;->spec:[[I

    .line 11
    const-string v9, "o"

    const-string v10, "p"

    const-string v1, "q"

    const-string v2, "w"

    const-string v3, "e"

    const-string v4, "r"

    const-string v5, "t"

    const-string v6, "y"

    const-string v7, "u"

    const-string v8, "i"

    filled-new-array/range {v1 .. v10}, [Ljava/lang/String;

    move-result-object v0

    const-string v8, "k"

    const-string v9, "l"

    const-string v1, "a"

    const-string v2, "s"

    const-string v3, "d"

    const-string v4, "f"

    const-string v5, "g"

    const-string v6, "h"

    const-string v7, "j"

    filled-new-array/range {v1 .. v9}, [Ljava/lang/String;

    move-result-object v1

    const-string v9, "m"

    const-string v10, "\u232b"

    const-string v2, "\u2191"

    const-string v3, "z"

    const-string v4, "x"

    const-string v5, "c"

    const-string v6, "v"

    const-string v7, "b"

    const-string v8, "n"

    filled-new-array/range {v2 .. v10}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "."

    const-string v4, "\u21b5"

    const-string v5, "?123"

    const-string v6, ","

    const-string v7, "space"

    filled-new-array {v5, v6, v7, v3, v4}, [Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x4

    new-array v4, v4, [[Ljava/lang/String;

    const/4 v5, 0x0

    aput-object v0, v4, v5

    const/4 v0, 0x1

    aput-object v1, v4, v0

    const/4 v0, 0x2

    aput-object v2, v4, v0

    const/4 v0, 0x3

    aput-object v3, v4, v0

    sput-object v4, Ldev/pritam/prism/Looks;->rows:[[Ljava/lang/String;

    .line 12
    const/4 v0, 0x5

    new-array v0, v0, [F

    fill-array-data v0, :array_134

    sput-object v0, Ldev/pritam/prism/Looks;->last:[F

    return-void

    nop

    :array_9e
    .array-data 4
        0x0
        0x0
        0x2b
        0x62
        0x51
        0x30
        0x52
        0x0
        0x0
        0x1
        0x12
        0xea
        0xff
    .end array-data

    :array_bc
    .array-data 4
        0x10
        0x8
        0x20
        0x5d
        0x48
        0x26
        0x4a
        0x0
        0x0
        0x1
        0x33
        0xab
        0xff
    .end array-data

    :array_da
    .array-data 4
        0x5
        0x5
        0x33
        0x60
        0x4d
        0x36
        0x4e
        0x0
        0x0
        0x1
        0xff
        0x6e
        0x21
    .end array-data

    :array_f8
    .array-data 4
        0xf
        0x3
        0x24
        0x5c
        0x45
        0x2b
        0x48
        0x0
        0x0
        0x1
        0x5a
        0xff
        0xc4
    .end array-data

    :array_116
    .array-data 4
        0xd
        0x4
        0x28
        0x64
        0x5b
        0x33
        0x56
        0x0
        0x0
        0x1
        0xa7
        0x52
        0xff
    .end array-data

    :array_134
    .array-data 4
        0x3fd9999a    # 1.7f
        0x3f800000    # 1.0f
        0x40933333    # 4.6f
        0x3f800000    # 1.0f
        0x3fd9999a    # 1.7f
    .end array-data
.end method

.method constructor <init>()V
    .registers 1

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static get(I)[I
    .registers 2

    .line 10
    sget-object v0, Ldev/pritam/prism/Looks;->spec:[[I

    aget-object p0, v0, p0

    invoke-virtual {p0}, [I->clone()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [I

    return-object p0
.end method

.method static units(II)F
    .registers 3

    .line 14
    const/4 v0, 0x3

    if-ne p0, v0, :cond_8

    sget-object p0, Ldev/pritam/prism/Looks;->last:[F

    aget p0, p0, p1

    goto :goto_16

    :cond_8
    const/4 v0, 0x2

    if-ne p0, v0, :cond_14

    if-eqz p1, :cond_11

    const/16 p0, 0x8

    if-ne p1, p0, :cond_14

    :cond_11
    const/high16 p0, 0x3fc00000    # 1.5f

    goto :goto_16

    :cond_14
    const/high16 p0, 0x3f800000    # 1.0f

    :goto_16
    return p0
.end method
