.class final Ldev/pritam/prism/Flow;
.super Ljava/lang/Object;
.source "Flow.java"


# instance fields
.field boost:F

.field drive:F

.field final frame:[I

.field last:J

.field level:F

.field phase:F

.field rate:F

.field stamp:J

.field tempo:F

.field travel:F


# direct methods
.method constructor <init>()V
    .registers 3

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    const/16 v0, 0xd

    new-array v0, v0, [I

    iput-object v0, p0, Ldev/pritam/prism/Flow;->frame:[I

    .line 4
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Ldev/pritam/prism/Flow;->last:J

    iput-wide v0, p0, Ldev/pritam/prism/Flow;->stamp:J

    .line 5
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Ldev/pritam/prism/Flow;->level:F

    return-void
.end method

.method static dim(IZ)F
    .registers 4

    .line 8
    const/4 v0, 0x1

    const/high16 v1, 0x3f800000    # 1.0f

    if-ge p0, v0, :cond_6

    :cond_5
    goto :goto_15

    :cond_6
    const/16 v0, 0xa

    if-gt p0, v0, :cond_e

    const v1, 0x3ef5c28f    # 0.48f

    goto :goto_15

    :cond_e
    const/16 v0, 0x14

    if-gt p0, v0, :cond_5

    const v1, 0x3f333333    # 0.7f

    .line 9
    :goto_15
    if-eqz p1, :cond_1e

    const p0, 0x3f1eb852    # 0.62f

    invoke-static {p0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    :cond_1e
    return v1
.end method

.method static ease(F)F
    .registers 3

    .line 6
    const/4 v0, 0x0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    mul-float v0, p0, p0

    const/high16 v1, 0x40000000    # 2.0f

    mul-float/2addr p0, v1

    const/high16 v1, 0x40400000    # 3.0f

    sub-float/2addr v1, p0

    mul-float/2addr v0, v1

    return v0
.end method


# virtual methods
.method reset(J)V
    .registers 3

    .line 11
    iput-wide p1, p0, Ldev/pritam/prism/Flow;->last:J

    const-wide/16 p1, -0x1

    iput-wide p1, p0, Ldev/pritam/prism/Flow;->stamp:J

    const/4 p1, 0x0

    iput p1, p0, Ldev/pritam/prism/Flow;->drive:F

    iput p1, p0, Ldev/pritam/prism/Flow;->tempo:F

    return-void
.end method

.method tap(J)V
    .registers 10

    .line 13
    iget-wide v0, p0, Ldev/pritam/prism/Flow;->last:J

    sub-long v0, p1, v0

    .line 14
    iget-wide v2, p0, Ldev/pritam/prism/Flow;->last:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    const-wide/16 v3, 0x33e

    if-ltz v2, :cond_34

    const-wide/16 v5, 0x14

    cmp-long v2, v0, v5

    if-lez v2, :cond_34

    cmp-long v2, v0, v3

    if-gez v2, :cond_34

    const v2, 0x3f051eb8    # 0.52f

    iget v3, p0, Ldev/pritam/prism/Flow;->drive:F

    mul-float/2addr v3, v2

    const-wide/16 v4, 0x55

    sub-long/2addr v0, v4

    long-to-float v0, v0

    const/high16 v1, 0x43d70000    # 430.0f

    div-float/2addr v0, v1

    invoke-static {v0}, Ldev/pritam/prism/Flow;->ease(F)F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float/2addr v1, v0

    const v0, 0x3ef5c28f    # 0.48f

    mul-float/2addr v1, v0

    add-float/2addr v3, v1

    iput v3, p0, Ldev/pritam/prism/Flow;->drive:F

    goto :goto_3b

    .line 15
    :cond_34
    cmp-long v0, v0, v3

    if-ltz v0, :cond_3b

    const/4 v0, 0x0

    iput v0, p0, Ldev/pritam/prism/Flow;->drive:F

    .line 16
    :cond_3b
    :goto_3b
    iput-wide p1, p0, Ldev/pritam/prism/Flow;->last:J

    .line 17
    return-void
.end method

.method tick([IJZZF)[I
    .registers 23

    .line 19
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-wide/from16 v2, p2

    iget-wide v4, v0, Ldev/pritam/prism/Flow;->last:J

    const-wide/16 v6, 0x0

    cmp-long v4, v4, v6

    if-gez v4, :cond_10

    iput-wide v2, v0, Ldev/pritam/prism/Flow;->last:J

    .line 20
    :cond_10
    iget-wide v4, v0, Ldev/pritam/prism/Flow;->stamp:J

    cmp-long v4, v4, v6

    const/4 v5, 0x0

    if-gez v4, :cond_19

    move v4, v5

    goto :goto_28

    :cond_19
    iget-wide v8, v0, Ldev/pritam/prism/Flow;->stamp:J

    sub-long v8, v2, v8

    const-wide/16 v10, 0x5a

    invoke-static {v10, v11, v8, v9}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v8

    invoke-static {v6, v7, v8, v9}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v8

    long-to-float v4, v8

    .line 21
    :goto_28
    iget-wide v8, v0, Ldev/pritam/prism/Flow;->last:J

    sub-long v8, v2, v8

    .line 22
    const/high16 v10, 0x3f800000    # 1.0f

    if-eqz p5, :cond_42

    iget v5, v0, Ldev/pritam/prism/Flow;->drive:F

    const-wide/16 v11, 0xbe

    sub-long v11, v8, v11

    long-to-float v11, v11

    const v12, 0x44598000    # 870.0f

    div-float/2addr v11, v12

    invoke-static {v11}, Ldev/pritam/prism/Flow;->ease(F)F

    move-result v11

    sub-float v11, v10, v11

    mul-float/2addr v5, v11

    .line 23
    :cond_42
    iget v11, v0, Ldev/pritam/prism/Flow;->tempo:F

    iget v12, v0, Ldev/pritam/prism/Flow;->tempo:F

    sub-float/2addr v5, v12

    neg-float v12, v4

    const/high16 v13, 0x43660000    # 230.0f

    div-float v13, v12, v13

    float-to-double v13, v13

    invoke-static {v13, v14}, Ljava/lang/Math;->exp(D)D

    move-result-wide v13

    double-to-float v13, v13

    sub-float v13, v10, v13

    mul-float/2addr v5, v13

    add-float/2addr v11, v5

    iput v11, v0, Ldev/pritam/prism/Flow;->tempo:F

    .line 24
    if-eqz p4, :cond_6e

    const-wide/16 v13, 0xb54

    sub-long v13, v8, v13

    long-to-float v5, v13

    const v11, 0x446d8000    # 950.0f

    div-float/2addr v5, v11

    invoke-static {v5}, Ldev/pritam/prism/Flow;->ease(F)F

    move-result v5

    const v11, 0x3ed70a3d    # 0.42f

    mul-float/2addr v5, v11

    sub-float v5, v10, v5

    goto :goto_6f

    :cond_6e
    move v5, v10

    .line 25
    :goto_6f
    const v11, 0x3f0f5c29    # 0.56f

    iget v13, v0, Ldev/pritam/prism/Flow;->tempo:F

    mul-float/2addr v13, v11

    add-float/2addr v13, v10

    mul-float/2addr v13, v5

    .line 26
    const/16 v5, 0x8

    aget v5, v1, v5

    const/4 v11, 0x1

    if-ne v5, v11, :cond_7f

    const/4 v11, -0x1

    :cond_7f
    int-to-float v5, v11

    mul-float/2addr v5, v13

    const/4 v11, 0x2

    aget v13, v1, v11

    int-to-float v13, v13

    const v14, 0x3c23d70a    # 0.01f

    mul-float/2addr v13, v14

    sub-float v13, v10, v13

    const/high16 v15, 0x467a0000    # 16000.0f

    mul-float/2addr v13, v15

    aget v11, v1, v11

    int-to-float v11, v11

    mul-float/2addr v11, v14

    sub-float v11, v10, v11

    mul-float/2addr v13, v11

    const/high16 v11, 0x44fa0000    # 2000.0f

    add-float/2addr v13, v11

    div-float/2addr v5, v13

    .line 27
    if-eqz p4, :cond_a0

    invoke-static {v8, v9}, Ldev/pritam/prism/Motion;->breathe(J)F

    move-result v8

    goto :goto_a1

    :cond_a0
    move v8, v10

    :goto_a1
    mul-float v8, v8, p6

    .line 28
    iget-wide v13, v0, Ldev/pritam/prism/Flow;->stamp:J

    cmp-long v6, v13, v6

    if-gez v6, :cond_ad

    iput v5, v0, Ldev/pritam/prism/Flow;->rate:F

    iput v8, v0, Ldev/pritam/prism/Flow;->level:F

    .line 29
    :cond_ad
    iget v6, v0, Ldev/pritam/prism/Flow;->rate:F

    iget v7, v0, Ldev/pritam/prism/Flow;->rate:F

    sub-float/2addr v5, v7

    const/high16 v7, 0x43390000    # 185.0f

    div-float v7, v12, v7

    float-to-double v13, v7

    invoke-static {v13, v14}, Ljava/lang/Math;->exp(D)D

    move-result-wide v13

    double-to-float v7, v13

    sub-float v7, v10, v7

    mul-float/2addr v5, v7

    add-float/2addr v6, v5

    iput v6, v0, Ldev/pritam/prism/Flow;->rate:F

    .line 30
    iget v5, v0, Ldev/pritam/prism/Flow;->level:F

    iget v6, v0, Ldev/pritam/prism/Flow;->level:F

    sub-float/2addr v8, v6

    const/high16 v6, 0x43520000    # 210.0f

    div-float/2addr v12, v6

    float-to-double v6, v12

    invoke-static {v6, v7}, Ljava/lang/Math;->exp(D)D

    move-result-wide v6

    double-to-float v6, v6

    sub-float/2addr v10, v6

    mul-float/2addr v8, v10

    add-float/2addr v5, v8

    iput v5, v0, Ldev/pritam/prism/Flow;->level:F

    .line 31
    iget v5, v0, Ldev/pritam/prism/Flow;->phase:F

    iget v6, v0, Ldev/pritam/prism/Flow;->rate:F

    mul-float/2addr v6, v4

    add-float/2addr v5, v6

    invoke-static {v5}, Ldev/pritam/prism/Lights;->fract(F)F

    move-result v5

    iput v5, v0, Ldev/pritam/prism/Flow;->phase:F

    .line 32
    iget v5, v0, Ldev/pritam/prism/Flow;->travel:F

    iget v6, v0, Ldev/pritam/prism/Flow;->rate:F

    mul-float/2addr v4, v6

    const v6, 0x4009999a    # 2.15f

    mul-float/2addr v4, v6

    add-float/2addr v5, v4

    invoke-static {v5}, Ldev/pritam/prism/Lights;->fract(F)F

    move-result v4

    iput v4, v0, Ldev/pritam/prism/Flow;->travel:F

    .line 33
    iput-wide v2, v0, Ldev/pritam/prism/Flow;->stamp:J

    .line 34
    iget-object v2, v0, Ldev/pritam/prism/Flow;->frame:[I

    const/16 v3, 0xd

    const/4 v4, 0x0

    invoke-static {v1, v4, v2, v4, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 35
    iget-object v2, v0, Ldev/pritam/prism/Flow;->frame:[I

    const/4 v3, 0x3

    aget v1, v1, v3

    int-to-float v1, v1

    iget v4, v0, Ldev/pritam/prism/Flow;->level:F

    mul-float/2addr v1, v4

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    aput v1, v2, v3

    .line 36
    const v1, 0x3e570a3d    # 0.21f

    iget v2, v0, Ldev/pritam/prism/Flow;->tempo:F

    mul-float/2addr v2, v1

    const v1, 0x3efae148    # 0.49f

    sub-float/2addr v1, v2

    iput v1, v0, Ldev/pritam/prism/Flow;->boost:F

    .line 37
    iget-object v1, v0, Ldev/pritam/prism/Flow;->frame:[I

    return-object v1
.end method
