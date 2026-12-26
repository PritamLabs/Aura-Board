.class final Ldev/pritam/prism/Studio$Preview;
.super Landroid/view/View;
.source "Studio.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/pritam/prism/Studio;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "Preview"
.end annotation


# instance fields
.field final accent:Ldev/pritam/prism/Accent;

.field final dp:F

.field final frame:Landroid/graphics/RectF;

.field final ink:Landroid/graphics/Paint;

.field last:J

.field final light:Ldev/pritam/prism/Glow;

.field pale:Z

.field final pulses:Ldev/pritam/prism/Pulses;

.field final r:Landroid/graphics/RectF;

.field final synthetic this$0:Ldev/pritam/prism/Studio;

.field x:F

.field y:F


# direct methods
.method constructor <init>(Ldev/pritam/prism/Studio;Landroid/content/Context;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 268
    iput-object p1, p0, Ldev/pritam/prism/Studio$Preview;->this$0:Ldev/pritam/prism/Studio;

    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 265
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Ldev/pritam/prism/Studio$Preview;->ink:Landroid/graphics/Paint;

    .line 266
    const/4 p1, 0x0

    iput-boolean p1, p0, Ldev/pritam/prism/Studio$Preview;->pale:Z

    new-instance p1, Ldev/pritam/prism/Accent;

    invoke-direct {p1}, Ldev/pritam/prism/Accent;-><init>()V

    iput-object p1, p0, Ldev/pritam/prism/Studio$Preview;->accent:Ldev/pritam/prism/Accent;

    .line 267
    new-instance p1, Ldev/pritam/prism/Pulses;

    invoke-direct {p1}, Ldev/pritam/prism/Pulses;-><init>()V

    iput-object p1, p0, Ldev/pritam/prism/Studio$Preview;->pulses:Ldev/pritam/prism/Pulses;

    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Ldev/pritam/prism/Studio$Preview;->frame:Landroid/graphics/RectF;

    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Ldev/pritam/prism/Studio$Preview;->r:Landroid/graphics/RectF;

    const-wide/16 p1, -0xbb8

    iput-wide p1, p0, Ldev/pritam/prism/Studio$Preview;->last:J

    .line 268
    invoke-virtual {p0}, Ldev/pritam/prism/Studio$Preview;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    iput p1, p0, Ldev/pritam/prism/Studio$Preview;->dp:F

    new-instance p1, Ldev/pritam/prism/Glow;

    iget p2, p0, Ldev/pritam/prism/Studio$Preview;->dp:F

    invoke-direct {p1, p2}, Ldev/pritam/prism/Glow;-><init>(F)V

    iput-object p1, p0, Ldev/pritam/prism/Studio$Preview;->light:Ldev/pritam/prism/Glow;

    new-instance p1, Ldev/pritam/prism/Studio$Preview$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Ldev/pritam/prism/Studio$Preview$$ExternalSyntheticLambda0;-><init>(Ldev/pritam/prism/Studio$Preview;)V

    invoke-virtual {p0, p1}, Ldev/pritam/prism/Studio$Preview;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 275
    return-void
.end method


# virtual methods
.method synthetic lambda$new$0$dev-pritam-prism-Studio$Preview(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 7

    .line 269
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v0, 0x1

    if-nez p1, :cond_96

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    iput-wide v1, p0, Ldev/pritam/prism/Studio$Preview;->last:J

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iput p1, p0, Ldev/pritam/prism/Studio$Preview;->x:F

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Ldev/pritam/prism/Studio$Preview;->y:F

    iget-object p1, p0, Ldev/pritam/prism/Studio$Preview;->pulses:Ldev/pritam/prism/Pulses;

    iget p2, p0, Ldev/pritam/prism/Studio$Preview;->x:F

    iget v1, p0, Ldev/pritam/prism/Studio$Preview;->y:F

    iget-wide v2, p0, Ldev/pritam/prism/Studio$Preview;->last:J

    invoke-virtual {p1, p2, v1, v2, v3}, Ldev/pritam/prism/Pulses;->add(FFJ)V

    iget-object p1, p0, Ldev/pritam/prism/Studio$Preview;->accent:Ldev/pritam/prism/Accent;

    iget-object p1, p1, Ldev/pritam/prism/Accent;->flow:Ldev/pritam/prism/Flow;

    iget-wide v1, p0, Ldev/pritam/prism/Studio$Preview;->last:J

    invoke-virtual {p1, v1, v2}, Ldev/pritam/prism/Flow;->tap(J)V

    .line 270
    iget-object p1, p0, Ldev/pritam/prism/Studio$Preview;->this$0:Ldev/pritam/prism/Studio;

    iget-boolean p1, p1, Ldev/pritam/prism/Studio;->haptics:Z

    if-eqz p1, :cond_96

    iget-object p1, p0, Ldev/pritam/prism/Studio$Preview;->frame:Landroid/graphics/RectF;

    iget p2, p0, Ldev/pritam/prism/Studio$Preview;->x:F

    iget v1, p0, Ldev/pritam/prism/Studio$Preview;->y:F

    invoke-virtual {p1, p2, v1}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p1

    if-eqz p1, :cond_96

    .line 271
    iget p1, p0, Ldev/pritam/prism/Studio$Preview;->x:F

    iget-object p2, p0, Ldev/pritam/prism/Studio$Preview;->frame:Landroid/graphics/RectF;

    iget p2, p2, Landroid/graphics/RectF;->left:F

    sub-float/2addr p1, p2

    iget-object p2, p0, Ldev/pritam/prism/Studio$Preview;->frame:Landroid/graphics/RectF;

    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result p2

    div-float/2addr p1, p2

    iget p2, p0, Ldev/pritam/prism/Studio$Preview;->y:F

    iget-object v1, p0, Ldev/pritam/prism/Studio$Preview;->frame:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    sub-float/2addr p2, v1

    iget-object v1, p0, Ldev/pritam/prism/Studio$Preview;->frame:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v1

    div-float/2addr p2, v1

    .line 272
    const/high16 v1, 0x3f400000    # 0.75f

    cmpl-float v2, p2, v1

    if-ltz v2, :cond_73

    const v3, 0x3e8a3d71    # 0.27f

    cmpl-float v3, p1, v3

    if-ltz v3, :cond_73

    const v3, 0x3f3ae148    # 0.73f

    cmpg-float v3, p1, v3

    if-gez v3, :cond_73

    invoke-static {p0, v0}, Ldev/pritam/prism/Accent;->feedback(Landroid/view/View;I)V

    goto :goto_96

    .line 273
    :cond_73
    if-ltz v2, :cond_81

    const v2, 0x3f547ae1    # 0.83f

    cmpl-float v2, p1, v2

    if-ltz v2, :cond_81

    const/4 p1, 0x2

    invoke-static {p0, p1}, Ldev/pritam/prism/Accent;->feedback(Landroid/view/View;I)V

    goto :goto_96

    .line 274
    :cond_81
    const/high16 v2, 0x3f000000    # 0.5f

    cmpl-float v2, p2, v2

    if-ltz v2, :cond_96

    cmpg-float p2, p2, v1

    if-gez p2, :cond_96

    const p2, 0x3f59999a    # 0.85f

    cmpl-float p1, p1, p2

    if-ltz p1, :cond_96

    const/4 p1, 0x3

    invoke-static {p0, p1}, Ldev/pritam/prism/Accent;->feedback(Landroid/view/View;I)V

    .line 275
    :cond_96
    :goto_96
    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 33

    .line 277
    move-object/from16 v0, p0

    move-object/from16 v11, p1

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v12

    invoke-virtual/range {p0 .. p0}, Ldev/pritam/prism/Studio$Preview;->getWidth()I

    move-result v7

    invoke-virtual/range {p0 .. p0}, Ldev/pritam/prism/Studio$Preview;->getHeight()I

    move-result v1

    const/4 v14, 0x1

    if-ge v7, v14, :cond_14

    return-void

    .line 278
    :cond_14
    iget-boolean v2, v0, Ldev/pritam/prism/Studio$Preview;->pale:Z

    if-eqz v2, :cond_1c

    const v2, -0x201a11

    goto :goto_1f

    :cond_1c
    const v2, -0xf2f1ed

    :goto_1f
    invoke-virtual {v11, v2}, Landroid/graphics/Canvas;->drawColor(I)V

    iget-object v2, v0, Ldev/pritam/prism/Studio$Preview;->frame:Landroid/graphics/RectF;

    iget v3, v0, Ldev/pritam/prism/Studio$Preview;->dp:F

    const/high16 v15, 0x40400000    # 3.0f

    mul-float/2addr v3, v15

    iget v4, v0, Ldev/pritam/prism/Studio$Preview;->dp:F

    const/high16 v5, 0x40e00000    # 7.0f

    mul-float/2addr v4, v5

    int-to-float v6, v7

    iget v8, v0, Ldev/pritam/prism/Studio$Preview;->dp:F

    mul-float/2addr v8, v15

    sub-float v8, v6, v8

    int-to-float v1, v1

    iget v9, v0, Ldev/pritam/prism/Studio$Preview;->dp:F

    mul-float/2addr v9, v5

    sub-float v5, v1, v9

    invoke-virtual {v2, v3, v4, v8, v5}, Landroid/graphics/RectF;->set(FFFF)V

    iget-wide v2, v0, Ldev/pritam/prism/Studio$Preview;->last:J

    sub-long v2, v12, v2

    const-wide/16 v4, 0x640

    cmp-long v2, v2, v4

    const/16 v10, 0x8

    const/high16 v16, 0x3f000000    # 0.5f

    const/16 v17, 0x0

    if-lez v2, :cond_60

    iget-object v2, v0, Ldev/pritam/prism/Studio$Preview;->this$0:Ldev/pritam/prism/Studio;

    iget-object v2, v2, Ldev/pritam/prism/Studio;->a:[I

    aget v2, v2, v17

    if-ne v2, v10, :cond_60

    iget-object v2, v0, Ldev/pritam/prism/Studio$Preview;->pulses:Ldev/pritam/prism/Pulses;

    mul-float v6, v6, v16

    mul-float v1, v1, v16

    invoke-virtual {v2, v6, v1, v12, v13}, Ldev/pritam/prism/Pulses;->add(FFJ)V

    iput-wide v12, v0, Ldev/pritam/prism/Studio$Preview;->last:J

    :cond_60
    iget-object v1, v0, Ldev/pritam/prism/Studio$Preview;->accent:Ldev/pritam/prism/Accent;

    iget-object v2, v0, Ldev/pritam/prism/Studio$Preview;->this$0:Ldev/pritam/prism/Studio;

    iget-object v2, v2, Ldev/pritam/prism/Studio;->host:Landroid/app/Activity;

    iget-object v3, v0, Ldev/pritam/prism/Studio$Preview;->this$0:Ldev/pritam/prism/Studio;

    iget-object v3, v3, Ldev/pritam/prism/Studio;->a:[I

    iget-object v4, v0, Ldev/pritam/prism/Studio$Preview;->this$0:Ldev/pritam/prism/Studio;

    iget-boolean v6, v4, Ldev/pritam/prism/Studio;->breathing:Z

    move-wide v4, v12

    invoke-virtual/range {v1 .. v6}, Ldev/pritam/prism/Accent;->settings(Landroid/content/Context;[IJZ)[I

    move-result-object v18

    iget-object v1, v0, Ldev/pritam/prism/Studio$Preview;->light:Ldev/pritam/prism/Glow;

    iget-object v3, v0, Ldev/pritam/prism/Studio$Preview;->frame:Landroid/graphics/RectF;

    iget-object v9, v0, Ldev/pritam/prism/Studio$Preview;->pulses:Ldev/pritam/prism/Pulses;

    iget-object v2, v0, Ldev/pritam/prism/Studio$Preview;->accent:Ldev/pritam/prism/Accent;

    iget-object v8, v2, Ldev/pritam/prism/Accent;->flow:Ldev/pritam/prism/Flow;

    const/16 v19, 0x0

    move-object/from16 v2, p1

    move v4, v7

    move-object/from16 v5, v18

    move-wide v6, v12

    move-object/from16 v20, v8

    move/from16 v8, v19

    move-object/from16 v10, v20

    invoke-virtual/range {v1 .. v10}, Ldev/pritam/prism/Glow;->begin(Landroid/graphics/Canvas;Landroid/graphics/RectF;I[IJZLdev/pritam/prism/Pulses;Ldev/pritam/prism/Flow;)V

    .line 279
    iget-object v1, v0, Ldev/pritam/prism/Studio$Preview;->frame:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    const/high16 v2, 0x41200000    # 10.0f

    div-float v8, v1, v2

    iget-object v1, v0, Ldev/pritam/prism/Studio$Preview;->frame:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v1

    const/high16 v2, 0x40800000    # 4.0f

    div-float v9, v1, v2

    .line 280
    iget v1, v0, Ldev/pritam/prism/Studio$Preview;->dp:F

    const/high16 v10, 0x40000000    # 2.0f

    mul-float/2addr v1, v10

    cmpg-float v1, v8, v1

    if-ltz v1, :cond_239

    iget v1, v0, Ldev/pritam/prism/Studio$Preview;->dp:F

    mul-float/2addr v1, v15

    cmpg-float v1, v9, v1

    if-gez v1, :cond_b4

    goto/16 :goto_239

    .line 281
    :cond_b4
    iget-object v1, v0, Ldev/pritam/prism/Studio$Preview;->ink:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 282
    nop

    .line 283
    move/from16 v1, v17

    move v15, v1

    :goto_bf
    const/4 v2, 0x4

    if-ge v15, v2, :cond_227

    .line 284
    iget-object v2, v0, Ldev/pritam/prism/Studio$Preview;->frame:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    if-ne v15, v14, :cond_cb

    mul-float v3, v8, v16

    goto :goto_cc

    :cond_cb
    const/4 v3, 0x0

    :goto_cc
    add-float/2addr v2, v3

    iget-object v3, v0, Ldev/pritam/prism/Studio$Preview;->frame:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    int-to-float v4, v15

    mul-float/2addr v4, v9

    add-float v7, v3, v4

    .line 285
    move/from16 v19, v1

    move/from16 v6, v17

    :goto_d9
    sget-object v1, Ldev/pritam/prism/Looks;->rows:[[Ljava/lang/String;

    aget-object v1, v1, v15

    array-length v1, v1

    if-ge v6, v1, :cond_219

    .line 286
    invoke-static {v15, v6}, Ldev/pritam/prism/Looks;->units(II)F

    move-result v1

    mul-float/2addr v1, v8

    add-float v4, v2, v1

    .line 287
    iget-object v1, v0, Ldev/pritam/prism/Studio$Preview;->r:Landroid/graphics/RectF;

    add-float v3, v7, v9

    invoke-virtual {v1, v2, v7, v4, v3}, Landroid/graphics/RectF;->set(FFFF)V

    .line 288
    iget-object v1, v0, Ldev/pritam/prism/Studio$Preview;->r:Landroid/graphics/RectF;

    iget v2, v0, Ldev/pritam/prism/Studio$Preview;->dp:F

    mul-float/2addr v2, v10

    const v3, 0x3d8f5c29    # 0.07f

    mul-float v5, v8, v3

    invoke-static {v2, v5}, Ljava/lang/Math;->min(FF)F

    move-result v2

    const v5, 0x40266666    # 2.6f

    iget v10, v0, Ldev/pritam/prism/Studio$Preview;->dp:F

    mul-float/2addr v10, v5

    mul-float/2addr v3, v9

    invoke-static {v10, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-virtual {v1, v2, v3}, Landroid/graphics/RectF;->inset(FF)V

    .line 289
    const/4 v10, 0x3

    const/4 v5, 0x2

    if-eq v15, v10, :cond_11c

    if-ne v15, v5, :cond_117

    if-eqz v6, :cond_11c

    const/16 v3, 0x8

    if-ne v6, v3, :cond_119

    goto :goto_11e

    :cond_117
    const/16 v3, 0x8

    :cond_119
    move/from16 v21, v17

    goto :goto_120

    :cond_11c
    const/16 v3, 0x8

    :goto_11e
    move/from16 v21, v14

    .line 290
    :goto_120
    iget-object v1, v0, Ldev/pritam/prism/Studio$Preview;->ink:Landroid/graphics/Paint;

    iget-boolean v2, v0, Ldev/pritam/prism/Studio$Preview;->pale:Z

    if-eqz v2, :cond_130

    if-eqz v21, :cond_12c

    const v2, -0x332a13

    goto :goto_139

    :cond_12c
    const v2, -0x50401

    goto :goto_139

    :cond_130
    if-eqz v21, :cond_136

    const v2, -0xd3d1c7

    goto :goto_139

    :cond_136
    const v2, -0xdddcd4

    :goto_139
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 291
    iget-object v1, v0, Ldev/pritam/prism/Studio$Preview;->r:Landroid/graphics/RectF;

    iget v2, v0, Ldev/pritam/prism/Studio$Preview;->dp:F

    const/high16 v22, 0x40a00000    # 5.0f

    mul-float v2, v2, v22

    iget v3, v0, Ldev/pritam/prism/Studio$Preview;->dp:F

    mul-float v3, v3, v22

    iget-object v14, v0, Ldev/pritam/prism/Studio$Preview;->ink:Landroid/graphics/Paint;

    invoke-virtual {v11, v1, v2, v3, v14}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 292
    iget-object v14, v0, Ldev/pritam/prism/Studio$Preview;->light:Ldev/pritam/prism/Glow;

    iget-object v3, v0, Ldev/pritam/prism/Studio$Preview;->frame:Landroid/graphics/RectF;

    iget-object v2, v0, Ldev/pritam/prism/Studio$Preview;->r:Landroid/graphics/RectF;

    add-int/lit8 v24, v19, 0x1

    iget-object v1, v0, Ldev/pritam/prism/Studio$Preview;->pulses:Ldev/pritam/prism/Pulses;

    iget-object v10, v0, Ldev/pritam/prism/Studio$Preview;->r:Landroid/graphics/RectF;

    invoke-virtual {v10}, Landroid/graphics/RectF;->centerX()F

    move-result v10

    iget-object v5, v0, Ldev/pritam/prism/Studio$Preview;->r:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->centerY()F

    move-result v5

    move-object/from16 v26, v2

    iget-object v2, v0, Ldev/pritam/prism/Studio$Preview;->frame:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v27

    iget-object v2, v0, Ldev/pritam/prism/Studio$Preview;->this$0:Ldev/pritam/prism/Studio;

    iget-object v2, v2, Ldev/pritam/prism/Studio;->a:[I

    const/16 v25, 0x2

    aget v28, v2, v25

    move v2, v10

    move-object v10, v3

    const/16 v23, 0x8

    move v3, v5

    move/from16 v11, v25

    move/from16 v25, v4

    move-wide v4, v12

    move-wide/from16 v29, v12

    move v12, v6

    move/from16 v6, v27

    move v13, v7

    move/from16 v7, v28

    invoke-virtual/range {v1 .. v7}, Ldev/pritam/prism/Pulses;->level(FFJFI)F

    move-result v6

    move-object v1, v14

    move-object/from16 v2, p1

    move-object v3, v10

    move-object/from16 v4, v26

    move/from16 v5, v19

    invoke-virtual/range {v1 .. v6}, Ldev/pritam/prism/Glow;->key(Landroid/graphics/Canvas;Landroid/graphics/RectF;Landroid/graphics/RectF;IF)V

    .line 293
    const/4 v1, 0x3

    if-ne v15, v1, :cond_1ac

    if-ne v12, v11, :cond_1ac

    iget-object v1, v0, Ldev/pritam/prism/Studio$Preview;->accent:Ldev/pritam/prism/Accent;

    iget-object v3, v0, Ldev/pritam/prism/Studio$Preview;->r:Landroid/graphics/RectF;

    iget v4, v0, Ldev/pritam/prism/Studio$Preview;->dp:F

    iget-object v2, v0, Ldev/pritam/prism/Studio$Preview;->this$0:Ldev/pritam/prism/Studio;

    iget-boolean v6, v2, Ldev/pritam/prism/Studio;->sweep:Z

    iget-object v7, v0, Ldev/pritam/prism/Studio$Preview;->light:Ldev/pritam/prism/Glow;

    move-object/from16 v2, p1

    move-object/from16 v5, v18

    invoke-virtual/range {v1 .. v7}, Ldev/pritam/prism/Accent;->space(Landroid/graphics/Canvas;Landroid/graphics/RectF;F[IZLdev/pritam/prism/Glow;)V

    .line 294
    :cond_1ac
    iget-object v1, v0, Ldev/pritam/prism/Studio$Preview;->ink:Landroid/graphics/Paint;

    iget v2, v0, Ldev/pritam/prism/Studio$Preview;->dp:F

    if-eqz v21, :cond_1b5

    const/16 v3, 0xc

    goto :goto_1b7

    :cond_1b5
    const/16 v3, 0x10

    :goto_1b7
    int-to-float v3, v3

    mul-float/2addr v2, v3

    const v3, 0x3ee147ae    # 0.44f

    mul-float/2addr v3, v9

    const v4, 0x3f170a3d    # 0.59f

    mul-float/2addr v4, v8

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 295
    iget-object v1, v0, Ldev/pritam/prism/Studio$Preview;->ink:Landroid/graphics/Paint;

    iget-boolean v2, v0, Ldev/pritam/prism/Studio$Preview;->pale:Z

    if-eqz v2, :cond_1d6

    const v2, -0xece6d9

    goto :goto_1d9

    :cond_1d6
    const v2, -0xc0901

    :goto_1d9
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 296
    sget-object v1, Ldev/pritam/prism/Looks;->rows:[[Ljava/lang/String;

    aget-object v1, v1, v15

    aget-object v1, v1, v12

    iget-object v2, v0, Ldev/pritam/prism/Studio$Preview;->r:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    iget-object v3, v0, Ldev/pritam/prism/Studio$Preview;->r:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    iget-object v4, v0, Ldev/pritam/prism/Studio$Preview;->ink:Landroid/graphics/Paint;

    invoke-virtual {v4}, Landroid/graphics/Paint;->ascent()F

    move-result v4

    iget-object v5, v0, Ldev/pritam/prism/Studio$Preview;->ink:Landroid/graphics/Paint;

    invoke-virtual {v5}, Landroid/graphics/Paint;->descent()F

    move-result v5

    add-float/2addr v4, v5

    mul-float v4, v4, v16

    sub-float/2addr v3, v4

    const v4, 0x3d6147ae    # 0.055f

    mul-float/2addr v4, v9

    sub-float/2addr v3, v4

    iget-object v4, v0, Ldev/pritam/prism/Studio$Preview;->ink:Landroid/graphics/Paint;

    move-object/from16 v5, p1

    invoke-virtual {v5, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 285
    add-int/lit8 v6, v12, 0x1

    move-object v11, v5

    move v7, v13

    move/from16 v19, v24

    move/from16 v2, v25

    move-wide/from16 v12, v29

    const/high16 v10, 0x40000000    # 2.0f

    const/4 v14, 0x1

    goto/16 :goto_d9

    .line 283
    :cond_219
    move-object v5, v11

    move-wide/from16 v29, v12

    const/16 v23, 0x8

    add-int/lit8 v15, v15, 0x1

    move/from16 v1, v19

    const/high16 v10, 0x40000000    # 2.0f

    const/4 v14, 0x1

    goto/16 :goto_bf

    .line 299
    :cond_227
    invoke-virtual/range {p0 .. p0}, Ldev/pritam/prism/Studio$Preview;->isShown()Z

    move-result v1

    if-eqz v1, :cond_238

    invoke-virtual/range {p0 .. p0}, Ldev/pritam/prism/Studio$Preview;->getWindowVisibility()I

    move-result v1

    if-nez v1, :cond_238

    const-wide/16 v1, 0x20

    invoke-virtual {v0, v1, v2}, Ldev/pritam/prism/Studio$Preview;->postInvalidateDelayed(J)V

    .line 300
    :cond_238
    return-void

    .line 280
    :cond_239
    :goto_239
    return-void
.end method
