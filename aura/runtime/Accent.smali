.class final Ldev/pritam/prism/Accent;
.super Ljava/lang/Object;
.source "Accent.java"


# instance fields
.field adaptive:Z

.field final flow:Ldev/pritam/prism/Flow;

.field logo:Z

.field final mark:Landroid/graphics/Path;

.field final p:Landroid/graphics/Paint;

.field poll:J

.field power:F

.field saver:Z


# direct methods
.method constructor <init>()V
    .registers 9

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    new-instance v0, Ldev/pritam/prism/Flow;

    invoke-direct {v0}, Ldev/pritam/prism/Flow;-><init>()V

    iput-object v0, p0, Ldev/pritam/prism/Accent;->flow:Ldev/pritam/prism/Flow;

    .line 8
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Ldev/pritam/prism/Accent;->p:Landroid/graphics/Paint;

    .line 9
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Ldev/pritam/prism/Accent;->mark:Landroid/graphics/Path;

    .line 10
    const-wide/16 v2, -0x1

    iput-wide v2, p0, Ldev/pritam/prism/Accent;->poll:J

    .line 11
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Ldev/pritam/prism/Accent;->power:F

    .line 12
    iput-boolean v1, p0, Ldev/pritam/prism/Accent;->adaptive:Z

    iput-boolean v1, p0, Ldev/pritam/prism/Accent;->saver:Z

    iput-boolean v1, p0, Ldev/pritam/prism/Accent;->logo:Z

    .line 14
    iget-object v0, p0, Ldev/pritam/prism/Accent;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 15
    iget-object v0, p0, Ldev/pritam/prism/Accent;->mark:Landroid/graphics/Path;

    const/4 v1, 0x0

    const/high16 v2, 0x40400000    # 3.0f

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    iget-object v0, p0, Ldev/pritam/prism/Accent;->mark:Landroid/graphics/Path;

    invoke-virtual {v0, v2, v1}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v0, p0, Ldev/pritam/prism/Accent;->mark:Landroid/graphics/Path;

    const/high16 v3, 0x41200000    # 10.0f

    invoke-virtual {v0, v3, v1}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v0, p0, Ldev/pritam/prism/Accent;->mark:Landroid/graphics/Path;

    const/high16 v4, 0x41500000    # 13.0f

    invoke-virtual {v0, v4, v2}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v0, p0, Ldev/pritam/prism/Accent;->mark:Landroid/graphics/Path;

    const/high16 v5, 0x40c00000    # 6.0f

    invoke-virtual {v0, v4, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 16
    iget-object v0, p0, Ldev/pritam/prism/Accent;->mark:Landroid/graphics/Path;

    const/high16 v4, 0x41100000    # 9.0f

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v0, p0, Ldev/pritam/prism/Accent;->mark:Landroid/graphics/Path;

    invoke-virtual {v0, v2, v4}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v0, p0, Ldev/pritam/prism/Accent;->mark:Landroid/graphics/Path;

    const/high16 v6, 0x41400000    # 12.0f

    invoke-virtual {v0, v2, v6}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v0, p0, Ldev/pritam/prism/Accent;->mark:Landroid/graphics/Path;

    const/high16 v6, 0x41700000    # 15.0f

    invoke-virtual {v0, v1, v6}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v0, p0, Ldev/pritam/prism/Accent;->mark:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    .line 17
    iget-object v0, p0, Ldev/pritam/prism/Accent;->mark:Landroid/graphics/Path;

    invoke-virtual {v0, v2, v2}, Landroid/graphics/Path;->moveTo(FF)V

    iget-object v0, p0, Ldev/pritam/prism/Accent;->mark:Landroid/graphics/Path;

    invoke-virtual {v0, v2, v5}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v0, p0, Ldev/pritam/prism/Accent;->mark:Landroid/graphics/Path;

    invoke-virtual {v0, v4, v5}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v0, p0, Ldev/pritam/prism/Accent;->mark:Landroid/graphics/Path;

    const/high16 v1, 0x40a00000    # 5.0f

    invoke-virtual {v0, v3, v1}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v0, p0, Ldev/pritam/prism/Accent;->mark:Landroid/graphics/Path;

    const/high16 v1, 0x40800000    # 4.0f

    invoke-virtual {v0, v3, v1}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v0, p0, Ldev/pritam/prism/Accent;->mark:Landroid/graphics/Path;

    invoke-virtual {v0, v4, v2}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v0, p0, Ldev/pritam/prism/Accent;->mark:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    .line 18
    iget-object v0, p0, Ldev/pritam/prism/Accent;->mark:Landroid/graphics/Path;

    sget-object v1, Landroid/graphics/Path$FillType;->EVEN_ODD:Landroid/graphics/Path$FillType;

    invoke-virtual {v0, v1}, Landroid/graphics/Path;->setFillType(Landroid/graphics/Path$FillType;)V

    .line 19
    const/4 v0, 0x0

    :goto_9e
    const/4 v1, 0x3

    if-ge v0, v1, :cond_b7

    iget-object v2, p0, Ldev/pritam/prism/Accent;->mark:Landroid/graphics/Path;

    mul-int/lit8 v1, v0, 0x3

    add-int/lit8 v3, v1, 0x5

    int-to-float v3, v3

    add-int/lit8 v1, v1, 0x7

    int-to-float v5, v1

    const/high16 v6, 0x41500000    # 13.0f

    sget-object v7, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    const/high16 v4, 0x41300000    # 11.0f

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Path;->addRect(FFFFLandroid/graphics/Path$Direction;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_9e

    .line 20
    :cond_b7
    return-void
.end method

.method static feedback(Landroid/view/View;I)V
    .registers 4

    .line 36

    .line 37
    :cond_3
    const/4 v0, 0x1

    if-ne p1, v0, :cond_8

    const/4 v0, 0x4

    goto :goto_d

    .line 38
    :cond_8
    const/4 v1, 0x2

    if-ne p1, v1, :cond_c

    goto :goto_d

    :cond_c
    const/4 v0, 0x3

    :goto_d
    nop

    .line 39
    :try_start_e
    const/4 v1, 0x1
    invoke-virtual {p0, v0, v1}, Landroid/view/View;->performHapticFeedback(II)Z
    :try_end_11
    .catch Ljava/lang/RuntimeException; {:try_start_e .. :try_end_11} :catch_12

    goto :goto_13

    :catch_12
    move-exception p0

    .line 40
    :goto_13
    return-void
.end method


# virtual methods
.method settings(Landroid/content/Context;[IJZ)[I
    .registers 15

    .line 26
    iget-boolean v0, p0, Ldev/pritam/prism/Accent;->saver:Z

    const/high16 v1, 0x3f800000    # 1.0f

    if-eqz v0, :cond_3d

    iget-wide v2, p0, Ldev/pritam/prism/Accent;->poll:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-ltz v0, :cond_18

    iget-wide v2, p0, Ldev/pritam/prism/Accent;->poll:J

    sub-long v2, p3, v2

    const-wide/16 v4, 0x7530

    cmp-long v0, v2, v4

    if-lez v0, :cond_3d

    .line 27
    :cond_18
    iput-wide p3, p0, Ldev/pritam/prism/Accent;->poll:J

    .line 29
    :try_start_1a
    const-class v0, Landroid/os/BatteryManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/BatteryManager;

    const/4 v2, 0x4

    invoke-virtual {v0, v2}, Landroid/os/BatteryManager;->getIntProperty(I)I

    move-result v0

    .line 30
    const-class v2, Landroid/os/PowerManager;

    invoke-virtual {p1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/PowerManager;

    invoke-virtual {p1}, Landroid/os/PowerManager;->isPowerSaveMode()Z

    move-result p1

    invoke-static {v0, p1}, Ldev/pritam/prism/Flow;->dim(IZ)F

    move-result p1

    iput p1, p0, Ldev/pritam/prism/Accent;->power:F
    :try_end_39
    .catch Ljava/lang/RuntimeException; {:try_start_1a .. :try_end_39} :catch_3a

    .line 31
    goto :goto_3d

    :catch_3a
    move-exception p1

    iput v1, p0, Ldev/pritam/prism/Accent;->power:F

    .line 33
    :cond_3d
    :goto_3d
    iget-object v2, p0, Ldev/pritam/prism/Accent;->flow:Ldev/pritam/prism/Flow;

    iget-boolean v7, p0, Ldev/pritam/prism/Accent;->adaptive:Z

    iget-boolean p1, p0, Ldev/pritam/prism/Accent;->saver:Z

    if-eqz p1, :cond_47

    iget v1, p0, Ldev/pritam/prism/Accent;->power:F

    :cond_47
    move v8, v1

    move-object v3, p2

    move-wide v4, p3

    move v6, p5

    invoke-virtual/range {v2 .. v8}, Ldev/pritam/prism/Flow;->tick([IJZZF)[I

    move-result-object p1

    return-object p1
.end method

.method setup(Landroid/content/SharedPreferences;)V
    .registers 4

    .line 22
    const-string v0, "adaptive21"

    const/4 v1, 0x1

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ldev/pritam/prism/Accent;->adaptive:Z

    const-string v0, "battery21"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ldev/pritam/prism/Accent;->saver:Z

    const-string v0, "logo21"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Ldev/pritam/prism/Accent;->logo:Z

    .line 23
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Ldev/pritam/prism/Accent;->poll:J

    .line 24
    return-void
.end method

.method space(Landroid/graphics/Canvas;Landroid/graphics/RectF;F[IZLdev/pritam/prism/Glow;)V
    .registers 16

    .line 42
    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result v0

    const/high16 v1, 0x41c80000    # 25.0f

    mul-float/2addr v1, p3

    cmpg-float v0, v0, v1

    if-gez v0, :cond_c

    return-void

    .line 43
    :cond_c
    iget-boolean v0, p0, Ldev/pritam/prism/Accent;->logo:Z

    if-eqz v0, :cond_69

    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result v0

    const/high16 v1, 0x42800000    # 64.0f

    mul-float/2addr v1, p3

    cmpl-float v0, v0, v1

    if-lez v0, :cond_69

    .line 44
    const/high16 v0, 0x41500000    # 13.0f

    mul-float/2addr v0, p3

    invoke-virtual {p2}, Landroid/graphics/RectF;->height()F

    move-result v1

    const v2, 0x3eb851ec    # 0.36f

    mul-float/2addr v1, v2

    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result v2

    const v3, 0x3de147ae    # 0.11f

    mul-float/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 45
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v1

    iget v2, p2, Landroid/graphics/RectF;->left:F

    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result v3

    const v4, 0x3dae147b    # 0.085f

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    invoke-virtual {p2}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    const v4, 0x3f0a3d71    # 0.54f

    mul-float/2addr v4, v0

    sub-float/2addr v3, v4

    invoke-virtual {p1, v2, v3}, Landroid/graphics/Canvas;->translate(FF)V

    .line 46
    const/high16 v2, 0x41700000    # 15.0f

    div-float/2addr v0, v2

    invoke-virtual {p1, v0, v0}, Landroid/graphics/Canvas;->scale(FF)V

    iget-object v0, p0, Ldev/pritam/prism/Accent;->p:Landroid/graphics/Paint;

    const v2, -0x62374801

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Ldev/pritam/prism/Accent;->mark:Landroid/graphics/Path;

    iget-object v2, p0, Ldev/pritam/prism/Accent;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 48
    :cond_69
    if-eqz p5, :cond_13c

    const/4 p5, 0x0

    aget p5, p4, p5

    const/16 v0, 0xc

    if-eq p5, v0, :cond_13c

    const/4 p5, 0x7

    aget p5, p4, p5

    const/4 v0, 0x2

    if-eq p5, v0, :cond_13c

    const/4 p5, 0x3

    aget v1, p4, p5

    if-nez v1, :cond_7f

    goto/16 :goto_13c

    .line 49
    :cond_7f
    iget v1, p2, Landroid/graphics/RectF;->bottom:F

    const v2, 0x402ccccd    # 2.7f

    mul-float/2addr v2, p3

    sub-float/2addr v1, v2

    .line 50
    invoke-virtual {p2}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    const v3, 0x3eae147b    # 0.34f

    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result v4

    mul-float/2addr v4, v3

    iget-object v3, p0, Ldev/pritam/prism/Accent;->flow:Ldev/pritam/prism/Flow;

    iget v3, v3, Ldev/pritam/prism/Flow;->travel:F

    float-to-double v5, v3

    const-wide v7, 0x401921fb53c8d4f1L    # 6.2831853

    mul-double/2addr v5, v7

    invoke-static {v5, v6}, Ljava/lang/Math;->cos(D)D

    move-result-wide v5

    double-to-float v3, v5

    mul-float/2addr v4, v3

    sub-float/2addr v2, v4

    .line 51
    const/high16 v3, 0x41200000    # 10.0f

    mul-float/2addr v3, p3

    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result p2

    const v4, 0x3d9db22d    # 0.077f

    mul-float/2addr p2, v4

    invoke-static {v3, p2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    .line 52
    iget-object v3, p0, Ldev/pritam/prism/Accent;->p:Landroid/graphics/Paint;

    const v4, 0x3f6e147b    # 0.93f

    const/16 v5, 0x1e

    const/high16 v6, 0x3f000000    # 0.5f

    invoke-virtual {p6, v6, v4, v5}, Ldev/pritam/prism/Glow;->tint(FFI)I

    move-result p6

    invoke-virtual {v3, p6}, Landroid/graphics/Paint;->setColor(I)V

    .line 53
    aget p6, p4, p5

    int-to-float p6, p6

    const v3, 0x3c23d70a    # 0.01f

    mul-float/2addr p6, v3

    .line 54
    nop

    :goto_cb
    const v3, 0x3ef5c28f    # 0.48f

    const/4 v4, 0x1

    if-lt p5, v4, :cond_111

    .line 55
    int-to-float v5, p5

    const v6, 0x3ea3d70a    # 0.32f

    mul-float/2addr v6, v5

    add-float/2addr v6, v3

    mul-float/2addr v6, p2

    .line 56
    iget-object v3, p0, Ldev/pritam/prism/Accent;->p:Landroid/graphics/Paint;

    if-ne p5, v4, :cond_df

    const/high16 v4, 0x43340000    # 180.0f

    goto :goto_ed

    :cond_df
    if-ne p5, v0, :cond_e5

    const v4, 0x3f3d70a4    # 0.74f

    goto :goto_e8

    :cond_e5
    const v4, 0x3e851eb8    # 0.26f

    :goto_e8
    const/4 v7, 0x4

    aget v7, p4, v7

    int-to-float v7, v7

    mul-float/2addr v4, v7

    :goto_ed
    mul-float/2addr v4, p6

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 57
    iget-object v3, p0, Ldev/pritam/prism/Accent;->p:Landroid/graphics/Paint;

    const v4, 0x3fa8f5c3    # 1.32f

    mul-float/2addr v5, v4

    const v4, 0x3f99999a    # 1.2f

    add-float/2addr v5, v4

    mul-float/2addr v5, p3

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 58
    sub-float v4, v2, v6

    add-float/2addr v6, v2

    iget-object v8, p0, Ldev/pritam/prism/Accent;->p:Landroid/graphics/Paint;

    move-object v3, p1

    move v5, v1

    move v7, v1

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 54
    add-int/lit8 p5, p5, -0x1

    goto :goto_cb

    .line 60
    :cond_111
    iget-object p4, p0, Ldev/pritam/prism/Accent;->p:Landroid/graphics/Paint;

    const p5, -0xf1501

    invoke-virtual {p4, p5}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p4, p0, Ldev/pritam/prism/Accent;->p:Landroid/graphics/Paint;

    const/high16 p5, 0x431b0000    # 155.0f

    mul-float/2addr p6, p5

    invoke-static {p6}, Ljava/lang/Math;->round(F)I

    move-result p5

    invoke-virtual {p4, p5}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object p4, p0, Ldev/pritam/prism/Accent;->p:Landroid/graphics/Paint;

    const p5, 0x3f933333    # 1.15f

    mul-float/2addr p3, p5

    invoke-virtual {p4, p3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 61
    mul-float/2addr p2, v3

    sub-float v4, v2, p2

    add-float v6, v2, p2

    iget-object v8, p0, Ldev/pritam/prism/Accent;->p:Landroid/graphics/Paint;

    move-object v3, p1

    move v5, v1

    move v7, v1

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 62
    return-void

    .line 48
    :cond_13c
    :goto_13c
    return-void
.end method
