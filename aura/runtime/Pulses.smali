.class final Ldev/pritam/prism/Pulses;
.super Ljava/lang/Object;
.source "Pulses.java"


# instance fields
.field private final born:[J

.field private next:I

.field private final x:[F

.field private final y:[F


# direct methods
.method constructor <init>()V
    .registers 3

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    const/4 v0, 0x5

    new-array v1, v0, [J

    iput-object v1, p0, Ldev/pritam/prism/Pulses;->born:[J

    .line 4
    new-array v1, v0, [F

    iput-object v1, p0, Ldev/pritam/prism/Pulses;->x:[F

    new-array v0, v0, [F

    iput-object v0, p0, Ldev/pritam/prism/Pulses;->y:[F

    .line 6
    invoke-virtual {p0}, Ldev/pritam/prism/Pulses;->clear()V

    return-void
.end method


# virtual methods
.method add(FFJ)V
    .registers 7

    .line 9
    iget-object v0, p0, Ldev/pritam/prism/Pulses;->born:[J

    iget v1, p0, Ldev/pritam/prism/Pulses;->next:I

    aput-wide p3, v0, v1

    iget-object p3, p0, Ldev/pritam/prism/Pulses;->x:[F

    iget p4, p0, Ldev/pritam/prism/Pulses;->next:I

    aput p1, p3, p4

    iget-object p1, p0, Ldev/pritam/prism/Pulses;->y:[F

    iget p3, p0, Ldev/pritam/prism/Pulses;->next:I

    aput p2, p1, p3

    iget p1, p0, Ldev/pritam/prism/Pulses;->next:I

    add-int/lit8 p1, p1, 0x1

    iget-object p2, p0, Ldev/pritam/prism/Pulses;->born:[J

    array-length p2, p2

    rem-int/2addr p1, p2

    iput p1, p0, Ldev/pritam/prism/Pulses;->next:I

    .line 10
    return-void
.end method

.method clear()V
    .registers 4

    .line 7
    iget-object v0, p0, Ldev/pritam/prism/Pulses;->born:[J

    const-wide/16 v1, -0x1388

    invoke-static {v0, v1, v2}, Ljava/util/Arrays;->fill([JJ)V

    return-void
.end method

.method level(FFJFI)F
    .registers 15

    .line 12
    nop

    .line 13
    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_3
    iget-object v2, p0, Ldev/pritam/prism/Pulses;->born:[J

    array-length v2, v2

    if-ge v1, v2, :cond_5d

    .line 14
    iget-object v2, p0, Ldev/pritam/prism/Pulses;->born:[J

    aget-wide v3, v2, v1

    sub-long v2, p3, v3

    const-wide/16 v4, 0x0

    cmp-long v4, v2, v4

    if-ltz v4, :cond_5a

    const-wide/16 v4, 0x546

    cmp-long v4, v2, v4

    if-lez v4, :cond_1b

    goto :goto_5a

    .line 15
    :cond_1b
    long-to-float v2, v2

    mul-int/lit8 v3, p6, 0x9

    int-to-float v3, v3

    const v4, 0x44a8c000    # 1350.0f

    sub-float/2addr v4, v3

    div-float/2addr v2, v4

    .line 16
    const/high16 v3, 0x3f800000    # 1.0f

    cmpl-float v4, v2, v3

    if-ltz v4, :cond_2b

    goto :goto_5a

    .line 17
    :cond_2b
    iget-object v4, p0, Ldev/pritam/prism/Pulses;->x:[F

    aget v4, v4, v1

    sub-float v4, p1, v4

    float-to-double v4, v4

    iget-object v6, p0, Ldev/pritam/prism/Pulses;->y:[F

    aget v6, v6, v1

    sub-float v6, p2, v6

    float-to-double v6, v6

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v4

    double-to-float v4, v4

    invoke-static {v3, p5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    div-float/2addr v4, v5

    .line 18
    const v5, 0x3f90a3d7    # 1.13f

    mul-float/2addr v5, v2

    sub-float/2addr v4, v5

    const/high16 v5, 0x40e00000    # 7.0f

    mul-float/2addr v4, v5

    .line 19
    neg-float v5, v4

    mul-float/2addr v5, v4

    float-to-double v4, v5

    invoke-static {v4, v5}, Ljava/lang/Math;->exp(D)D

    move-result-wide v4

    double-to-float v4, v4

    mul-float/2addr v2, v2

    sub-float/2addr v3, v2

    mul-float/2addr v4, v3

    .line 20
    invoke-static {v0, v4}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 13
    :cond_5a
    :goto_5a
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 22
    :cond_5d
    return v0
.end method
