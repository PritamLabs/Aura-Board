.class final Ldev/pritam/prism/Studio$Sample;
.super Landroid/view/View;
.source "Studio.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldev/pritam/prism/Studio;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "Sample"
.end annotation


# instance fields
.field final brush:Landroid/graphics/Paint;

.field final key:Landroid/graphics/RectF;

.field final scheme:[I

.field final synthetic this$0:Ldev/pritam/prism/Studio;


# direct methods
.method constructor <init>(Ldev/pritam/prism/Studio;I)V
    .registers 4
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

    .line 166
    iput-object p1, p0, Ldev/pritam/prism/Studio$Sample;->this$0:Ldev/pritam/prism/Studio;

    iget-object p1, p1, Ldev/pritam/prism/Studio;->host:Landroid/app/Activity;

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 164
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Ldev/pritam/prism/Studio$Sample;->brush:Landroid/graphics/Paint;

    .line 165
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Ldev/pritam/prism/Studio$Sample;->key:Landroid/graphics/RectF;

    .line 166
    invoke-static {p2}, Ldev/pritam/prism/Looks;->get(I)[I

    move-result-object p1

    iput-object p1, p0, Ldev/pritam/prism/Studio$Sample;->scheme:[I

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 18

    .line 168
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual/range {p0 .. p0}, Ldev/pritam/prism/Studio$Sample;->getWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual/range {p0 .. p0}, Ldev/pritam/prism/Studio$Sample;->getHeight()I

    move-result v3

    int-to-float v3, v3

    const v4, 0x3c75c28f    # 0.015f

    mul-float/2addr v4, v2

    .line 169
    iget-object v5, v0, Ldev/pritam/prism/Studio$Sample;->brush:Landroid/graphics/Paint;

    const v6, -0xf2f1ed

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v5, v0, Ldev/pritam/prism/Studio$Sample;->key:Landroid/graphics/RectF;

    const/4 v6, 0x0

    invoke-virtual {v5, v6, v6, v2, v3}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object v5, v0, Ldev/pritam/prism/Studio$Sample;->key:Landroid/graphics/RectF;

    const/high16 v6, 0x40800000    # 4.0f

    mul-float/2addr v6, v4

    iget-object v7, v0, Ldev/pritam/prism/Studio$Sample;->brush:Landroid/graphics/Paint;

    invoke-virtual {v1, v5, v6, v6, v7}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 170
    const/4 v6, 0x0

    :goto_2b
    const/4 v7, 0x3

    if-ge v6, v7, :cond_a7

    .line 171
    rsub-int/lit8 v7, v6, 0x8

    .line 172
    const/4 v8, 0x0

    :goto_31
    if-ge v8, v7, :cond_a4

    .line 173
    const v9, 0x3ded9168    # 0.116f

    mul-float/2addr v9, v2

    const v10, 0x3d1374bc    # 0.036f

    mul-float/2addr v10, v2

    int-to-float v11, v8

    int-to-float v12, v6

    const/high16 v13, 0x3f000000    # 0.5f

    mul-float v14, v12, v13

    add-float/2addr v14, v11

    mul-float/2addr v14, v9

    add-float/2addr v10, v14

    const v14, 0x3e947ae1    # 0.29f

    mul-float/2addr v14, v12

    const v15, 0x3db851ec    # 0.09f

    add-float/2addr v14, v15

    mul-float/2addr v14, v3

    .line 174
    iget-object v15, v0, Ldev/pritam/prism/Studio$Sample;->key:Landroid/graphics/RectF;

    mul-float/2addr v13, v4

    add-float v5, v10, v13

    add-float/2addr v10, v9

    sub-float/2addr v10, v13

    const v9, 0x3e70a3d7    # 0.235f

    mul-float/2addr v9, v3

    add-float/2addr v9, v14

    invoke-virtual {v15, v5, v14, v10, v9}, Landroid/graphics/RectF;->set(FFFF)V

    .line 175
    iget-object v5, v0, Ldev/pritam/prism/Studio$Sample;->brush:Landroid/graphics/Paint;

    const v9, -0xd3d1c7

    invoke-virtual {v5, v9}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v5, v0, Ldev/pritam/prism/Studio$Sample;->key:Landroid/graphics/RectF;

    iget-object v9, v0, Ldev/pritam/prism/Studio$Sample;->brush:Landroid/graphics/Paint;

    invoke-virtual {v1, v5, v4, v4, v9}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 176
    iget-object v5, v0, Ldev/pritam/prism/Studio$Sample;->brush:Landroid/graphics/Paint;

    iget-object v9, v0, Ldev/pritam/prism/Studio$Sample;->scheme:[I

    const v10, 0x3ecccccd    # 0.4f

    mul-float/2addr v12, v10

    add-float/2addr v11, v12

    const/high16 v10, 0x41000000    # 8.0f

    div-float/2addr v11, v10

    invoke-static {v9, v11}, Ldev/pritam/prism/Lights;->color([IF)I

    move-result v9

    invoke-virtual {v5, v9}, Landroid/graphics/Paint;->setColor(I)V

    .line 177
    iget-object v5, v0, Ldev/pritam/prism/Studio$Sample;->key:Landroid/graphics/RectF;

    iget-object v9, v0, Ldev/pritam/prism/Studio$Sample;->key:Landroid/graphics/RectF;

    iget v9, v9, Landroid/graphics/RectF;->left:F

    add-float/2addr v9, v4

    iget-object v10, v0, Ldev/pritam/prism/Studio$Sample;->key:Landroid/graphics/RectF;

    iget v10, v10, Landroid/graphics/RectF;->bottom:F

    const v11, 0x3f933333    # 1.15f

    mul-float/2addr v11, v4

    sub-float/2addr v10, v11

    iget-object v11, v0, Ldev/pritam/prism/Studio$Sample;->key:Landroid/graphics/RectF;

    iget v11, v11, Landroid/graphics/RectF;->right:F

    sub-float/2addr v11, v4

    iget-object v12, v0, Ldev/pritam/prism/Studio$Sample;->key:Landroid/graphics/RectF;

    iget v12, v12, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {v5, v9, v10, v11, v12}, Landroid/graphics/RectF;->set(FFFF)V

    .line 178
    iget-object v5, v0, Ldev/pritam/prism/Studio$Sample;->key:Landroid/graphics/RectF;

    iget-object v9, v0, Ldev/pritam/prism/Studio$Sample;->brush:Landroid/graphics/Paint;

    invoke-virtual {v1, v5, v4, v4, v9}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 172
    add-int/lit8 v8, v8, 0x1

    goto :goto_31

    .line 170
    :cond_a4
    add-int/lit8 v6, v6, 0x1

    goto :goto_2b

    .line 181
    :cond_a7
    return-void
.end method
