.class final Ldev/pritam/prism/Geometry;
.super Ljava/lang/Object;
.source "Geometry.java"


# direct methods
.method constructor <init>()V
    .registers 1

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static isBody(IIFFF)Z
    .registers 7

    .line 4
    invoke-static {p3}, Ljava/lang/Float;->isFinite(F)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 5
    :cond_8
    const v0, 0x3e99999a    # 0.3f

    mul-float/2addr v0, p4

    sub-float v0, p3, v0

    cmpl-float v0, p2, v0

    if-ltz v0, :cond_21

    const/4 v0, 0x3

    if-lt p0, v0, :cond_21

    const/4 p0, 0x4

    if-ge p1, p0, :cond_20

    const/high16 p0, 0x3f000000    # 0.5f

    mul-float/2addr p4, p0

    add-float/2addr p3, p4

    cmpl-float p0, p2, p3

    if-lez p0, :cond_21

    :cond_20
    const/4 v1, 0x1

    :cond_21
    return v1
.end method

.method static shift(IIFF)F
    .registers 6

    .line 8
    const/16 v0, 0x9

    const/4 v1, 0x0

    if-ne p0, v0, :cond_22

    const p0, 0x3fa28f5c    # 1.27f

    mul-float/2addr p0, p2

    cmpg-float p0, p3, p0

    if-ltz p0, :cond_22

    const p0, 0x3fd9999a    # 1.7f

    mul-float/2addr p0, p2

    cmpl-float p0, p3, p0

    if-lez p0, :cond_16

    goto :goto_22

    .line 9
    :cond_16
    if-nez p1, :cond_1b

    sub-float v1, p3, p2

    goto :goto_21

    :cond_1b
    const/16 p0, 0x8

    if-ne p1, p0, :cond_21

    sub-float v1, p2, p3

    :cond_21
    :goto_21
    return v1

    .line 8
    :cond_22
    :goto_22
    return v1
.end method
