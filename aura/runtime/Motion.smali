.class final Ldev/pritam/prism/Motion;
.super Ljava/lang/Object;
.source "Motion.java"


# static fields
.field static final DELETE:I = 0x3

.field static final ENTER:I = 0x2

.field static final SPACE:I = 0x1


# direct methods
.method constructor <init>()V
    .registers 1

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static breathe(J)F
    .registers 5

    .line 13
    const-wide/16 v0, 0xbb8

    cmp-long v2, p0, v0

    if-gtz v2, :cond_9

    const/high16 p0, 0x3f800000    # 1.0f

    return p0

    .line 14
    :cond_9
    sub-long/2addr p0, v0

    const-wide/16 v0, 0x15e0

    rem-long/2addr p0, v0

    long-to-double p0, p0

    const-wide v0, 0x401921fb54411744L    # 6.283185307

    mul-double/2addr p0, v0

    const-wide v0, 0x40b5e00000000000L    # 5600.0

    div-double/2addr p0, v0

    invoke-static {p0, p1}, Ljava/lang/Math;->cos(D)D

    move-result-wide p0

    double-to-float p0, p0

    const p1, 0x3e3d70a4    # 0.185f

    mul-float/2addr p0, p1

    const p1, 0x3f50a3d7    # 0.815f

    add-float/2addr p0, p1

    return p0
.end method

.method static classify(FFFF)I
    .registers 5

    .line 5
    const p3, 0x3f4a3d71    # 0.79f

    cmpl-float v0, p1, p3

    if-lez v0, :cond_1e

    const v0, 0x3e70a3d7    # 0.235f

    cmpl-float v0, p2, v0

    if-lez v0, :cond_1e

    const v0, 0x3e851eb8    # 0.26f

    cmpl-float v0, p0, v0

    if-lez v0, :cond_1e

    const v0, 0x3f3d70a4    # 0.74f

    cmpg-float v0, p0, v0

    if-gez v0, :cond_1e

    const/4 p0, 0x1

    return p0

    .line 6
    :cond_1e
    const v0, 0x3f5c28f6    # 0.86f

    cmpl-float p0, p0, v0

    if-lez p0, :cond_49

    const p0, 0x3dd4fdf4    # 0.104f

    cmpl-float p0, p2, p0

    if-lez p0, :cond_49

    const p0, 0x3e666666    # 0.225f

    cmpg-float p0, p2, p0

    if-gez p0, :cond_49

    .line 7
    const p0, 0x3f4ccccd    # 0.8f

    cmpl-float p0, p1, p0

    if-lez p0, :cond_3c

    const/4 p0, 0x2

    return p0

    .line 8
    :cond_3c
    const p0, 0x3f07ae14    # 0.53f

    cmpl-float p0, p1, p0

    if-lez p0, :cond_49

    cmpg-float p0, p1, p3

    if-gez p0, :cond_49

    const/4 p0, 0x3

    return p0

    .line 10
    :cond_49
    const/4 p0, 0x0

    return p0
.end method

.method static position(JIZ)F
    .registers 6

    .line 17
    mul-int/lit8 p2, p2, 0x14

    rsub-int p2, p2, 0xed8

    .line 18
    int-to-long v0, p2

    rem-long/2addr p0, v0

    long-to-float p0, p0

    int-to-float p1, p2

    div-float/2addr p0, p1

    .line 19
    if-eqz p3, :cond_f

    const/high16 p1, 0x3f800000    # 1.0f

    sub-float p0, p1, p0

    :cond_f
    return p0
.end method
