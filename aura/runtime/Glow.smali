.class final Ldev/pritam/prism/Glow;
.super Ljava/lang/Object;
.source "Glow.java"


# instance fields
.field private a:[I

.field private final active:[I

.field private changed:J

.field private final dp:F

.field private init:Z

.field private mix:F

.field private final pen:Landroid/graphics/Paint;

.field private final prev:[I

.field private time:F

.field private touch:F


# direct methods
.method constructor <init>(F)V
    .registers 4

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Ldev/pritam/prism/Glow;->pen:Landroid/graphics/Paint;

    .line 8
    const/16 v0, 0xd

    new-array v1, v0, [I

    iput-object v1, p0, Ldev/pritam/prism/Glow;->prev:[I

    new-array v0, v0, [I

    iput-object v0, p0, Ldev/pritam/prism/Glow;->active:[I

    .line 9
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Ldev/pritam/prism/Glow;->mix:F

    .line 10
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Ldev/pritam/prism/Glow;->changed:J

    .line 24
    iput p1, p0, Ldev/pritam/prism/Glow;->dp:F

    iget-object p1, p0, Ldev/pritam/prism/Glow;->pen:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p1, p0, Ldev/pritam/prism/Glow;->pen:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    return-void
.end method

.method private line(Landroid/graphics/Canvas;FFFFF)V
    .registers 14

    .line 26
    iget-object v0, p0, Ldev/pritam/prism/Glow;->pen:Landroid/graphics/Paint;

    iget-object v1, p0, Ldev/pritam/prism/Glow;->a:[I

    const/4 v2, 0x3

    aget v1, v1, v2

    int-to-float v1, v1

    mul-float/2addr p6, v1

    const v1, 0x3c23d70a    # 0.01f

    mul-float/2addr p6, v1

    float-to-int p6, p6

    const/16 v1, 0xff

    invoke-static {v1, p6}, Ljava/lang/Math;->min(II)I

    move-result p6

    const/4 v1, 0x0

    invoke-static {v1, p6}, Ljava/lang/Math;->max(II)I

    move-result p6

    invoke-virtual {v0, p6}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 27
    iget-object p6, p0, Ldev/pritam/prism/Glow;->pen:Landroid/graphics/Paint;

    iget v0, p0, Ldev/pritam/prism/Glow;->dp:F

    mul-float/2addr v0, p5

    invoke-virtual {p6, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    sub-float v2, p2, p4

    add-float v4, p2, p4

    iget-object v6, p0, Ldev/pritam/prism/Glow;->pen:Landroid/graphics/Paint;

    move-object v1, p1

    move v3, p3

    move v5, p3

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 28
    return-void
.end method

.method private power(FFIFF)F
    .registers 14

    .line 30
    iget-object v0, p0, Ldev/pritam/prism/Glow;->a:[I

    const/4 v1, 0x0

    aget v2, v0, v1

    iget v5, p0, Ldev/pritam/prism/Glow;->time:F

    const/4 v7, 0x0

    move v3, p1

    move v4, p2

    move v6, p3

    invoke-static/range {v2 .. v7}, Ldev/pritam/prism/Lights;->intensity(IFFFIF)F

    move-result p1

    .line 31
    iget-object p2, p0, Ldev/pritam/prism/Glow;->a:[I

    aget p2, p2, v1

    const/16 p3, 0x9

    if-eq p2, p3, :cond_3b

    iget-object p2, p0, Ldev/pritam/prism/Glow;->a:[I

    aget p2, p2, v1

    const/16 p3, 0xb

    if-eq p2, p3, :cond_3b

    iget-object p2, p0, Ldev/pritam/prism/Glow;->a:[I

    aget p2, p2, v1

    const/4 p3, 0x3

    if-eq p2, p3, :cond_3b

    iget-object p2, p0, Ldev/pritam/prism/Glow;->a:[I

    aget p2, p2, v1

    const/16 p3, 0x8

    if-eq p2, p3, :cond_3b

    .line 32
    const p2, 0x3e3851ec    # 0.18f

    invoke-static {p5}, Ldev/pritam/prism/Lights;->bell(F)F

    move-result p3

    mul-float/2addr p3, p2

    const p2, 0x3f51eb85    # 0.82f

    add-float/2addr p3, p2

    mul-float/2addr p1, p3

    .line 33
    :cond_3b
    const/high16 p2, 0x3f800000    # 1.0f

    sub-float/2addr p2, p1

    mul-float/2addr p2, p4

    const p3, 0x3f666666    # 0.9f

    mul-float/2addr p2, p3

    add-float/2addr p1, p2

    return p1
.end method

.method private shade([IFFI)I
    .registers 7

    .line 13
    const/4 v0, 0x0

    aget v0, p1, v0

    iget v1, p0, Ldev/pritam/prism/Glow;->time:F

    invoke-static {v0, p2, p3, v1, p4}, Ldev/pritam/prism/Lights;->hue(IFFFI)F

    move-result p2

    invoke-static {p1, p2}, Ldev/pritam/prism/Lights;->color([IF)I

    move-result p1

    return p1
.end method


# virtual methods
.method begin(Landroid/graphics/Canvas;Landroid/graphics/RectF;I[IJZLdev/pritam/prism/Pulses;Ldev/pritam/prism/Flow;)V
    .registers 32

    .line 36
    move-object/from16 v7, p0

    move-object/from16 v8, p2

    move-wide/from16 v9, p5

    move-object/from16 v0, p9

    move-object/from16 v1, p4

    iput-object v1, v7, Ldev/pritam/prism/Glow;->a:[I

    iget v1, v0, Ldev/pritam/prism/Flow;->phase:F

    iput v1, v7, Ldev/pritam/prism/Glow;->time:F

    iget v0, v0, Ldev/pritam/prism/Flow;->boost:F

    iput v0, v7, Ldev/pritam/prism/Glow;->touch:F

    .line 37
    iget-boolean v0, v7, Ldev/pritam/prism/Glow;->init:Z

    const/4 v1, 0x7

    const/16 v2, 0xd

    const/16 v3, 0xc

    const/4 v11, 0x1

    const/4 v12, 0x0

    if-eqz v0, :cond_64

    iget-object v0, v7, Ldev/pritam/prism/Glow;->active:[I

    aget v0, v0, v12

    iget-object v4, v7, Ldev/pritam/prism/Glow;->a:[I

    aget v4, v4, v12

    if-ne v0, v4, :cond_5b

    iget-object v0, v7, Ldev/pritam/prism/Glow;->active:[I

    aget v0, v0, v11

    iget-object v4, v7, Ldev/pritam/prism/Glow;->a:[I

    aget v4, v4, v11

    if-ne v0, v4, :cond_5b

    iget-object v0, v7, Ldev/pritam/prism/Glow;->a:[I

    aget v0, v0, v11

    if-ne v0, v1, :cond_64

    iget-object v0, v7, Ldev/pritam/prism/Glow;->active:[I

    const/16 v4, 0xa

    aget v0, v0, v4

    iget-object v5, v7, Ldev/pritam/prism/Glow;->a:[I

    aget v4, v5, v4

    if-ne v0, v4, :cond_5b

    iget-object v0, v7, Ldev/pritam/prism/Glow;->active:[I

    const/16 v4, 0xb

    aget v0, v0, v4

    iget-object v5, v7, Ldev/pritam/prism/Glow;->a:[I

    aget v4, v5, v4

    if-ne v0, v4, :cond_5b

    iget-object v0, v7, Ldev/pritam/prism/Glow;->active:[I

    aget v0, v0, v3

    iget-object v4, v7, Ldev/pritam/prism/Glow;->a:[I

    aget v4, v4, v3

    if-eq v0, v4, :cond_64

    .line 38
    :cond_5b
    iget-object v0, v7, Ldev/pritam/prism/Glow;->active:[I

    iget-object v4, v7, Ldev/pritam/prism/Glow;->prev:[I

    invoke-static {v0, v12, v4, v12, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iput-wide v9, v7, Ldev/pritam/prism/Glow;->changed:J

    .line 40
    :cond_64
    iget-object v0, v7, Ldev/pritam/prism/Glow;->a:[I

    iget-object v4, v7, Ldev/pritam/prism/Glow;->active:[I

    invoke-static {v0, v12, v4, v12, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iput-boolean v11, v7, Ldev/pritam/prism/Glow;->init:Z

    .line 41
    iget-wide v4, v7, Ldev/pritam/prism/Glow;->changed:J

    const-wide/16 v13, 0x0

    cmp-long v0, v4, v13

    const/high16 v13, 0x3f800000    # 1.0f

    if-gez v0, :cond_79

    move v0, v13

    goto :goto_85

    :cond_79
    iget-wide v4, v7, Ldev/pritam/prism/Glow;->changed:J

    sub-long v4, v9, v4

    long-to-float v0, v4

    const/high16 v2, 0x43eb0000    # 470.0f

    div-float/2addr v0, v2

    invoke-static {v0}, Ldev/pritam/prism/Flow;->ease(F)F

    move-result v0

    :goto_85
    iput v0, v7, Ldev/pritam/prism/Glow;->mix:F

    .line 42
    if-nez p7, :cond_183

    iget-object v0, v7, Ldev/pritam/prism/Glow;->a:[I

    aget v0, v0, v1

    if-eq v0, v11, :cond_183

    iget-object v0, v7, Ldev/pritam/prism/Glow;->a:[I

    aget v0, v0, v12

    if-eq v0, v3, :cond_183

    iget-object v0, v7, Ldev/pritam/prism/Glow;->a:[I

    const/4 v1, 0x3

    aget v0, v0, v1

    if-eqz v0, :cond_183

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->width()F

    move-result v0

    cmpg-float v0, v0, v13

    if-gez v0, :cond_a6

    goto/16 :goto_183

    .line 43
    :cond_a6
    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->width()F

    move-result v0

    const v14, 0x3f75c28f    # 0.96f

    mul-float/2addr v0, v14

    const/high16 v15, 0x42800000    # 64.0f

    div-float v16, v0, v15

    .line 44
    move v6, v12

    :goto_b3
    const/16 v0, 0x40

    if-ge v6, v0, :cond_182

    .line 45
    int-to-float v0, v6

    const/high16 v17, 0x3f000000    # 0.5f

    add-float v0, v0, v17

    div-float v5, v0, v15

    iget v0, v8, Landroid/graphics/RectF;->left:F

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->width()F

    move-result v1

    const v2, 0x3ca3d70a    # 0.02f

    mul-float v3, v5, v14

    add-float/2addr v3, v2

    mul-float/2addr v1, v3

    add-float v18, v0, v1

    iget v0, v8, Landroid/graphics/RectF;->bottom:F

    iget v1, v7, Ldev/pritam/prism/Glow;->dp:F

    mul-float/2addr v1, v13

    sub-float v19, v0, v1

    .line 46
    iget-object v0, v7, Ldev/pritam/prism/Glow;->a:[I

    const/16 v1, 0x9

    aget v0, v0, v1

    if-eq v0, v11, :cond_e9

    iget-object v0, v7, Ldev/pritam/prism/Glow;->a:[I

    aget v0, v0, v12

    const/16 v1, 0x8

    if-ne v0, v1, :cond_e5

    goto :goto_e9

    :cond_e5
    const/4 v0, 0x0

    move v11, v5

    move v14, v6

    goto :goto_104

    :cond_e9
    :goto_e9
    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->width()F

    move-result v20

    iget-object v0, v7, Ldev/pritam/prism/Glow;->a:[I

    const/4 v1, 0x2

    aget v21, v0, v1

    move-object/from16 v0, p8

    move/from16 v1, v18

    move/from16 v2, v19

    move-wide/from16 v3, p5

    move v11, v5

    move/from16 v5, v20

    move v14, v6

    move/from16 v6, v21

    invoke-virtual/range {v0 .. v6}, Ldev/pritam/prism/Pulses;->level(FFJFI)F

    move-result v0

    .line 47
    :goto_104
    iget-object v1, v7, Ldev/pritam/prism/Glow;->a:[I

    aget v1, v1, v12

    iget v2, v7, Ldev/pritam/prism/Glow;->time:F

    invoke-static {v1, v11, v13, v2, v14}, Ldev/pritam/prism/Lights;->hue(IFFFI)F

    move-result v5

    .line 48
    iget v1, v7, Ldev/pritam/prism/Glow;->touch:F

    mul-float v4, v0, v1

    const/high16 v2, 0x3f800000    # 1.0f

    move-object/from16 v0, p0

    move v1, v11

    move v3, v14

    invoke-direct/range {v0 .. v5}, Ldev/pritam/prism/Glow;->power(FFIFF)F

    move-result v0

    const-wide v1, 0x400921fb54442d18L    # Math.PI

    float-to-double v3, v11

    mul-double/2addr v3, v1

    invoke-static {v3, v4}, Ljava/lang/Math;->sin(D)D

    move-result-wide v1

    double-to-float v1, v1

    const v2, 0x3f266666    # 0.65f

    mul-float/2addr v1, v2

    const v2, 0x3eb33333    # 0.35f

    add-float/2addr v1, v2

    mul-float v20, v0, v1

    .line 49
    iget-object v0, v7, Ldev/pritam/prism/Glow;->pen:Landroid/graphics/Paint;

    invoke-virtual {v7, v11, v13, v14}, Ldev/pritam/prism/Glow;->tint(FFI)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 50
    iget-object v0, v7, Ldev/pritam/prism/Glow;->a:[I

    const/4 v1, 0x4

    aget v0, v0, v1

    if-lez v0, :cond_15d

    mul-float v4, v16, v17

    iget-object v0, v7, Ldev/pritam/prism/Glow;->a:[I

    aget v0, v0, v1

    int-to-float v0, v0

    mul-float v0, v0, v20

    const v1, 0x3f2147ae    # 0.63f

    mul-float v6, v0, v1

    const/high16 v5, 0x40c00000    # 6.0f

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, v18

    move/from16 v3, v19

    invoke-direct/range {v0 .. v6}, Ldev/pritam/prism/Glow;->line(Landroid/graphics/Canvas;FFFFF)V

    .line 51
    :cond_15d
    mul-float v4, v16, v17

    iget-object v0, v7, Ldev/pritam/prism/Glow;->a:[I

    const/4 v1, 0x5

    aget v0, v0, v1

    int-to-float v0, v0

    const v1, 0x3c449ba6    # 0.012f

    mul-float/2addr v0, v1

    add-float v5, v0, v13

    const/high16 v0, 0x43760000    # 246.0f

    mul-float v6, v20, v0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, v18

    move/from16 v3, v19

    invoke-direct/range {v0 .. v6}, Ldev/pritam/prism/Glow;->line(Landroid/graphics/Canvas;FFFFF)V

    .line 44
    add-int/lit8 v6, v14, 0x1

    const/4 v11, 0x1

    const v14, 0x3f75c28f    # 0.96f

    goto/16 :goto_b3

    .line 53
    :cond_182
    return-void

    .line 42
    :cond_183
    :goto_183
    return-void
.end method

.method key(Landroid/graphics/Canvas;Landroid/graphics/RectF;Landroid/graphics/RectF;IF)V
    .registers 27

    .line 55
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    move-object/from16 v0, p2

    move-object/from16 v9, p3

    move/from16 v6, p4

    iget-object v1, v7, Ldev/pritam/prism/Glow;->a:[I

    const/4 v2, 0x7

    aget v1, v1, v2

    const/4 v2, 0x2

    if-eq v1, v2, :cond_21a

    iget-object v1, v7, Ldev/pritam/prism/Glow;->a:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    const/16 v3, 0xc

    if-eq v1, v3, :cond_21a

    iget-object v1, v7, Ldev/pritam/prism/Glow;->a:[I

    const/4 v10, 0x3

    aget v1, v1, v10

    if-eqz v1, :cond_21a

    invoke-virtual/range {p3 .. p3}, Landroid/graphics/RectF;->width()F

    move-result v1

    iget v3, v7, Ldev/pritam/prism/Glow;->dp:F

    const/high16 v4, 0x41000000    # 8.0f

    mul-float/2addr v3, v4

    cmpg-float v1, v1, v3

    if-gez v1, :cond_31

    goto/16 :goto_21a

    .line 56
    :cond_31
    invoke-virtual/range {p3 .. p3}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    iget v3, v0, Landroid/graphics/RectF;->left:F

    sub-float/2addr v1, v3

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->width()F

    move-result v3

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v4, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    div-float v11, v1, v3

    invoke-virtual/range {p3 .. p3}, Landroid/graphics/RectF;->centerY()F

    move-result v1

    iget v3, v0, Landroid/graphics/RectF;->top:F

    sub-float/2addr v1, v3

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->height()F

    move-result v0

    invoke-static {v4, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    div-float v12, v1, v0

    .line 57
    iget-object v0, v7, Ldev/pritam/prism/Glow;->a:[I

    const/16 v1, 0x9

    aget v0, v0, v1

    const/16 v13, 0x8

    if-nez v0, :cond_67

    iget-object v0, v7, Ldev/pritam/prism/Glow;->a:[I

    aget v0, v0, v2

    if-eq v0, v13, :cond_67

    const/4 v0, 0x0

    goto :goto_69

    .line 58
    :cond_67
    move/from16 v0, p5

    :goto_69
    iget-object v1, v7, Ldev/pritam/prism/Glow;->a:[I

    aget v1, v1, v2

    iget v2, v7, Ldev/pritam/prism/Glow;->time:F

    invoke-static {v1, v11, v12, v2, v6}, Ldev/pritam/prism/Lights;->hue(IFFFI)F

    move-result v5

    .line 59
    iget v1, v7, Ldev/pritam/prism/Glow;->touch:F

    mul-float v14, v0, v1

    .line 60
    move-object/from16 v0, p0

    move v1, v11

    move v2, v12

    move/from16 v3, p4

    move v4, v14

    invoke-direct/range {v0 .. v5}, Ldev/pritam/prism/Glow;->power(FFIFF)F

    move-result v15

    .line 61
    invoke-virtual {v7, v11, v12, v6}, Ldev/pritam/prism/Glow;->tint(FFI)I

    move-result v11

    .line 62
    iget-object v0, v7, Ldev/pritam/prism/Glow;->pen:Landroid/graphics/Paint;

    invoke-virtual {v0, v11}, Landroid/graphics/Paint;->setColor(I)V

    .line 63
    iget v0, v7, Ldev/pritam/prism/Glow;->dp:F

    const/high16 v1, 0x40e00000    # 7.0f

    mul-float/2addr v0, v1

    invoke-virtual/range {p3 .. p3}, Landroid/graphics/RectF;->width()F

    move-result v1

    invoke-virtual/range {p3 .. p3}, Landroid/graphics/RectF;->height()F

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const v2, 0x3e851eb8    # 0.26f

    mul-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 64
    iget-object v1, v7, Ldev/pritam/prism/Glow;->a:[I

    const/4 v2, 0x4

    aget v1, v1, v2

    if-lez v1, :cond_d4

    .line 65
    iget-object v1, v7, Ldev/pritam/prism/Glow;->pen:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 66
    iget-object v1, v7, Ldev/pritam/prism/Glow;->pen:Landroid/graphics/Paint;

    iget-object v3, v7, Ldev/pritam/prism/Glow;->a:[I

    aget v3, v3, v2

    int-to-float v3, v3

    mul-float/2addr v3, v15

    iget-object v4, v7, Ldev/pritam/prism/Glow;->a:[I

    aget v4, v4, v10

    int-to-float v4, v4

    mul-float/2addr v3, v4

    const v4, 0x3ab78034    # 0.0014f

    mul-float/2addr v3, v4

    float-to-int v3, v3

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 67
    iget-object v1, v7, Ldev/pritam/prism/Glow;->pen:Landroid/graphics/Paint;

    invoke-virtual {v8, v9, v0, v0, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 68
    iget-object v0, v7, Ldev/pritam/prism/Glow;->pen:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 70
    :cond_d4
    invoke-virtual/range {p3 .. p3}, Landroid/graphics/RectF;->width()F

    move-result v0

    iget-object v1, v7, Ldev/pritam/prism/Glow;->a:[I

    const/4 v3, 0x6

    aget v1, v1, v3

    int-to-float v1, v1

    const v3, 0x3b30f27c    # 0.0027f

    mul-float/2addr v1, v3

    const v3, 0x3e23d70a    # 0.16f

    add-float/2addr v1, v3

    mul-float/2addr v0, v1

    invoke-virtual/range {p3 .. p3}, Landroid/graphics/RectF;->width()F

    move-result v1

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v1, v3

    iget v3, v7, Ldev/pritam/prism/Glow;->dp:F

    const v4, 0x4019999a    # 2.4f

    mul-float/2addr v3, v4

    sub-float/2addr v1, v3

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v12

    invoke-virtual/range {p3 .. p3}, Landroid/graphics/RectF;->centerX()F

    move-result v16

    iget v0, v9, Landroid/graphics/RectF;->bottom:F

    const v1, 0x4029999a    # 2.65f

    iget v3, v7, Ldev/pritam/prism/Glow;->dp:F

    mul-float/2addr v3, v1

    sub-float v17, v0, v3

    .line 71
    iget-object v0, v7, Ldev/pritam/prism/Glow;->a:[I

    const/4 v1, 0x5

    aget v0, v0, v1

    int-to-float v0, v0

    const v1, 0x3c9ba5e3    # 0.019f

    mul-float/2addr v0, v1

    const v1, 0x3f547ae1    # 0.83f

    add-float/2addr v0, v1

    const v18, 0x3ecccccd    # 0.4f

    mul-float v1, v14, v18

    add-float v19, v0, v1

    .line 72
    iget-object v0, v7, Ldev/pritam/prism/Glow;->a:[I

    aget v0, v0, v2

    if-lez v0, :cond_186

    .line 73
    iget-object v0, v7, Ldev/pritam/prism/Glow;->a:[I

    aget v0, v0, v2

    int-to-float v0, v0

    mul-float/2addr v0, v15

    const v1, 0x3c23d70a    # 0.01f

    mul-float v20, v0, v1

    .line 74
    iget v0, v7, Ldev/pritam/prism/Glow;->dp:F

    const v1, 0x40333333    # 2.8f

    mul-float/2addr v0, v1

    sub-float v3, v17, v0

    const/high16 v0, 0x3f400000    # 0.75f

    mul-float v4, v12, v0

    const/high16 v0, 0x41e00000    # 28.0f

    mul-float v6, v20, v0

    const/high16 v5, 0x41400000    # 12.0f

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, v16

    invoke-direct/range {v0 .. v6}, Ldev/pritam/prism/Glow;->line(Landroid/graphics/Canvas;FFFFF)V

    .line 75
    iget v0, v7, Ldev/pritam/prism/Glow;->dp:F

    const v1, 0x3fa66666    # 1.3f

    mul-float/2addr v0, v1

    sub-float v3, v17, v0

    const v0, 0x3f68f5c3    # 0.91f

    mul-float v4, v12, v0

    const/high16 v0, 0x423c0000    # 47.0f

    mul-float v6, v20, v0

    const/high16 v5, 0x40e00000    # 7.0f

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Ldev/pritam/prism/Glow;->line(Landroid/graphics/Canvas;FFFFF)V

    .line 76
    iget v0, v7, Ldev/pritam/prism/Glow;->dp:F

    const v1, 0x3eb851ec    # 0.36f

    mul-float/2addr v0, v1

    sub-float v3, v17, v0

    const/high16 v0, 0x42a00000    # 80.0f

    mul-float v6, v20, v0

    const/high16 v5, 0x40800000    # 4.0f

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v4, v12

    invoke-direct/range {v0 .. v6}, Ldev/pritam/prism/Glow;->line(Landroid/graphics/Canvas;FFFFF)V

    .line 77
    const/high16 v0, 0x42a60000    # 83.0f

    mul-float v6, v20, v0

    const v5, 0x40066666    # 2.1f

    move-object/from16 v0, p0

    move/from16 v3, v17

    invoke-direct/range {v0 .. v6}, Ldev/pritam/prism/Glow;->line(Landroid/graphics/Canvas;FFFFF)V

    .line 79
    :cond_186
    const v0, 0x3c75c28f    # 0.015f

    cmpl-float v0, v14, v0

    if-lez v0, :cond_1c1

    .line 80
    iget-object v0, v7, Ldev/pritam/prism/Glow;->pen:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, v7, Ldev/pritam/prism/Glow;->pen:Landroid/graphics/Paint;

    const/high16 v1, 0x42200000    # 40.0f

    mul-float/2addr v1, v14

    iget-object v2, v7, Ldev/pritam/prism/Glow;->a:[I

    aget v2, v2, v10

    int-to-float v2, v2

    mul-float/2addr v1, v2

    const/high16 v2, 0x42c80000    # 100.0f

    div-float/2addr v1, v2

    float-to-int v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 81
    iget v0, v7, Ldev/pritam/prism/Glow;->dp:F

    const/high16 v1, 0x41100000    # 9.0f

    mul-float/2addr v0, v1

    invoke-virtual/range {p3 .. p3}, Landroid/graphics/RectF;->width()F

    move-result v1

    mul-float v1, v1, v18

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 82
    iget-object v1, v7, Ldev/pritam/prism/Glow;->pen:Landroid/graphics/Paint;

    invoke-virtual {v8, v9, v0, v0, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget-object v0, v7, Ldev/pritam/prism/Glow;->pen:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 84
    :cond_1c1
    const/high16 v0, 0x437d0000    # 253.0f

    mul-float v6, v15, v0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, v16

    move/from16 v3, v17

    move v4, v12

    move/from16 v5, v19

    invoke-direct/range {v0 .. v6}, Ldev/pritam/prism/Glow;->line(Landroid/graphics/Canvas;FFFFF)V

    .line 85
    const/high16 v0, 0x42600000    # 56.0f

    mul-float/2addr v14, v0

    const/high16 v0, 0x42820000    # 65.0f

    add-float/2addr v14, v0

    float-to-int v0, v14

    .line 86
    iget-object v1, v7, Ldev/pritam/prism/Glow;->pen:Landroid/graphics/Paint;

    shr-int/lit8 v2, v11, 0x10

    const/16 v3, 0xff

    and-int/2addr v2, v3

    add-int/2addr v2, v0

    invoke-static {v3, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    shl-int/lit8 v2, v2, 0x10

    const/high16 v4, -0x1000000

    or-int/2addr v2, v4

    shr-int/lit8 v4, v11, 0x8

    and-int/2addr v4, v3

    add-int/2addr v4, v0

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    shl-int/2addr v4, v13

    or-int/2addr v2, v4

    and-int/lit16 v4, v11, 0xff

    add-int/2addr v4, v0

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v0

    or-int/2addr v0, v2

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 87
    const v0, 0x3f28f5c3    # 0.66f

    mul-float v4, v12, v0

    const v0, 0x3f1eb852    # 0.62f

    mul-float v5, v19, v0

    const/high16 v0, 0x432f0000    # 175.0f

    mul-float v6, v15, v0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, v16

    move/from16 v3, v17

    invoke-direct/range {v0 .. v6}, Ldev/pritam/prism/Glow;->line(Landroid/graphics/Canvas;FFFFF)V

    .line 88
    return-void

    .line 55
    :cond_21a
    :goto_21a
    return-void
.end method

.method tint(FFI)I
    .registers 8

    .line 16
    iget-object v0, p0, Ldev/pritam/prism/Glow;->a:[I

    invoke-direct {p0, v0, p1, p2, p3}, Ldev/pritam/prism/Glow;->shade([IFFI)I

    move-result v0

    .line 17
    iget v1, p0, Ldev/pritam/prism/Glow;->mix:F

    const/high16 v2, 0x3f800000    # 1.0f

    cmpl-float v1, v1, v2

    if-ltz v1, :cond_f

    return v0

    .line 18
    :cond_f
    iget-object v1, p0, Ldev/pritam/prism/Glow;->prev:[I

    invoke-direct {p0, v1, p1, p2, p3}, Ldev/pritam/prism/Glow;->shade([IFFI)I

    move-result p1

    .line 19
    shr-int/lit8 p2, p1, 0x10

    and-int/lit16 p2, p2, 0xff

    int-to-float p2, p2

    iget p3, p0, Ldev/pritam/prism/Glow;->mix:F

    sub-float p3, v2, p3

    mul-float/2addr p2, p3

    shr-int/lit8 p3, v0, 0x10

    and-int/lit16 p3, p3, 0xff

    int-to-float p3, p3

    iget v1, p0, Ldev/pritam/prism/Glow;->mix:F

    mul-float/2addr p3, v1

    add-float/2addr p2, p3

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    .line 20
    shr-int/lit8 p3, p1, 0x8

    and-int/lit16 p3, p3, 0xff

    int-to-float p3, p3

    iget v1, p0, Ldev/pritam/prism/Glow;->mix:F

    sub-float v1, v2, v1

    mul-float/2addr p3, v1

    shr-int/lit8 v1, v0, 0x8

    and-int/lit16 v1, v1, 0xff

    int-to-float v1, v1

    iget v3, p0, Ldev/pritam/prism/Glow;->mix:F

    mul-float/2addr v1, v3

    add-float/2addr p3, v1

    invoke-static {p3}, Ljava/lang/Math;->round(F)I

    move-result p3

    .line 21
    and-int/lit16 p1, p1, 0xff

    int-to-float p1, p1

    iget v1, p0, Ldev/pritam/prism/Glow;->mix:F

    sub-float/2addr v2, v1

    mul-float/2addr p1, v2

    and-int/lit16 v0, v0, 0xff

    int-to-float v0, v0

    iget v1, p0, Ldev/pritam/prism/Glow;->mix:F

    mul-float/2addr v0, v1

    add-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    .line 22
    const/high16 v0, -0x1000000

    shl-int/lit8 p2, p2, 0x10

    or-int/2addr p2, v0

    shl-int/lit8 p3, p3, 0x8

    or-int/2addr p2, p3

    or-int/2addr p1, p2

    return p1
.end method
