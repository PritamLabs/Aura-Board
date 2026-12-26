.class final Ldev/pritam/prism/Lights;
.super Ljava/lang/Object;
.source "Lights.java"


# static fields
.field static final colors:[[I

.field static final defaults:[I

.field static final max:[I

.field static final modes:[Ljava/lang/String;

.field static final palettes:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 17

    .line 3
    const-string v15, "Orbit"

    const-string v16, "Silk"

    const-string v0, "Rainbow wave"

    const-string v1, "Diagonal"

    const-string v2, "Vertical"

    const-string v3, "Breathe"

    const-string v4, "Chase"

    const-string v5, "Twin beam"

    const-string v6, "Aurora"

    const-string v7, "Matrix"

    const-string v8, "Ripple"

    const-string v9, "Solid"

    const-string v10, "Spectrum"

    const-string v11, "Static rainbow"

    const-string v12, "Off"

    const-string v13, "Nova"

    const-string v14, "Rain"

    filled-new-array/range {v0 .. v16}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldev/pritam/prism/Lights;->modes:[Ljava/lang/String;

    .line 4
    const-string v8, "Custom RGB"

    const-string v9, "Ion"

    const-string v1, "Prism"

    const-string v2, "Ice"

    const-string v3, "Sunset"

    const-string v4, "Mint"

    const-string v5, "Violet"

    const-string v6, "Fire"

    const-string v7, "Candy"

    filled-new-array/range {v1 .. v9}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ldev/pritam/prism/Lights;->palettes:[Ljava/lang/String;

    .line 5
    const/16 v0, 0x8

    new-array v1, v0, [I

    fill-array-data v1, :array_b8

    const v0, -0xd71401

    const v2, -0x120001

    const v3, -0xcb8f01

    filled-new-array {v3, v0, v2, v0, v3}, [I

    move-result-object v2

    const/16 v0, -0x256b

    const v3, -0x4cca06

    const v4, -0xc37e

    const/16 v5, -0x67c7

    filled-new-array {v4, v5, v0, v3, v4}, [I

    move-result-object v3

    const v0, -0xa5003c

    const v4, -0xbc1b01

    const v5, -0xee4480

    filled-new-array {v5, v0, v4, v5}, [I

    move-result-object v4

    const v0, -0x79a601

    const v5, -0x4bb201

    const v6, -0xa79a01

    filled-new-array {v6, v0, v5, v0, v6}, [I

    move-result-object v5

    const/16 v0, -0x1386

    const v6, -0xab6ec

    const v7, -0x14dcdd

    const/16 v8, -0x54f0

    filled-new-array {v7, v8, v0, v6, v7}, [I

    move-result-object v6

    const v0, -0x9a1201

    const v7, -0x427b01

    const v8, -0x9748

    const/16 v9, -0x2111

    filled-new-array {v8, v9, v0, v7, v8}, [I

    move-result-object v7

    const/4 v0, 0x7

    new-array v9, v0, [I

    fill-array-data v9, :array_cc

    const/4 v8, 0x0

    filled-new-array/range {v1 .. v9}, [[I

    move-result-object v0

    sput-object v0, Ldev/pritam/prism/Lights;->colors:[[I

    .line 14
    const/16 v0, 0xd

    new-array v1, v0, [I

    fill-array-data v1, :array_de

    sput-object v1, Ldev/pritam/prism/Lights;->defaults:[I

    .line 15
    new-array v0, v0, [I

    fill-array-data v0, :array_fc

    sput-object v0, Ldev/pritam/prism/Lights;->max:[I

    return-void

    nop

    :array_b8
    .array-data 4
        -0xed1501
        -0xa9a101
        -0x3cb701
        -0xce80
        -0x6ec7
        -0x14aa
        -0xd00070
        -0xed1501
    .end array-data

    :array_cc
    .array-data 4
        -0xe61d06
        -0xcc5401
        -0x889d01
        -0x409d01
        -0x879c01
        -0xcc5401
        -0xe61d06
    .end array-data

    :array_de
    .array-data 4
        0x0
        0x0
        0x2b
        0x64
        0x58
        0x34
        0x53
        0x0
        0x0
        0x1
        0x10
        0xd4
        0xff
    .end array-data

    :array_fc
    .array-data 4
        0x10
        0x8
        0x64
        0x64
        0x64
        0x64
        0x64
        0x2
        0x1
        0x1
        0xff
        0xff
        0xff
    .end array-data
.end method

.method constructor <init>()V
    .registers 1

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static angle(FF)F
    .registers 6

    .line 70
    float-to-double v0, p1

    const-wide/high16 v2, 0x3fe0000000000000L    # 0.5

    sub-double/2addr v0, v2

    float-to-double p0, p0

    sub-double/2addr p0, v2

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide p0

    const-wide v0, 0x401921fb54442d18L    # 6.283185307179586

    div-double/2addr p0, v0

    double-to-float p0, p0

    return p0
.end method

.method static bell(F)F
    .registers 5

    .line 71
    const-wide v0, 0x401921fb3fa6defcL    # 6.283185

    float-to-double v2, p0

    mul-double/2addr v2, v0

    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v0

    double-to-float p0, v0

    const/high16 v0, 0x3f000000    # 0.5f

    mul-float/2addr p0, v0

    add-float/2addr p0, v0

    return p0
.end method

.method static color([IF)I
    .registers 8

    .line 25
    const/4 v0, 0x1

    aget v1, p0, v0

    const/4 v2, 0x7

    const/high16 v3, -0x1000000

    if-ne v1, v2, :cond_1c

    const/16 p1, 0xa

    aget p1, p0, p1

    shl-int/lit8 p1, p1, 0x10

    or-int/2addr p1, v3

    const/16 v0, 0xb

    aget v0, p0, v0

    shl-int/lit8 v0, v0, 0x8

    or-int/2addr p1, v0

    const/16 v0, 0xc

    aget p0, p0, v0

    or-int/2addr p0, p1

    return p0

    .line 26
    :cond_1c
    sget-object v1, Ldev/pritam/prism/Lights;->colors:[[I

    aget p0, p0, v0

    aget-object p0, v1, p0

    invoke-static {p1}, Ldev/pritam/prism/Lights;->fract(F)F

    move-result p1

    array-length v1, p0

    sub-int/2addr v1, v0

    int-to-float v0, v1

    mul-float/2addr p1, v0

    float-to-int v0, p1

    array-length v1, p0

    add-int/lit8 v1, v1, -0x2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 27
    aget v1, p0, v0

    add-int/lit8 v2, v0, 0x1

    aget p0, p0, v2

    int-to-float v0, v0

    sub-float/2addr p1, v0

    .line 28
    shr-int/lit8 v0, v1, 0x10

    and-int/lit16 v0, v0, 0xff

    int-to-float v0, v0

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float/2addr v2, p1

    mul-float/2addr v0, v2

    shr-int/lit8 v4, p0, 0x10

    and-int/lit16 v4, v4, 0xff

    int-to-float v4, v4

    mul-float/2addr v4, p1

    add-float/2addr v0, v4

    float-to-int v0, v0

    .line 29
    shr-int/lit8 v4, v1, 0x8

    and-int/lit16 v4, v4, 0xff

    int-to-float v4, v4

    mul-float/2addr v4, v2

    shr-int/lit8 v5, p0, 0x8

    and-int/lit16 v5, v5, 0xff

    int-to-float v5, v5

    mul-float/2addr v5, p1

    add-float/2addr v4, v5

    float-to-int v4, v4

    .line 30
    shl-int/lit8 v0, v0, 0x10

    or-int/2addr v0, v3

    shl-int/lit8 v3, v4, 0x8

    or-int/2addr v0, v3

    and-int/lit16 v1, v1, 0xff

    int-to-float v1, v1

    mul-float/2addr v1, v2

    and-int/lit16 p0, p0, 0xff

    int-to-float p0, p0

    mul-float/2addr p0, p1

    add-float/2addr v1, p0

    float-to-int p0, v1

    or-int/2addr p0, v0

    return p0
.end method

.method static cycle([IJ)F
    .registers 8

    .line 33
    const/4 v0, 0x2

    aget v0, p0, v0

    int-to-double v0, v0

    const-wide/high16 v2, 0x4059000000000000L    # 100.0

    div-double/2addr v0, v2

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v2, v0

    const-wide/high16 v0, 0x4000000000000000L    # 2.0

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    const-wide v2, 0x40cf400000000000L    # 16000.0

    mul-double/2addr v0, v2

    double-to-int v0, v0

    add-int/lit16 v0, v0, 0x7d0

    .line 34
    const/16 v1, 0x8

    aget p0, p0, v1

    const/4 v1, 0x1

    if-ne p0, v1, :cond_21

    const/4 v1, -0x1

    :cond_21
    int-to-long v1, v1

    int-to-long v3, v0

    rem-long/2addr p1, v3

    mul-long/2addr v1, p1

    long-to-float p0, v1

    int-to-float p1, v0

    div-float/2addr p0, p1

    return p0
.end method

.method static decode(Ljava/lang/String;)[I
    .registers 6

    .line 17
    sget-object v0, Ldev/pritam/prism/Lights;->defaults:[I

    invoke-virtual {v0}, [I->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [I

    if-nez p0, :cond_b

    return-object v0

    .line 18
    :cond_b
    const-string v1, ","

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    array-length v2, v0

    if-eq v1, v2, :cond_16

    return-object v0

    .line 19
    :cond_16
    const/4 v1, 0x0

    move v2, v1

    :goto_18
    :try_start_18
    array-length v3, v0

    if-ge v2, v3, :cond_32

    sget-object v3, Ldev/pritam/prism/Lights;->max:[I

    aget v3, v3, v2

    aget-object v4, p0, v2

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v1, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    aput v3, v0, v2
    :try_end_2f
    .catch Ljava/lang/Exception; {:try_start_18 .. :try_end_2f} :catch_33

    add-int/lit8 v2, v2, 0x1

    goto :goto_18

    .line 20
    :cond_32
    return-object v0

    :catch_33
    move-exception p0

    sget-object p0, Ldev/pritam/prism/Lights;->defaults:[I

    invoke-virtual {p0}, [I->clone()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [I

    return-object p0
.end method

.method static encode([I)Ljava/lang/String;
    .registers 6

    .line 22
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    array-length v1, p0

    const/4 v2, 0x0

    :goto_7
    if-ge v2, v1, :cond_17

    aget v3, p0, v2

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const/16 v4, 0x2c

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    :cond_17
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static fract(F)F
    .registers 3

    .line 23
    float-to-double v0, p0

    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    double-to-float v0, v0

    sub-float/2addr p0, v0

    return p0
.end method

.method static hue(IFFFI)F
    .registers 13

    .line 37
    const-wide v0, 0x401921fb3fa6defcL    # 6.283185

    const/high16 v2, 0x3f000000    # 0.5f

    packed-switch p0, :pswitch_data_8e

    .line 51
    :pswitch_a
    sub-float/2addr p1, p3

    return p1

    .line 41
    :pswitch_c
    mul-float/2addr v2, p1

    const p0, 0x3ecccccd    # 0.4f

    mul-float/2addr p0, p2

    add-float/2addr v2, p0

    add-float/2addr p1, p2

    sub-float/2addr p1, p3

    float-to-double p0, p1

    mul-double/2addr p0, v0

    invoke-static {p0, p1}, Ljava/lang/Math;->sin(D)D

    move-result-wide p0

    double-to-float p0, p0

    const p1, 0x3e23d70a    # 0.16f

    mul-float/2addr p0, p1

    add-float/2addr v2, p0

    sub-float/2addr v2, p3

    return v2

    .line 40
    :pswitch_22
    invoke-static {p1, p2}, Ldev/pritam/prism/Lights;->angle(FF)F

    move-result p0

    sub-float/2addr p0, p3

    return p0

    .line 39
    :pswitch_28
    const p0, 0x3e6147ae    # 0.22f

    mul-float/2addr p2, p0

    add-float/2addr p1, p2

    sub-float/2addr p1, p3

    return p1

    .line 38
    :pswitch_2f
    sub-float/2addr p1, v2

    float-to-double p0, p1

    sub-float/2addr p2, v2

    float-to-double v0, p2

    const-wide v2, 0x3fe4cccccccccccdL    # 0.65

    mul-double/2addr v0, v2

    invoke-static {p0, p1, v0, v1}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide p0

    double-to-float p0, p0

    const/high16 p1, 0x3fe00000    # 1.75f

    mul-float/2addr p0, p1

    sub-float/2addr p0, p3

    return p0

    .line 50
    :pswitch_43
    neg-float p0, p3

    return p0

    .line 49
    :pswitch_45
    const/4 p0, 0x0

    return p0

    .line 48
    :pswitch_47
    const p0, 0x3ee66666    # 0.45f

    mul-float/2addr p2, p0

    add-float/2addr p2, p1

    sub-float/2addr p2, p3

    return p2

    .line 47
    :pswitch_4e
    int-to-float p0, p4

    const p1, 0x3f1e377a

    mul-float/2addr p0, p1

    rem-int/lit8 p4, p4, 0x3

    add-int/lit8 p4, p4, 0x1

    int-to-float p1, p4

    mul-float/2addr p3, p1

    sub-float/2addr p0, p3

    return p0

    .line 46
    :pswitch_5b
    float-to-double v2, p3

    float-to-double v4, p1

    const-wide v6, 0x3fd999999999999aL    # 0.4

    mul-double/2addr v4, v6

    add-double/2addr v2, v4

    float-to-double v4, p2

    const-wide/high16 v6, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v4, v6

    add-double/2addr v2, v4

    mul-double/2addr v2, v0

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    double-to-float p0, v0

    const p2, 0x3e8f5c29    # 0.28f

    mul-float/2addr p0, p2

    add-float/2addr p1, p0

    sub-float/2addr p1, p3

    return p1

    .line 45
    :pswitch_76
    sub-float/2addr p1, v2

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p0

    const/high16 p1, 0x40000000    # 2.0f

    mul-float/2addr p0, p1

    sub-float/2addr p0, p3

    return p0

    .line 44
    :pswitch_80
    return p1

    .line 43
    :pswitch_81
    sub-float/2addr p2, p3

    return p2

    .line 42
    :pswitch_83
    const p0, 0x3f3d70a4    # 0.74f

    mul-float/2addr p1, p0

    const p0, 0x3f147ae1    # 0.58f

    mul-float/2addr p2, p0

    add-float/2addr p1, p2

    sub-float/2addr p1, p3

    return p1

    :pswitch_data_8e
    .packed-switch 0x1
        :pswitch_83
        :pswitch_81
        :pswitch_80
        :pswitch_a
        :pswitch_76
        :pswitch_5b
        :pswitch_4e
        :pswitch_47
        :pswitch_45
        :pswitch_43
        :pswitch_80
        :pswitch_a
        :pswitch_2f
        :pswitch_28
        :pswitch_22
        :pswitch_c
    .end packed-switch
.end method

.method static intensity(IFFFIF)F
    .registers 11

    .line 55
    nop

    .line 56
    const/high16 v0, 0x40000000    # 2.0f

    const v1, 0x3df5c28f    # 0.12f

    const v2, 0x3e4ccccd    # 0.2f

    const v3, 0x3f4ccccd    # 0.8f

    const/high16 v4, 0x3f800000    # 1.0f

    packed-switch p0, :pswitch_data_d8

    :pswitch_11
    move v1, v4

    goto/16 :goto_d2

    .line 60
    :pswitch_14
    const p0, 0x3f51eb85    # 0.82f

    mul-float/2addr p1, p0

    const p0, 0x3f19999a    # 0.6f

    mul-float/2addr p2, p0

    sub-float/2addr p1, p2

    sub-float/2addr p1, p3

    invoke-static {p1}, Ldev/pritam/prism/Lights;->bell(F)F

    move-result p0

    const p1, 0x3f0ccccd    # 0.55f

    mul-float/2addr p0, p1

    const p1, 0x3ee66666    # 0.45f

    add-float v1, p0, p1

    goto/16 :goto_d2

    .line 59
    :pswitch_2d
    invoke-static {p1, p2}, Ldev/pritam/prism/Lights;->angle(FF)F

    move-result p0

    sub-float/2addr p0, p3

    invoke-static {p0}, Ldev/pritam/prism/Lights;->bell(F)F

    move-result p0

    float-to-double p0, p0

    const-wide/high16 p2, 0x4010000000000000L    # 4.0

    invoke-static {p0, p1, p2, p3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide p0

    double-to-float p0, p0

    const p1, 0x3f428f5c    # 0.76f

    mul-float/2addr p0, p1

    const p1, 0x3e75c28f    # 0.24f

    add-float v1, p0, p1

    goto/16 :goto_d2

    .line 58
    :pswitch_49
    mul-float/2addr p2, v3

    mul-float/2addr p3, v0

    sub-float/2addr p2, p3

    const/high16 p0, 0x41200000    # 10.0f

    mul-float/2addr p1, p0

    float-to-int p0, p1

    int-to-float p0, p0

    const p1, 0x3ec39192

    mul-float/2addr p0, p1

    add-float/2addr p2, p0

    invoke-static {p2}, Ldev/pritam/prism/Lights;->bell(F)F

    move-result p0

    float-to-double p0, p0

    const-wide/high16 p2, 0x4018000000000000L    # 6.0

    invoke-static {p0, p1, p2, p3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide p0

    double-to-float p0, p0

    const p1, 0x3f5c28f6    # 0.86f

    mul-float/2addr p0, p1

    const p1, 0x3e0f5c29    # 0.14f

    add-float v1, p0, p1

    goto :goto_d2

    .line 57
    :pswitch_6c
    const/16 p0, 0xd

    invoke-static {p0, p1, p2, p3, p4}, Ldev/pritam/prism/Lights;->hue(IFFFI)F

    move-result p0

    invoke-static {p0}, Ldev/pritam/prism/Lights;->bell(F)F

    move-result p0

    float-to-double p0, p0

    const-wide/high16 p2, 0x4008000000000000L    # 3.0

    invoke-static {p0, p1, p2, p3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide p0

    double-to-float p0, p0

    const p1, 0x3f47ae14    # 0.78f

    mul-float/2addr p0, p1

    const p1, 0x3e6147ae    # 0.22f

    add-float v1, p0, p1

    goto :goto_d2

    .line 66
    :pswitch_88
    const/4 p0, 0x0

    return p0

    .line 65
    :pswitch_8a
    goto :goto_d2

    .line 64
    :pswitch_8b
    int-to-float p0, p4

    const p1, 0x3ec9374c    # 0.393f

    mul-float/2addr p0, p1

    rem-int/lit8 p4, p4, 0x3

    add-int/lit8 p4, p4, 0x1

    int-to-float p1, p4

    mul-float/2addr p3, p1

    sub-float/2addr p0, p3

    invoke-static {p0}, Ldev/pritam/prism/Lights;->bell(F)F

    move-result p0

    mul-float/2addr p0, v3

    add-float v1, p0, v2

    goto :goto_d2

    .line 63
    :pswitch_9f
    const/high16 p0, 0x3f000000    # 0.5f

    sub-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p0

    mul-float/2addr p0, v0

    sub-float/2addr p0, p3

    invoke-static {p0}, Ldev/pritam/prism/Lights;->bell(F)F

    move-result p0

    float-to-double p0, p0

    const-wide/high16 p2, 0x4014000000000000L    # 5.0

    invoke-static {p0, p1, p2, p3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide p0

    double-to-float p0, p0

    mul-float/2addr p0, v3

    add-float v1, p0, v2

    goto :goto_d2

    .line 62
    :pswitch_b8
    sub-float/2addr p1, p3

    invoke-static {p1}, Ldev/pritam/prism/Lights;->bell(F)F

    move-result p0

    float-to-double p0, p0

    const-wide/high16 p2, 0x4022000000000000L    # 9.0

    invoke-static {p0, p1, p2, p3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide p0

    double-to-float p0, p0

    const p1, 0x3f6147ae    # 0.88f

    mul-float/2addr p0, p1

    add-float/2addr v1, p0

    goto :goto_d2

    .line 61
    :pswitch_cb
    invoke-static {p3}, Ldev/pritam/prism/Lights;->bell(F)F

    move-result p0

    mul-float/2addr p0, v3

    add-float v1, p0, v2

    .line 68
    :goto_d2
    add-float/2addr v1, p5

    invoke-static {v4, v1}, Ljava/lang/Math;->min(FF)F

    move-result p0

    return p0

    :pswitch_data_d8
    .packed-switch 0x3
        :pswitch_cb
        :pswitch_b8
        :pswitch_9f
        :pswitch_11
        :pswitch_8b
        :pswitch_8a
        :pswitch_11
        :pswitch_11
        :pswitch_11
        :pswitch_88
        :pswitch_6c
        :pswitch_49
        :pswitch_2d
        :pswitch_14
    .end packed-switch
.end method
