.class public final Ldev/pritam/prism/Prism;
.super Landroid/graphics/drawable/Drawable;
.source "Prism.java"

# interfaces
.implements Landroid/view/View$OnAttachStateChangeListener;
.implements Landroid/view/View$OnLayoutChangeListener;
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ldev/pritam/prism/Prism$Key;
    }
.end annotation


# static fields
.field private static final UI:Landroid/os/Handler;

.field private static current:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Ldev/pritam/prism/Prism;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final accent:Ldev/pritam/prism/Accent;

.field private final border:Landroid/graphics/RectF;

.field private breathing:Z

.field private dirty:Z

.field private final dp:F

.field private emojiBottom:I

.field private emojiTop:I


.field private final fallback:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ldev/pritam/prism/Prism$Key;",
            ">;"
        }
    .end annotation
.end field

.field private final glow:Ldev/pritam/prism/Glow;

.field private haptics:Z

.field private final keys:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ldev/pritam/prism/Prism$Key;",
            ">;"
        }
    .end annotation
.end field

.field private lastFrame:J

.field private lastHaptic:J

.field private lastScan:J

.field private media:Z

.field private final observer:Landroid/view/ViewTreeObserver$OnPreDrawListener;

.field private options:[I

.field private final origin:[I

.field private final position:[I

.field private final pulses:Ldev/pritam/prism/Pulses;

.field private final root:Landroid/view/View;

.field private running:Z

.field private sleeping:Z

.field private sweep:Z

.field private visits:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 13
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Ldev/pritam/prism/Prism;->UI:Landroid/os/Handler;

    .line 14
    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Ldev/pritam/prism/Prism;->current:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method private constructor <init>(Landroid/inputmethodservice/InputMethodService;Landroid/view/View;)V
    .registers 5

    .line 85
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 20
    new-instance v0, Ldev/pritam/prism/Accent;

    invoke-direct {v0}, Ldev/pritam/prism/Accent;-><init>()V

    iput-object v0, p0, Ldev/pritam/prism/Prism;->accent:Ldev/pritam/prism/Accent;

    .line 22
    const-wide/16 v0, -0x3e8

    iput-wide v0, p0, Ldev/pritam/prism/Prism;->lastHaptic:J

    .line 28
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ldev/pritam/prism/Prism;->border:Landroid/graphics/RectF;

    .line 29
    const/4 v0, 0x2

    new-array v1, v0, [I

    iput-object v1, p0, Ldev/pritam/prism/Prism;->origin:[I

    new-array v0, v0, [I

    iput-object v0, p0, Ldev/pritam/prism/Prism;->position:[I

    .line 30
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldev/pritam/prism/Prism;->keys:Ljava/util/ArrayList;

    .line 31
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ldev/pritam/prism/Prism;->fallback:Ljava/util/ArrayList;

    .line 34
    const/4 v0, 0x1

    iput-boolean v0, p0, Ldev/pritam/prism/Prism;->dirty:Z

    .line 42
    new-instance v0, Ldev/pritam/prism/Pulses;

    invoke-direct {v0}, Ldev/pritam/prism/Pulses;-><init>()V

    iput-object v0, p0, Ldev/pritam/prism/Prism;->pulses:Ldev/pritam/prism/Pulses;

    .line 43
    new-instance v0, Ldev/pritam/prism/Prism$1;

    invoke-direct {v0, p0}, Ldev/pritam/prism/Prism$1;-><init>(Ldev/pritam/prism/Prism;)V

    iput-object v0, p0, Ldev/pritam/prism/Prism;->observer:Landroid/view/ViewTreeObserver$OnPreDrawListener;

    .line 86

    .line 87
    iput-object p2, p0, Ldev/pritam/prism/Prism;->root:Landroid/view/View;

    invoke-virtual {p2}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    iput p1, p0, Ldev/pritam/prism/Prism;->dp:F

    .line 88
    new-instance p1, Ldev/pritam/prism/Glow;

    iget p2, p0, Ldev/pritam/prism/Prism;->dp:F

    invoke-direct {p1, p2}, Ldev/pritam/prism/Glow;-><init>(F)V

    iput-object p1, p0, Ldev/pritam/prism/Prism;->glow:Ldev/pritam/prism/Glow;

    iget-object p1, p0, Ldev/pritam/prism/Prism;->root:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Ldev/pritam/prism/Studio;->read(Landroid/content/Context;)[I

    move-result-object p1

    iput-object p1, p0, Ldev/pritam/prism/Prism;->options:[I

    .line 89
    return-void
.end method

.method synthetic constructor <init>(Landroid/inputmethodservice/InputMethodService;Landroid/view/View;Ldev/pritam/prism/Prism$1;)V
    .registers 4

    .line 12
    invoke-direct {p0, p1, p2}, Ldev/pritam/prism/Prism;-><init>(Landroid/inputmethodservice/InputMethodService;Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$000(Ldev/pritam/prism/Prism;)Z
    .registers 1

    .line 12
    iget-boolean p0, p0, Ldev/pritam/prism/Prism;->running:Z

    return p0
.end method

.method static synthetic access$100(Ldev/pritam/prism/Prism;)Z
    .registers 1

    .line 12
    iget-boolean p0, p0, Ldev/pritam/prism/Prism;->sleeping:Z

    return p0
.end method

.method static synthetic access$102(Ldev/pritam/prism/Prism;Z)Z
    .registers 2

    .line 12
    iput-boolean p1, p0, Ldev/pritam/prism/Prism;->sleeping:Z

    return p1
.end method

.method static synthetic access$200(Ldev/pritam/prism/Prism;)Landroid/view/View;
    .registers 1

    .line 12
    iget-object p0, p0, Ldev/pritam/prism/Prism;->root:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$300(Ldev/pritam/prism/Prism;)Ldev/pritam/prism/Accent;
    .registers 1

    .line 12
    iget-object p0, p0, Ldev/pritam/prism/Prism;->accent:Ldev/pritam/prism/Accent;

    return-object p0
.end method

.method static synthetic access$400()Landroid/os/Handler;
    .registers 1

    .line 12
    sget-object v0, Ldev/pritam/prism/Prism;->UI:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$500(Ldev/pritam/prism/Prism;J)V
    .registers 3

    .line 12
    invoke-direct {p0, p1, p2}, Ldev/pritam/prism/Prism;->pressed(J)V

    return-void
.end method

.method static synthetic access$600()Ljava/lang/ref/WeakReference;
    .registers 1

    .line 12
    sget-object v0, Ldev/pritam/prism/Prism;->current:Ljava/lang/ref/WeakReference;

    return-object v0
.end method

.method static synthetic access$602(Ljava/lang/ref/WeakReference;)Ljava/lang/ref/WeakReference;
    .registers 1

    .line 12
    sput-object p0, Ldev/pritam/prism/Prism;->current:Ljava/lang/ref/WeakReference;

    return-object p0
.end method

.method static synthetic access$700(Ldev/pritam/prism/Prism;)V
    .registers 1

    .line 12
    invoke-direct {p0}, Ldev/pritam/prism/Prism;->wake()V

    return-void
.end method

.method static synthetic access$800(Ldev/pritam/prism/Prism;)V
    .registers 1

    .line 12
    invoke-direct {p0}, Ldev/pritam/prism/Prism;->dispose()V

    return-void
.end method

.method private cleanRows()V
    .registers 18

    .line 232
    move-object/from16 v0, p0

    iget-object v1, v0, Ldev/pritam/prism/Prism;->keys:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x7

    if-lt v1, v2, :cond_121

    const/16 v2, 0x64

    if-le v1, v2, :cond_11

    goto/16 :goto_121

    .line 233
    :cond_11
    new-array v2, v1, [I

    new-array v3, v1, [I

    new-array v4, v1, [I

    .line 234
    new-array v5, v1, [F

    .line 235
    new-array v6, v1, [F

    .line 236
    nop

    .line 237
    const/4 v7, 0x0

    const/high16 v8, 0x7f800000    # Float.POSITIVE_INFINITY

    move v9, v7

    :goto_20
    const v10, 0x40a66666    # 5.2f

    if-ge v9, v1, :cond_d1

    .line 238
    iget-object v11, v0, Ldev/pritam/prism/Prism;->keys:Ljava/util/ArrayList;

    invoke-virtual {v11, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ldev/pritam/prism/Prism$Key;

    iget-object v11, v11, Ldev/pritam/prism/Prism$Key;->rect:Landroid/graphics/RectF;

    .line 240
    iget-object v12, v0, Ldev/pritam/prism/Prism;->keys:Ljava/util/ArrayList;

    invoke-virtual {v12}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_35
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_80

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ldev/pritam/prism/Prism$Key;

    .line 241
    iget-object v13, v13, Ldev/pritam/prism/Prism$Key;->rect:Landroid/graphics/RectF;

    .line 242
    invoke-virtual {v13}, Landroid/graphics/RectF;->centerY()F

    move-result v14

    invoke-virtual {v11}, Landroid/graphics/RectF;->centerY()F

    move-result v15

    sub-float/2addr v14, v15

    invoke-static {v14}, Ljava/lang/Math;->abs(F)F

    move-result v14

    invoke-virtual {v11}, Landroid/graphics/RectF;->height()F

    move-result v15

    const/high16 v16, 0x3e800000    # 0.25f

    mul-float v15, v15, v16

    cmpl-float v14, v14, v15

    if-lez v14, :cond_5d

    goto :goto_35

    .line 243
    :cond_5d
    invoke-virtual {v13}, Landroid/graphics/RectF;->centerX()F

    move-result v14

    invoke-virtual {v11}, Landroid/graphics/RectF;->centerX()F

    move-result v15

    cmpg-float v14, v14, v15

    if-gez v14, :cond_6f

    aget v14, v3, v9

    add-int/lit8 v14, v14, 0x1

    aput v14, v3, v9

    .line 244
    :cond_6f
    aget v14, v2, v9

    add-int/lit8 v15, v14, 0x1

    aput v15, v2, v9

    invoke-virtual {v13}, Landroid/graphics/RectF;->width()F

    move-result v13

    iget v15, v0, Ldev/pritam/prism/Prism;->dp:F

    mul-float/2addr v15, v10

    add-float/2addr v13, v15

    aput v13, v6, v14

    .line 245
    goto :goto_35

    .line 246
    :cond_80
    aget v10, v2, v9

    invoke-static {v6, v7, v10}, Ljava/util/Arrays;->sort([FII)V

    .line 247
    aget v10, v2, v9

    div-int/lit8 v10, v10, 0x2

    aget v10, v6, v10

    aput v10, v5, v9

    .line 248
    move v10, v7

    :goto_8e
    aget v12, v2, v9

    const v13, 0x3e2e147b    # 0.17f

    if-ge v10, v12, :cond_ae

    aget v12, v6, v10

    aget v14, v5, v9

    sub-float/2addr v12, v14

    invoke-static {v12}, Ljava/lang/Math;->abs(F)F

    move-result v12

    aget v14, v5, v9

    mul-float/2addr v14, v13

    cmpg-float v12, v12, v14

    if-gez v12, :cond_ab

    aget v12, v4, v9

    add-int/lit8 v12, v12, 0x1

    aput v12, v4, v9

    :cond_ab
    add-int/lit8 v10, v10, 0x1

    goto :goto_8e

    .line 249
    :cond_ae
    aget v10, v2, v9

    const/4 v12, 0x6

    if-lt v10, v12, :cond_cd

    aget v10, v4, v9

    if-lt v10, v12, :cond_cd

    aget v10, v5, v9

    iget-object v12, v0, Ldev/pritam/prism/Prism;->root:Landroid/view/View;

    invoke-virtual {v12}, Landroid/view/View;->getWidth()I

    move-result v12

    int-to-float v12, v12

    mul-float/2addr v12, v13

    cmpg-float v10, v10, v12

    if-gez v10, :cond_cd

    .line 250
    invoke-virtual {v11}, Landroid/graphics/RectF;->centerY()F

    move-result v10

    invoke-static {v8, v10}, Ljava/lang/Math;->min(FF)F

    move-result v8

    .line 237
    :cond_cd
    add-int/lit8 v9, v9, 0x1

    goto/16 :goto_20

    .line 252
    :cond_d1
    add-int/lit8 v1, v1, -0x1

    :goto_d3
    if-ltz v1, :cond_120

    .line 253
    iget-object v6, v0, Ldev/pritam/prism/Prism;->keys:Ljava/util/ArrayList;

    invoke-virtual {v6, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ldev/pritam/prism/Prism$Key;

    iget-object v6, v6, Ldev/pritam/prism/Prism$Key;->rect:Landroid/graphics/RectF;

    .line 254
    aget v7, v2, v1

    aget v9, v4, v1

    invoke-virtual {v6}, Landroid/graphics/RectF;->centerY()F

    move-result v11

    invoke-virtual {v6}, Landroid/graphics/RectF;->height()F

    move-result v12

    invoke-static {v7, v9, v11, v8, v12}, Ldev/pritam/prism/Geometry;->isBody(IIFFF)Z

    move-result v7

    if-nez v7, :cond_f7

    iget-object v6, v0, Ldev/pritam/prism/Prism;->keys:Ljava/util/ArrayList;

    invoke-virtual {v6, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_11d

    .line 255
    :cond_f7
    aget v7, v2, v1

    aget v9, v3, v1

    aget v11, v5, v1

    invoke-virtual {v6}, Landroid/graphics/RectF;->width()F

    move-result v12

    iget v13, v0, Ldev/pritam/prism/Prism;->dp:F

    mul-float/2addr v13, v10

    add-float/2addr v12, v13

    invoke-static {v7, v9, v11, v12}, Ldev/pritam/prism/Geometry;->shift(IIFF)F

    move-result v7

    .line 256
    const/4 v9, 0x0

    cmpl-float v11, v7, v9

    if-lez v11, :cond_114

    iget v9, v6, Landroid/graphics/RectF;->left:F

    add-float/2addr v9, v7

    iput v9, v6, Landroid/graphics/RectF;->left:F

    goto :goto_11d

    :cond_114
    cmpg-float v9, v7, v9

    if-gez v9, :cond_11d

    iget v9, v6, Landroid/graphics/RectF;->right:F

    add-float/2addr v9, v7

    iput v9, v6, Landroid/graphics/RectF;->right:F

    .line 252
    :cond_11d
    :goto_11d
    add-int/lit8 v1, v1, -0x1

    goto :goto_d3

    .line 258
    :cond_120
    return-void

    .line 232
    :cond_121
    :goto_121
    iget-object v1, v0, Ldev/pritam/prism/Prism;->keys:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    return-void
.end method

.method private dispose()V
    .registers 2

    .line 110
    invoke-direct {p0}, Ldev/pritam/prism/Prism;->stop()V

    iget-object v0, p0, Ldev/pritam/prism/Prism;->root:Landroid/view/View;

    invoke-virtual {v0, p0}, Landroid/view/View;->removeOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    iget-object v0, p0, Ldev/pritam/prism/Prism;->root:Landroid/view/View;

    invoke-virtual {v0, p0}, Landroid/view/View;->removeOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    return-void
.end method

.method private isGrid()Z
    .registers 14

    .line 210
    iget-object v0, p0, Ldev/pritam/prism/Prism;->keys:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/16 v1, 0x18

    const/4 v2, 0x0

    if-ge v0, v1, :cond_c

    return v2

    .line 211
    :cond_c
    nop

    .line 212
    const/16 v0, 0x11

    new-array v0, v0, [I

    .line 213
    move v1, v2

    move v3, v1

    move v4, v3

    move v5, v4

    :goto_15
    iget-object v6, p0, Ldev/pritam/prism/Prism;->keys:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-ge v1, v6, :cond_8d

    .line 214
    iget-object v6, p0, Ldev/pritam/prism/Prism;->keys:Ljava/util/ArrayList;

    invoke-virtual {v6, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ldev/pritam/prism/Prism$Key;

    iget-object v6, v6, Ldev/pritam/prism/Prism$Key;->rect:Landroid/graphics/RectF;

    .line 215
    invoke-virtual {v6}, Landroid/graphics/RectF;->width()F

    move-result v7

    iget-object v8, p0, Ldev/pritam/prism/Prism;->root:Landroid/view/View;

    invoke-virtual {v8}, Landroid/view/View;->getWidth()I

    move-result v8

    int-to-float v8, v8

    const v9, 0x3e6b851f    # 0.23f

    mul-float/2addr v8, v9

    cmpl-float v7, v7, v8

    const/4 v8, 0x1

    if-ltz v7, :cond_3c

    move v5, v8

    .line 216
    :cond_3c
    nop

    .line 217
    move v7, v2

    move v9, v7

    :goto_3f
    iget-object v10, p0, Ldev/pritam/prism/Prism;->keys:Ljava/util/ArrayList;

    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v10

    if-ge v7, v10, :cond_73

    .line 218
    iget-object v10, p0, Ldev/pritam/prism/Prism;->keys:Ljava/util/ArrayList;

    invoke-virtual {v10, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ldev/pritam/prism/Prism$Key;

    iget-object v10, v10, Ldev/pritam/prism/Prism$Key;->rect:Landroid/graphics/RectF;

    .line 219
    invoke-virtual {v10}, Landroid/graphics/RectF;->centerY()F

    move-result v10

    invoke-virtual {v6}, Landroid/graphics/RectF;->centerY()F

    move-result v11

    sub-float/2addr v10, v11

    invoke-static {v10}, Ljava/lang/Math;->abs(F)F

    move-result v10

    invoke-virtual {v6}, Landroid/graphics/RectF;->height()F

    move-result v11

    const v12, 0x3eae147b    # 0.34f

    mul-float/2addr v11, v12

    cmpg-float v10, v10, v11

    if-gez v10, :cond_70

    .line 220
    if-ge v7, v1, :cond_6e

    move v6, v2

    goto :goto_74

    .line 221
    :cond_6e
    add-int/lit8 v9, v9, 0x1

    .line 217
    :cond_70
    add-int/lit8 v7, v7, 0x1

    goto :goto_3f

    :cond_73
    move v6, v8

    .line 224
    :goto_74
    if-eqz v6, :cond_8a

    const/4 v6, 0x6

    if-lt v9, v6, :cond_8a

    .line 225
    add-int/lit8 v3, v3, 0x1

    .line 226
    const/16 v6, 0x10

    invoke-static {v9, v6}, Ljava/lang/Math;->min(II)I

    move-result v6

    aget v7, v0, v6

    add-int/2addr v7, v8

    aput v7, v0, v6

    invoke-static {v4, v7}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 213
    :cond_8a
    add-int/lit8 v1, v1, 0x1

    goto :goto_15

    .line 229
    :cond_8d
    iget-object v0, p0, Ldev/pritam/prism/Prism;->keys:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-static {v0, v3, v4, v5}, Ldev/pritam/prism/Panel;->grid(IIIZ)Z

    move-result v0

    return v0
.end method

.method private markPanel(Landroid/view/View;)V
    .registers 5

    .line 171
    iget-object v0, p0, Ldev/pritam/prism/Prism;->position:[I

    invoke-virtual {p1, v0}, Landroid/view/View;->getLocationInWindow([I)V

    .line 172
    iget-object v0, p0, Ldev/pritam/prism/Prism;->position:[I

    const/4 v1, 0x1

    aget v0, v0, v1

    iget-object v2, p0, Ldev/pritam/prism/Prism;->origin:[I

    aget v2, v2, v1

    sub-int/2addr v0, v2

    iput v0, p0, Ldev/pritam/prism/Prism;->emojiTop:I

    iget v0, p0, Ldev/pritam/prism/Prism;->emojiTop:I

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v2

    add-int/2addr v0, v2

    iput v0, p0, Ldev/pritam/prism/Prism;->emojiBottom:I

    .line 173
    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    int-to-float p1, p1

    iget v0, p0, Ldev/pritam/prism/Prism;->dp:F

    const/high16 v2, 0x43750000    # 245.0f

    mul-float/2addr v0, v2

    cmpl-float p1, p1, v0

    if-lez p1, :cond_36

    iget p1, p0, Ldev/pritam/prism/Prism;->emojiBottom:I

    const/high16 v0, 0x42300000    # 44.0f

    iget v2, p0, Ldev/pritam/prism/Prism;->dp:F

    mul-float/2addr v2, v0

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v0

    sub-int/2addr p1, v0

    iput p1, p0, Ldev/pritam/prism/Prism;->emojiBottom:I

    .line 174
    :cond_36
    iput-boolean v1, p0, Ldev/pritam/prism/Prism;->media:Z

    .line 175
    return-void
.end method

.method private pause()V
    .registers 3

    .line 37
    const/4 v0, 0x1

    iput-boolean v0, p0, Ldev/pritam/prism/Prism;->sleeping:Z


    .line 38
    sget-object v0, Ldev/pritam/prism/Prism;->UI:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Ldev/pritam/prism/Prism;->root:Landroid/view/View;

    invoke-virtual {v0, p0}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 39
    iget-object v0, p0, Ldev/pritam/prism/Prism;->keys:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Ldev/pritam/prism/Prism;->fallback:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Ldev/pritam/prism/Prism;->pulses:Ldev/pritam/prism/Pulses;

    invoke-virtual {v0}, Ldev/pritam/prism/Pulses;->clear()V

    const-wide/16 v0, -0x7d0

    iput-wide v0, p0, Ldev/pritam/prism/Prism;->lastScan:J

    .line 40
    iget-boolean v0, p0, Ldev/pritam/prism/Prism;->running:Z

    if-eqz v0, :cond_2c

    invoke-virtual {p0}, Ldev/pritam/prism/Prism;->invalidateSelf()V

    .line 41
    :cond_2c
    return-void
.end method

.method private pressed(J)V
    .registers 11

    .line 49
    iget-object v0, p0, Ldev/pritam/prism/Prism;->keys:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    .line 50
    :cond_9
    const/4 v0, 0x0

    move v1, v0

    :goto_b
    iget-object v2, p0, Ldev/pritam/prism/Prism;->keys:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_6f

    .line 51
    iget-object v2, p0, Ldev/pritam/prism/Prism;->keys:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldev/pritam/prism/Prism$Key;

    iget-object v3, v2, Ldev/pritam/prism/Prism$Key;->v:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->isPressed()Z

    move-result v3

    .line 52
    if-eqz v3, :cond_6a

    iget-boolean v4, v2, Ldev/pritam/prism/Prism$Key;->down:Z

    if-nez v4, :cond_6a

    .line 53
    iget-object v4, p0, Ldev/pritam/prism/Prism;->accent:Ldev/pritam/prism/Accent;

    iget-object v4, v4, Ldev/pritam/prism/Accent;->flow:Ldev/pritam/prism/Flow;

    invoke-virtual {v4, p1, p2}, Ldev/pritam/prism/Flow;->tap(J)V

    .line 54
    iget-object v4, p0, Ldev/pritam/prism/Prism;->options:[I

    const/16 v5, 0x9

    aget v4, v4, v5

    if-nez v4, :cond_3e

    iget-object v4, p0, Ldev/pritam/prism/Prism;->options:[I

    aget v4, v4, v0

    const/16 v5, 0x8

    if-ne v4, v5, :cond_4f

    :cond_3e
    iget-object v4, p0, Ldev/pritam/prism/Prism;->pulses:Ldev/pritam/prism/Pulses;

    iget-object v5, v2, Ldev/pritam/prism/Prism$Key;->rect:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->centerX()F

    move-result v5

    iget-object v6, v2, Ldev/pritam/prism/Prism$Key;->rect:Landroid/graphics/RectF;

    invoke-virtual {v6}, Landroid/graphics/RectF;->centerY()F

    move-result v6

    invoke-virtual {v4, v5, v6, p1, p2}, Ldev/pritam/prism/Pulses;->add(FFJ)V

    .line 55
    :cond_4f
    iget-boolean v4, p0, Ldev/pritam/prism/Prism;->haptics:Z

    if-eqz v4, :cond_6a


    iget-wide v4, p0, Ldev/pritam/prism/Prism;->lastHaptic:J

    sub-long v4, p1, v4

    const-wide/16 v6, 0x2d

    cmp-long v4, v4, v6

    if-ltz v4, :cond_6a

    .line 56
    iput-wide p1, p0, Ldev/pritam/prism/Prism;->lastHaptic:J

    iget-object v4, v2, Ldev/pritam/prism/Prism$Key;->v:Landroid/view/View;

    iget v5, v2, Ldev/pritam/prism/Prism$Key;->role:I

    invoke-static {v4, v5}, Ldev/pritam/prism/Accent;->feedback(Landroid/view/View;I)V

    .line 59
    :cond_6a
    iput-boolean v3, v2, Ldev/pritam/prism/Prism$Key;->down:Z

    .line 50
    add-int/lit8 v1, v1, 0x1

    goto :goto_b

    .line 61
    :cond_6f
    return-void
.end method

.method static refresh()V
    .registers 1

    .line 27
    sget-object v0, Ldev/pritam/prism/Prism;->current:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ldev/pritam/prism/Prism;

    if-eqz v0, :cond_d

    invoke-direct {v0}, Ldev/pritam/prism/Prism;->wake()V

    :cond_d
    return-void
.end method

.method private role(Ldev/pritam/prism/Prism$Key;)I
    .registers 6

    .line 24
    iget-object p1, p1, Ldev/pritam/prism/Prism$Key;->rect:Landroid/graphics/RectF;

    .line 25
    invoke-virtual {p1}, Landroid/graphics/RectF;->centerX()F

    move-result v0

    iget-object v1, p0, Ldev/pritam/prism/Prism;->border:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    sub-float/2addr v0, v1

    iget-object v1, p0, Ldev/pritam/prism/Prism;->border:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    div-float/2addr v0, v1

    invoke-virtual {p1}, Landroid/graphics/RectF;->centerY()F

    move-result v1

    iget-object v2, p0, Ldev/pritam/prism/Prism;->border:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    sub-float/2addr v1, v2

    iget-object v2, p0, Ldev/pritam/prism/Prism;->border:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    div-float/2addr v1, v2

    invoke-virtual {p1}, Landroid/graphics/RectF;->width()F

    move-result v2

    iget-object v3, p0, Ldev/pritam/prism/Prism;->border:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v3

    div-float/2addr v2, v3

    invoke-virtual {p1}, Landroid/graphics/RectF;->height()F

    move-result p1

    iget-object v3, p0, Ldev/pritam/prism/Prism;->border:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v3

    div-float/2addr p1, v3

    invoke-static {v0, v1, v2, p1}, Ldev/pritam/prism/Motion;->classify(FFFF)I

    move-result p1

    return p1
.end method

.method private scan(Landroid/view/View;I)V
    .registers 12

    .line 177
    const/4 v0, 0x0

    if-eq p1, v0, :cond_1c9

    iget-boolean v0, p0, Ldev/pritam/prism/Prism;->media:Z

    if-nez v0, :cond_1c9

    iget v0, p0, Ldev/pritam/prism/Prism;->visits:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Ldev/pritam/prism/Prism;->visits:I

    const/16 v2, 0x384

    if-gt v0, v2, :cond_1c9

    const/16 v0, 0x20

    if-gt p2, v0, :cond_1c9

    invoke-virtual {p1}, Landroid/view/View;->isShown()Z

    move-result v0

    if-eqz v0, :cond_1c9

    invoke-virtual {p1}, Landroid/view/View;->getAlpha()F

    move-result v0

    const v3, 0x3dcccccd    # 0.1f

    cmpg-float v0, v0, v3

    if-gez v0, :cond_2b

    goto/16 :goto_1c9

    .line 178
    :cond_2b
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v3

    int-to-float v3, v3

    .line 179
    iget-object v4, p0, Ldev/pritam/prism/Prism;->root:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getWidth()I

    move-result v4

    int-to-float v4, v4

    const v5, 0x3f0ccccd    # 0.55f

    mul-float/2addr v4, v5

    cmpl-float v4, v0, v4

    const/4 v5, -0x1

    if-lez v4, :cond_8e

    const/high16 v4, 0x42be0000    # 95.0f

    iget v6, p0, Ldev/pritam/prism/Prism;->dp:F

    mul-float/2addr v6, v4

    cmpl-float v4, v3, v6

    if-ltz v4, :cond_8e

    instance-of v4, p1, Landroid/view/ViewGroup;

    if-eqz v4, :cond_8e

    .line 180
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v4

    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v4, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    .line 181
    invoke-static {v4}, Ldev/pritam/prism/Panel;->emoji(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_6a

    invoke-direct {p0, p1}, Ldev/pritam/prism/Prism;->markPanel(Landroid/view/View;)V

    return-void

    .line 182
    :cond_6a
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v4

    if-eq v4, v5, :cond_8e

    .line 183
    :try_start_70
    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v6

    invoke-virtual {v4, v6}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object v4

    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v4, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ldev/pritam/prism/Panel;->emoji(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_8d

    invoke-direct {p0, p1}, Ldev/pritam/prism/Prism;->markPanel(Landroid/view/View;)V
    :try_end_8b
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_70 .. :try_end_8b} :catch_8c

    return-void

    .line 184
    :catch_8c
    move-exception v4

    :cond_8d
    nop

    .line 186
    :cond_8e
    const/high16 v4, 0x41880000    # 17.0f

    iget v6, p0, Ldev/pritam/prism/Prism;->dp:F

    mul-float/2addr v6, v4

    cmpl-float v4, v0, v6

    const/4 v6, 0x0

    if-ltz v4, :cond_1ab

    iget-object v4, p0, Ldev/pritam/prism/Prism;->root:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getWidth()I

    move-result v4

    int-to-float v4, v4

    const v7, 0x3f4a3d71    # 0.79f

    mul-float/2addr v4, v7

    cmpg-float v4, v0, v4

    if-gez v4, :cond_1ab

    const/high16 v4, 0x41b80000    # 23.0f

    iget v7, p0, Ldev/pritam/prism/Prism;->dp:F

    mul-float/2addr v7, v4

    cmpl-float v4, v3, v7

    if-ltz v4, :cond_1ab

    const/high16 v4, 0x42de0000    # 111.0f

    iget v7, p0, Ldev/pritam/prism/Prism;->dp:F

    mul-float/2addr v7, v4

    cmpg-float v4, v3, v7

    if-gez v4, :cond_1ab

    .line 187
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v4

    sget-object v7, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v4, v7}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    .line 188
    const-string v7, "softkeyview"

    invoke-virtual {v4, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_e2

    const-string v7, "keyview"

    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_e2

    const-string v7, "keyboardkeyview"

    invoke-virtual {v4, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_e0

    goto :goto_e2

    :cond_e0
    move v4, v6

    goto :goto_e3

    :cond_e2
    :goto_e2
    move v4, v1

    .line 189
    :goto_e3
    if-nez v4, :cond_10e

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v7

    if-eq v7, v5, :cond_10e

    .line 191
    :try_start_eb
    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v7

    invoke-virtual {v5, v7}, Landroid/content/res/Resources;->getResourceEntryName(I)Ljava/lang/String;

    move-result-object v5

    .line 192
    const-string v7, "key_"

    invoke-virtual {v5, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_10a

    const-string v7, "soft_key_"

    invoke-virtual {v5, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4
    :try_end_105
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_eb .. :try_end_105} :catch_10c

    if-eqz v4, :cond_108

    goto :goto_10a

    :cond_108
    move v4, v6

    goto :goto_10b

    :cond_10a
    :goto_10a
    move v4, v1

    .line 193
    :goto_10b
    goto :goto_10e

    :catch_10c
    move-exception v5

    goto :goto_10b

    .line 195
    :cond_10e
    :goto_10e
    if-nez v4, :cond_13d

    iget-object v5, p0, Ldev/pritam/prism/Prism;->root:Landroid/view/View;

    invoke-virtual {v5}, Landroid/view/View;->getWidth()I

    move-result v5

    int-to-float v5, v5

    const v7, 0x3e8f5c29    # 0.28f

    mul-float/2addr v5, v7

    cmpg-float v5, v0, v5

    if-gtz v5, :cond_13d

    const/high16 v5, 0x42ac0000    # 86.0f

    iget v7, p0, Ldev/pritam/prism/Prism;->dp:F

    mul-float/2addr v7, v5

    cmpg-float v5, v3, v7

    if-gtz v5, :cond_13d

    invoke-virtual {p1}, Landroid/view/View;->isClickable()Z

    move-result v5

    if-nez v5, :cond_13b

    instance-of v5, p1, Landroid/view/ViewGroup;

    if-eqz v5, :cond_13b

    move-object v5, p1

    check-cast v5, Landroid/view/ViewGroup;

    invoke-virtual {v5}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v5

    if-nez v5, :cond_13d

    :cond_13b
    move v5, v1

    goto :goto_13e

    :cond_13d
    move v5, v6

    .line 196
    :goto_13e
    if-nez v4, :cond_142

    if-eqz v5, :cond_1ab

    .line 197
    :cond_142
    iget-object p2, p0, Ldev/pritam/prism/Prism;->position:[I

    invoke-virtual {p1, p2}, Landroid/view/View;->getLocationInWindow([I)V

    .line 198
    iget-object p2, p0, Ldev/pritam/prism/Prism;->position:[I

    aget p2, p2, v6

    iget-object v2, p0, Ldev/pritam/prism/Prism;->origin:[I

    aget v2, v2, v6

    sub-int/2addr p2, v2

    int-to-float p2, p2

    iget-object v2, p0, Ldev/pritam/prism/Prism;->position:[I

    aget v2, v2, v1

    iget-object v5, p0, Ldev/pritam/prism/Prism;->origin:[I

    aget v5, v5, v1

    sub-int/2addr v2, v5

    int-to-float v2, v2

    .line 199
    const/high16 v5, -0x40800000    # -1.0f

    cmpl-float v5, p2, v5

    if-ltz v5, :cond_1aa

    add-float/2addr v0, p2

    iget-object v5, p0, Ldev/pritam/prism/Prism;->root:Landroid/view/View;

    invoke-virtual {v5}, Landroid/view/View;->getWidth()I

    move-result v5

    add-int/2addr v5, v1

    int-to-float v5, v5

    cmpg-float v5, v0, v5

    if-gtz v5, :cond_1aa

    const/4 v5, 0x0

    cmpl-float v5, v2, v5

    if-ltz v5, :cond_1aa

    add-float/2addr v3, v2

    iget-object v5, p0, Ldev/pritam/prism/Prism;->root:Landroid/view/View;

    invoke-virtual {v5}, Landroid/view/View;->getHeight()I

    move-result v5

    add-int/2addr v5, v1

    int-to-float v1, v5

    cmpg-float v1, v3, v1

    if-gtz v1, :cond_1aa

    .line 200
    if-eqz v4, :cond_185

    iget-object v1, p0, Ldev/pritam/prism/Prism;->keys:Ljava/util/ArrayList;

    goto :goto_187

    :cond_185
    iget-object v1, p0, Ldev/pritam/prism/Prism;->fallback:Ljava/util/ArrayList;

    :goto_187
    new-instance v4, Ldev/pritam/prism/Prism$Key;

    new-instance v5, Landroid/graphics/RectF;

    iget v6, p0, Ldev/pritam/prism/Prism;->dp:F

    const v7, 0x40266666    # 2.6f

    mul-float/2addr v6, v7

    add-float/2addr p2, v6

    iget v6, p0, Ldev/pritam/prism/Prism;->dp:F

    const v8, 0x404ccccd    # 3.2f

    mul-float/2addr v6, v8

    add-float/2addr v2, v6

    iget v6, p0, Ldev/pritam/prism/Prism;->dp:F

    mul-float/2addr v6, v7

    sub-float/2addr v0, v6

    iget v6, p0, Ldev/pritam/prism/Prism;->dp:F

    mul-float/2addr v6, v8

    sub-float/2addr v3, v6

    invoke-direct {v5, p2, v2, v0, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-direct {v4, p1, v5}, Ldev/pritam/prism/Prism$Key;-><init>(Landroid/view/View;Landroid/graphics/RectF;)V

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 201
    :cond_1aa
    return-void

    .line 204
    :cond_1ab
    instance-of v0, p1, Landroid/view/ViewGroup;

    if-eqz v0, :cond_1c8

    .line 205
    check-cast p1, Landroid/view/ViewGroup;

    .line 206
    nop

    :goto_1b2
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-ge v6, v0, :cond_1c8

    iget v0, p0, Ldev/pritam/prism/Prism;->visits:I

    if-ge v0, v2, :cond_1c8

    invoke-virtual {p1, v6}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    add-int/lit8 v3, p2, 0x1

    invoke-direct {p0, v0, v3}, Ldev/pritam/prism/Prism;->scan(Landroid/view/View;I)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_1b2

    .line 208
    :cond_1c8
    return-void

    .line 177
    :cond_1c9
    :goto_1c9
    return-void
.end method

.method public static start(Landroid/inputmethodservice/InputMethodService;)V
    .registers 3

    .line 70
    sget-object v0, Ldev/pritam/prism/Prism;->UI:Landroid/os/Handler;

    new-instance v1, Ldev/pritam/prism/Prism$2;

    invoke-direct {v1, p0}, Ldev/pritam/prism/Prism$2;-><init>(Landroid/inputmethodservice/InputMethodService;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 84
    return-void
.end method

.method private stop()V
    .registers 3

    .line 105

    .line 106
    sget-object v0, Ldev/pritam/prism/Prism;->UI:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Ldev/pritam/prism/Prism;->keys:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 107
    iget-object v0, p0, Ldev/pritam/prism/Prism;->root:Landroid/view/View;

    invoke-virtual {v0, p0}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    iget-object v0, p0, Ldev/pritam/prism/Prism;->pulses:Ldev/pritam/prism/Pulses;

    invoke-virtual {v0}, Ldev/pritam/prism/Pulses;->clear()V

    .line 108
    iget-boolean v0, p0, Ldev/pritam/prism/Prism;->running:Z

    if-eqz v0, :cond_40

    const/4 v0, 0x0

    iput-boolean v0, p0, Ldev/pritam/prism/Prism;->running:Z

    iget-object v0, p0, Ldev/pritam/prism/Prism;->root:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewTreeObserver;->isAlive()Z

    move-result v0

    if-eqz v0, :cond_37

    iget-object v0, p0, Ldev/pritam/prism/Prism;->root:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    iget-object v1, p0, Ldev/pritam/prism/Prism;->observer:Landroid/view/ViewTreeObserver$OnPreDrawListener;

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    :cond_37
    iget-object v0, p0, Ldev/pritam/prism/Prism;->root:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getOverlay()Landroid/view/ViewOverlay;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewOverlay;->remove(Landroid/graphics/drawable/Drawable;)V

    .line 109
    :cond_40
    return-void
.end method

.method private useRows()V
    .registers 12

    .line 260
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 261
    nop

    .line 262
    iget-object v1, p0, Ldev/pritam/prism/Prism;->fallback:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const v2, 0xf423f

    const/4 v3, -0x1

    :goto_10
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_84

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ldev/pritam/prism/Prism$Key;

    .line 263
    nop

    .line 264
    iget-object v5, p0, Ldev/pritam/prism/Prism;->fallback:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    const/4 v6, 0x0

    :goto_24
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_67

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ldev/pritam/prism/Prism$Key;

    iget-object v8, v4, Ldev/pritam/prism/Prism$Key;->rect:Landroid/graphics/RectF;

    invoke-virtual {v8}, Landroid/graphics/RectF;->centerY()F

    move-result v8

    iget-object v9, v7, Ldev/pritam/prism/Prism$Key;->rect:Landroid/graphics/RectF;

    invoke-virtual {v9}, Landroid/graphics/RectF;->centerY()F

    move-result v9

    sub-float/2addr v8, v9

    invoke-static {v8}, Ljava/lang/Math;->abs(F)F

    move-result v8

    const/high16 v9, 0x40800000    # 4.0f

    iget v10, p0, Ldev/pritam/prism/Prism;->dp:F

    mul-float/2addr v10, v9

    cmpg-float v8, v8, v10

    if-gez v8, :cond_66

    iget-object v8, v4, Ldev/pritam/prism/Prism$Key;->rect:Landroid/graphics/RectF;

    .line 265
    invoke-virtual {v8}, Landroid/graphics/RectF;->height()F

    move-result v8

    iget-object v7, v7, Ldev/pritam/prism/Prism$Key;->rect:Landroid/graphics/RectF;

    invoke-virtual {v7}, Landroid/graphics/RectF;->height()F

    move-result v7

    sub-float/2addr v8, v7

    invoke-static {v8}, Ljava/lang/Math;->abs(F)F

    move-result v7

    const/high16 v8, 0x40c00000    # 6.0f

    iget v9, p0, Ldev/pritam/prism/Prism;->dp:F

    mul-float/2addr v9, v8

    cmpg-float v7, v7, v9

    if-gez v7, :cond_66

    add-int/lit8 v6, v6, 0x1

    .line 264
    :cond_66
    goto :goto_24

    .line 266
    :cond_67
    const/4 v5, 0x6

    if-lt v6, v5, :cond_83

    .line 267
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v5, v4, Ldev/pritam/prism/Prism$Key;->rect:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->centerY()F

    move-result v5

    float-to-int v5, v5

    invoke-static {v2, v5}, Ljava/lang/Math;->min(II)I

    move-result v2

    iget-object v4, v4, Ldev/pritam/prism/Prism$Key;->rect:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    float-to-int v4, v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 269
    :cond_83
    goto :goto_10

    .line 270
    :cond_84
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/16 v4, 0xf

    if-lt v1, v4, :cond_a1

    sub-int/2addr v3, v2

    int-to-float v1, v3

    const/high16 v2, 0x42340000    # 45.0f

    iget v3, p0, Ldev/pritam/prism/Prism;->dp:F

    mul-float/2addr v3, v2

    cmpl-float v1, v1, v3

    if-lez v1, :cond_a1

    iget-object v1, p0, Ldev/pritam/prism/Prism;->keys:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    iget-object v1, p0, Ldev/pritam/prism/Prism;->keys:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 271
    :cond_a1
    return-void
.end method

.method private wake()V
    .registers 7

    .line 91
    iget-object v0, p0, Ldev/pritam/prism/Prism;->root:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-nez v0, :cond_9

    return-void

    .line 92
    :cond_9
    iget-object v0, p0, Ldev/pritam/prism/Prism;->root:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Ldev/pritam/prism/Studio;->read(Landroid/content/Context;)[I

    move-result-object v0

    iput-object v0, p0, Ldev/pritam/prism/Prism;->options:[I

    .line 93
    iget-object v0, p0, Ldev/pritam/prism/Prism;->root:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Ldev/pritam/prism/Studio;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 94
    iget-object v1, p0, Ldev/pritam/prism/Prism;->accent:Ldev/pritam/prism/Accent;

    invoke-virtual {v1, v0}, Ldev/pritam/prism/Accent;->setup(Landroid/content/SharedPreferences;)V

    const-string v1, "space_sweep"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Ldev/pritam/prism/Prism;->sweep:Z

    .line 95
    const-string v1, "idle_breathe"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Ldev/pritam/prism/Prism;->breathing:Z

    .line 96
    const-string v1, "key_feel"

    const/4 v3, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Ldev/pritam/prism/Prism;->haptics:Z

    .line 97
    iget-object v1, p0, Ldev/pritam/prism/Prism;->accent:Ldev/pritam/prism/Accent;

    iget-object v1, v1, Ldev/pritam/prism/Accent;->flow:Ldev/pritam/prism/Flow;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    invoke-virtual {v1, v4, v5}, Ldev/pritam/prism/Flow;->reset(J)V

    .line 98

    .line 99
    iget-object v0, p0, Ldev/pritam/prism/Prism;->options:[I

    aget v0, v0, v3

    const/16 v1, 0xc

    if-eq v0, v1, :cond_62

    iget-object v0, p0, Ldev/pritam/prism/Prism;->options:[I

    const/4 v1, 0x3

    aget v0, v0, v1

    if-nez v0, :cond_70

    :cond_62
    iget-boolean v0, p0, Ldev/pritam/prism/Prism;->haptics:Z

    if-nez v0, :cond_70


    invoke-direct {p0}, Ldev/pritam/prism/Prism;->stop()V

    return-void

    .line 100
    :cond_70
    iget-boolean v0, p0, Ldev/pritam/prism/Prism;->running:Z

    if-nez v0, :cond_8a

    iget-object v0, p0, Ldev/pritam/prism/Prism;->root:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getOverlay()Landroid/view/ViewOverlay;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewOverlay;->add(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Ldev/pritam/prism/Prism;->root:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    iget-object v1, p0, Ldev/pritam/prism/Prism;->observer:Landroid/view/ViewTreeObserver$OnPreDrawListener;

    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    iput-boolean v2, p0, Ldev/pritam/prism/Prism;->running:Z

    .line 101
    :cond_8a
    iput-boolean v3, p0, Ldev/pritam/prism/Prism;->sleeping:Z

    iput-boolean v2, p0, Ldev/pritam/prism/Prism;->dirty:Z

    const-wide/16 v0, -0x7d0

    iput-wide v0, p0, Ldev/pritam/prism/Prism;->lastScan:J

    .line 102
    iget-object v0, p0, Ldev/pritam/prism/Prism;->root:Landroid/view/View;

    invoke-virtual {v0, p0}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    sget-object v0, Ldev/pritam/prism/Prism;->UI:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    sget-object v0, Ldev/pritam/prism/Prism;->UI:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 103
    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .registers 25

    .line 273
    move-object/from16 v0, p0

    iget-boolean v1, v0, Ldev/pritam/prism/Prism;->running:Z

    if-nez v1, :cond_7

    return-void

    .line 274
    :cond_7
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v12

    .line 275
    invoke-virtual/range {p0 .. p0}, Ldev/pritam/prism/Prism;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v1

    invoke-virtual/range {p0 .. p0}, Ldev/pritam/prism/Prism;->getBounds()Landroid/graphics/Rect;

    move-result-object v2

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v2

    .line 276
    int-to-float v3, v1

    const/high16 v4, 0x42000000    # 32.0f

    iget v5, v0, Ldev/pritam/prism/Prism;->dp:F

    mul-float/2addr v5, v4

    cmpg-float v3, v3, v5

    if-ltz v3, :cond_e9

    int-to-float v2, v2

    const/high16 v3, 0x42340000    # 45.0f

    iget v4, v0, Ldev/pritam/prism/Prism;->dp:F

    mul-float/2addr v4, v3

    cmpg-float v2, v2, v4

    if-gez v2, :cond_31

    goto/16 :goto_e9

    .line 278
    :cond_31
    iget-object v2, v0, Ldev/pritam/prism/Prism;->keys:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_e8

    iget-object v2, v0, Ldev/pritam/prism/Prism;->keys:Ljava/util/ArrayList;

    const/4 v14, 0x0

    invoke-virtual {v2, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldev/pritam/prism/Prism$Key;

    iget-object v2, v2, Ldev/pritam/prism/Prism$Key;->v:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->isShown()Z

    move-result v2

    if-nez v2, :cond_4c

    goto/16 :goto_e8

    .line 279
    :cond_4c
    iget-object v2, v0, Ldev/pritam/prism/Prism;->accent:Ldev/pritam/prism/Accent;

    iget-object v3, v0, Ldev/pritam/prism/Prism;->root:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    iget-object v4, v0, Ldev/pritam/prism/Prism;->options:[I

    iget-boolean v7, v0, Ldev/pritam/prism/Prism;->breathing:Z

    move-wide v5, v12

    invoke-virtual/range {v2 .. v7}, Ldev/pritam/prism/Accent;->settings(Landroid/content/Context;[IJZ)[I

    move-result-object v22

    .line 280
    iget-object v2, v0, Ldev/pritam/prism/Prism;->glow:Ldev/pritam/prism/Glow;

    iget-object v4, v0, Ldev/pritam/prism/Prism;->border:Landroid/graphics/RectF;

    iget-object v3, v0, Ldev/pritam/prism/Prism;->keys:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v9

    iget-object v10, v0, Ldev/pritam/prism/Prism;->pulses:Ldev/pritam/prism/Pulses;

    iget-object v3, v0, Ldev/pritam/prism/Prism;->accent:Ldev/pritam/prism/Accent;

    iget-object v11, v3, Ldev/pritam/prism/Accent;->flow:Ldev/pritam/prism/Flow;

    move-object/from16 v3, p1

    move v5, v1

    move-object/from16 v6, v22

    move-wide v7, v12

    invoke-virtual/range {v2 .. v11}, Ldev/pritam/prism/Glow;->begin(Landroid/graphics/Canvas;Landroid/graphics/RectF;I[IJZLdev/pritam/prism/Pulses;Ldev/pritam/prism/Flow;)V

    .line 281
    nop

    :goto_77
    iget-object v1, v0, Ldev/pritam/prism/Prism;->keys:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v14, v1, :cond_e7

    .line 282
    iget-object v1, v0, Ldev/pritam/prism/Prism;->keys:Ljava/util/ArrayList;

    invoke-virtual {v1, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/pritam/prism/Prism$Key;

    iget-object v2, v1, Ldev/pritam/prism/Prism$Key;->v:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->isShown()Z

    move-result v2

    if-nez v2, :cond_90

    goto :goto_e4

    .line 283
    :cond_90
    iget-object v9, v1, Ldev/pritam/prism/Prism$Key;->rect:Landroid/graphics/RectF;

    .line 284
    iget-boolean v2, v1, Ldev/pritam/prism/Prism$Key;->down:Z

    if-eqz v2, :cond_99

    const/high16 v2, 0x3f800000    # 1.0f

    goto :goto_9a

    :cond_99
    const/4 v2, 0x0

    :goto_9a
    move v10, v2

    .line 285
    iget-object v2, v0, Ldev/pritam/prism/Prism;->pulses:Ldev/pritam/prism/Pulses;

    invoke-virtual {v9}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    invoke-virtual {v9}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    iget-object v5, v0, Ldev/pritam/prism/Prism;->border:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->width()F

    move-result v7

    iget-object v5, v0, Ldev/pritam/prism/Prism;->options:[I

    const/4 v6, 0x2

    aget v8, v5, v6

    move-wide v5, v12

    invoke-virtual/range {v2 .. v8}, Ldev/pritam/prism/Pulses;->level(FFJFI)F

    move-result v2

    invoke-static {v10, v2}, Ljava/lang/Math;->max(FF)F

    move-result v20

    .line 286
    iget-object v15, v0, Ldev/pritam/prism/Prism;->glow:Ldev/pritam/prism/Glow;

    iget-object v2, v0, Ldev/pritam/prism/Prism;->border:Landroid/graphics/RectF;

    move-object/from16 v16, p1

    move-object/from16 v17, v2

    move-object/from16 v18, v9

    move/from16 v19, v14

    invoke-virtual/range {v15 .. v20}, Ldev/pritam/prism/Glow;->key(Landroid/graphics/Canvas;Landroid/graphics/RectF;Landroid/graphics/RectF;IF)V

    .line 287
    iget v1, v1, Ldev/pritam/prism/Prism$Key;->role:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_e4

    iget-object v15, v0, Ldev/pritam/prism/Prism;->accent:Ldev/pritam/prism/Accent;

    iget v1, v0, Ldev/pritam/prism/Prism;->dp:F

    iget-boolean v2, v0, Ldev/pritam/prism/Prism;->sweep:Z

    iget-object v3, v0, Ldev/pritam/prism/Prism;->glow:Ldev/pritam/prism/Glow;

    move-object/from16 v16, p1

    move-object/from16 v17, v9

    move/from16 v18, v1

    move-object/from16 v19, v22

    move/from16 v20, v2

    move-object/from16 v21, v3

    invoke-virtual/range {v15 .. v21}, Ldev/pritam/prism/Accent;->space(Landroid/graphics/Canvas;Landroid/graphics/RectF;F[IZLdev/pritam/prism/Glow;)V

    .line 281
    :cond_e4
    :goto_e4
    add-int/lit8 v14, v14, 0x1

    goto :goto_77

    .line 289
    :cond_e7
    return-void

    .line 278
    :cond_e8
    :goto_e8
    return-void

    .line 276
    :cond_e9
    :goto_e9
    return-void
.end method

.method public getOpacity()I
    .registers 2

    .line 290
    const/4 v0, -0x3

    return v0
.end method

.method public onLayoutChange(Landroid/view/View;IIIIIIII)V
    .registers 10

    .line 114
    sub-int/2addr p4, p2

    sub-int/2addr p8, p6

    if-ne p4, p8, :cond_e

    sub-int/2addr p5, p3

    sub-int/2addr p9, p7

    if-eq p5, p9, :cond_9

    goto :goto_e

    :cond_9
    const-wide/16 p1, -0x7d0

    iput-wide p1, p0, Ldev/pritam/prism/Prism;->lastScan:J

    goto :goto_11

    :cond_e
    :goto_e
    invoke-direct {p0}, Ldev/pritam/prism/Prism;->wake()V

    .line 115
    :goto_11
    return-void
.end method

.method public onViewAttachedToWindow(Landroid/view/View;)V
    .registers 2

    .line 111
    invoke-direct {p0}, Ldev/pritam/prism/Prism;->wake()V

    return-void
.end method

.method public onViewDetachedFromWindow(Landroid/view/View;)V
    .registers 2

    .line 112
    invoke-direct {p0}, Ldev/pritam/prism/Prism;->stop()V

    return-void
.end method

.method public run()V
    .registers 16

    .line 117
    iget-boolean v0, p0, Ldev/pritam/prism/Prism;->running:Z

    if-nez v0, :cond_5

    return-void

    .line 119
    :cond_5
    :try_start_5
    iget-object v0, p0, Ldev/pritam/prism/Prism;->root:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-nez v0, :cond_11

    invoke-direct {p0}, Ldev/pritam/prism/Prism;->stop()V

    return-void

    .line 120
    :cond_11
    iget-object v0, p0, Ldev/pritam/prism/Prism;->root:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->isShown()Z

    move-result v0

    if-eqz v0, :cond_2a0

    iget-object v0, p0, Ldev/pritam/prism/Prism;->root:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getWindowVisibility()I

    move-result v0

    if-nez v0, :cond_2a0

    iget-object v0, p0, Ldev/pritam/prism/Prism;->root:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    if-eqz v0, :cond_2a0

    iget-object v0, p0, Ldev/pritam/prism/Prism;->root:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    if-nez v0, :cond_33

    goto/16 :goto_2a0

    .line 123
    :cond_33
    iget-object v0, p0, Ldev/pritam/prism/Prism;->root:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    iget-object v1, p0, Ldev/pritam/prism/Prism;->root:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v1

    .line 124
    invoke-virtual {p0}, Ldev/pritam/prism/Prism;->getBounds()Landroid/graphics/Rect;

    move-result-object v2

    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v2

    const-wide/16 v3, -0x7d0

    const/4 v5, 0x0

    if-ne v2, v0, :cond_56

    invoke-virtual {p0}, Ldev/pritam/prism/Prism;->getBounds()Landroid/graphics/Rect;

    move-result-object v2

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v2

    if-eq v2, v1, :cond_5b

    .line 125
    :cond_56
    invoke-virtual {p0, v5, v5, v0, v1}, Ldev/pritam/prism/Prism;->setBounds(IIII)V

    .line 127
    iput-wide v3, p0, Ldev/pritam/prism/Prism;->lastScan:J

    .line 129
    :cond_5b
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    .line 130
    iget-wide v8, p0, Ldev/pritam/prism/Prism;->lastFrame:J

    sub-long v8, v6, v8

    iget-object v2, p0, Ldev/pritam/prism/Prism;->accent:Ldev/pritam/prism/Accent;

    iget-boolean v2, v2, Ldev/pritam/prism/Accent;->saver:Z

    if-eqz v2, :cond_76

    iget-object v2, p0, Ldev/pritam/prism/Prism;->accent:Ldev/pritam/prism/Accent;

    iget v2, v2, Ldev/pritam/prism/Accent;->power:F

    const/high16 v10, 0x3f800000    # 1.0f

    cmpg-float v2, v2, v10

    if-gez v2, :cond_76

    const/16 v2, 0x2c

    goto :goto_78

    :cond_76
    const/16 v2, 0x16

    :goto_78
    int-to-long v10, v2

    cmp-long v2, v8, v10

    if-gez v2, :cond_8b

    iget-wide v8, p0, Ldev/pritam/prism/Prism;->lastScan:J

    const-wide/16 v10, 0x0

    cmp-long v2, v8, v10

    if-ltz v2, :cond_8b

    iget-object v0, p0, Ldev/pritam/prism/Prism;->root:Landroid/view/View;

    invoke-virtual {v0, p0}, Landroid/view/View;->postOnAnimation(Ljava/lang/Runnable;)V

    return-void

    .line 131
    :cond_8b
    iput-wide v6, p0, Ldev/pritam/prism/Prism;->lastFrame:J

    .line 132
    iget-object v2, p0, Ldev/pritam/prism/Prism;->keys:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_a7

    iget-object v2, p0, Ldev/pritam/prism/Prism;->keys:Ljava/util/ArrayList;

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ldev/pritam/prism/Prism$Key;

    iget-object v2, v2, Ldev/pritam/prism/Prism$Key;->v:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->isShown()Z

    move-result v2

    if-nez v2, :cond_a7

    iput-wide v3, p0, Ldev/pritam/prism/Prism;->lastScan:J

    .line 133
    :cond_a7
    iget-wide v2, p0, Ldev/pritam/prism/Prism;->lastScan:J

    sub-long v2, v6, v2

    const/4 v4, 0x0

    if-eqz v4, :cond_b4

    const/16 v4, 0x5a

    goto :goto_c1

    :cond_b4
    iget-object v4, p0, Ldev/pritam/prism/Prism;->keys:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_bf

    const/16 v4, 0xdc

    goto :goto_c1

    :cond_bf
    const/16 v4, 0x320

    :goto_c1
    int-to-long v8, v4

    cmp-long v2, v2, v8

    const/4 v3, 0x1

    if-lez v2, :cond_228

    .line 134
    iput-boolean v3, p0, Ldev/pritam/prism/Prism;->dirty:Z

    new-instance v2, Ljava/util/ArrayList;

    iget-object v4, p0, Ldev/pritam/prism/Prism;->keys:Ljava/util/ArrayList;

    invoke-direct {v2, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 135
    iget-object v4, p0, Ldev/pritam/prism/Prism;->root:Landroid/view/View;

    iget-object v8, p0, Ldev/pritam/prism/Prism;->origin:[I

    invoke-virtual {v4, v8}, Landroid/view/View;->getLocationInWindow([I)V

    .line 136
    iput v1, p0, Ldev/pritam/prism/Prism;->emojiTop:I

    iput v5, p0, Ldev/pritam/prism/Prism;->emojiBottom:I

    iput-boolean v5, p0, Ldev/pritam/prism/Prism;->media:Z

    iput v5, p0, Ldev/pritam/prism/Prism;->visits:I

    iget-object v4, p0, Ldev/pritam/prism/Prism;->keys:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->clear()V

    iget-object v4, p0, Ldev/pritam/prism/Prism;->fallback:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->clear()V

    iget-object v4, p0, Ldev/pritam/prism/Prism;->root:Landroid/view/View;

    invoke-direct {p0, v4, v5}, Ldev/pritam/prism/Prism;->scan(Landroid/view/View;I)V

    iput-wide v6, p0, Ldev/pritam/prism/Prism;->lastScan:J

    .line 137
    iget-object v4, p0, Ldev/pritam/prism/Prism;->keys:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v8, 0x7

    if-ge v4, v8, :cond_106

    iget-object v4, p0, Ldev/pritam/prism/Prism;->fallback:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/16 v9, 0xf

    if-lt v4, v9, :cond_106

    invoke-direct {p0}, Ldev/pritam/prism/Prism;->useRows()V

    .line 138
    :cond_106
    iget-object v4, p0, Ldev/pritam/prism/Prism;->fallback:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->clear()V

    .line 139
    invoke-direct {p0}, Ldev/pritam/prism/Prism;->cleanRows()V

    .line 140
    invoke-direct {p0}, Ldev/pritam/prism/Prism;->isGrid()Z

    move-result v4

    .line 141
    if-eqz v4, :cond_17c

    iget-boolean v9, p0, Ldev/pritam/prism/Prism;->media:Z

    if-nez v9, :cond_17c

    .line 142
    iget-object v9, p0, Ldev/pritam/prism/Prism;->keys:Ljava/util/ArrayList;

    invoke-virtual {v9}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_11e
    :goto_11e
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_17c

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ldev/pritam/prism/Prism$Key;

    .line 143
    iget-object v10, v10, Ldev/pritam/prism/Prism$Key;->rect:Landroid/graphics/RectF;

    .line 144
    invoke-virtual {v10}, Landroid/graphics/RectF;->width()F

    move-result v11

    int-to-float v12, v0

    const v13, 0x3e28f5c3    # 0.165f

    mul-float/2addr v13, v12

    cmpl-float v11, v11, v13

    if-gtz v11, :cond_11e

    invoke-virtual {v10}, Landroid/graphics/RectF;->width()F

    move-result v11

    const v13, 0x3d851eb8    # 0.065f

    mul-float/2addr v12, v13

    cmpg-float v11, v11, v12

    if-ltz v11, :cond_11e

    invoke-virtual {v10}, Landroid/graphics/RectF;->height()F

    move-result v11

    invoke-virtual {v10}, Landroid/graphics/RectF;->width()F

    move-result v12

    const/high16 v13, 0x3fc00000    # 1.5f

    mul-float/2addr v12, v13

    cmpl-float v11, v11, v12

    if-lez v11, :cond_155

    goto :goto_11e

    .line 145
    :cond_155
    iget v11, p0, Ldev/pritam/prism/Prism;->emojiTop:I

    iget v12, v10, Landroid/graphics/RectF;->top:F

    iget v13, p0, Ldev/pritam/prism/Prism;->dp:F

    const/high16 v14, 0x40400000    # 3.0f

    mul-float/2addr v13, v14

    sub-float/2addr v12, v13

    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v12

    invoke-static {v11, v12}, Ljava/lang/Math;->min(II)I

    move-result v11

    iput v11, p0, Ldev/pritam/prism/Prism;->emojiTop:I

    .line 146
    iget v11, p0, Ldev/pritam/prism/Prism;->emojiBottom:I

    iget v10, v10, Landroid/graphics/RectF;->bottom:F

    iget v12, p0, Ldev/pritam/prism/Prism;->dp:F

    mul-float/2addr v12, v14

    add-float/2addr v10, v12

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v10

    invoke-static {v11, v10}, Ljava/lang/Math;->max(II)I

    move-result v10

    iput v10, p0, Ldev/pritam/prism/Prism;->emojiBottom:I
    :try_end_17b
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_17b} :catch_2a4

    .line 147
    goto :goto_11e

    .line 149
    :cond_17c
    :try_start_199
    nop

    .line 151
    iget-boolean v0, p0, Ldev/pritam/prism/Prism;->media:Z

    if-nez v0, :cond_1ad

    iget-object v0, p0, Ldev/pritam/prism/Prism;->keys:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lt v0, v8, :cond_1ad

    if-eqz v4, :cond_1b7

    :cond_1ad
    iget-object v0, p0, Ldev/pritam/prism/Prism;->keys:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Ldev/pritam/prism/Prism;->pulses:Ldev/pritam/prism/Pulses;

    invoke-virtual {v0}, Ldev/pritam/prism/Pulses;->clear()V

    .line 152
    :cond_1b7
    iget-object v0, p0, Ldev/pritam/prism/Prism;->keys:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_228

    .line 153
    iget-object v0, p0, Ldev/pritam/prism/Prism;->border:Landroid/graphics/RectF;

    iget-object v1, p0, Ldev/pritam/prism/Prism;->keys:Ljava/util/ArrayList;

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/pritam/prism/Prism$Key;

    iget-object v1, v1, Ldev/pritam/prism/Prism$Key;->rect:Landroid/graphics/RectF;

    invoke-virtual {v0, v1}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 154
    iget-object v0, p0, Ldev/pritam/prism/Prism;->keys:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1d4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_202

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/pritam/prism/Prism$Key;

    .line 155
    iget-object v4, p0, Ldev/pritam/prism/Prism;->border:Landroid/graphics/RectF;

    iget-object v8, v1, Ldev/pritam/prism/Prism$Key;->rect:Landroid/graphics/RectF;

    invoke-virtual {v4, v8}, Landroid/graphics/RectF;->union(Landroid/graphics/RectF;)V

    .line 156
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_1eb
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_201

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ldev/pritam/prism/Prism$Key;

    iget-object v9, v1, Ldev/pritam/prism/Prism$Key;->v:Landroid/view/View;

    iget-object v10, v8, Ldev/pritam/prism/Prism$Key;->v:Landroid/view/View;

    if-ne v9, v10, :cond_1eb

    iget-boolean v4, v8, Ldev/pritam/prism/Prism$Key;->down:Z

    iput-boolean v4, v1, Ldev/pritam/prism/Prism$Key;->down:Z

    .line 157
    :cond_201
    goto :goto_1d4

    .line 158
    :cond_202
    iget-object v0, p0, Ldev/pritam/prism/Prism;->border:Landroid/graphics/RectF;

    iget v1, p0, Ldev/pritam/prism/Prism;->dp:F

    const/high16 v2, -0x40000000    # -2.0f

    mul-float/2addr v1, v2

    iget v4, p0, Ldev/pritam/prism/Prism;->dp:F

    mul-float/2addr v4, v2

    invoke-virtual {v0, v1, v4}, Landroid/graphics/RectF;->inset(FF)V

    iget-object v0, p0, Ldev/pritam/prism/Prism;->keys:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_215
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_228

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldev/pritam/prism/Prism$Key;

    invoke-direct {p0, v1}, Ldev/pritam/prism/Prism;->role(Ldev/pritam/prism/Prism$Key;)I

    move-result v2

    iput v2, v1, Ldev/pritam/prism/Prism$Key;->role:I

    goto :goto_215

    .line 161
    :cond_228
    iget-object v0, p0, Ldev/pritam/prism/Prism;->options:[I

    aget v0, v0, v5

    const/16 v1, 0xc

    if-eq v0, v1, :cond_257

    iget-object v0, p0, Ldev/pritam/prism/Prism;->options:[I

    const/4 v1, 0x3

    aget v0, v0, v1

    if-eqz v0, :cond_257

    iget-object v0, p0, Ldev/pritam/prism/Prism;->options:[I

    aget v0, v0, v5

    const/16 v1, 0x9

    if-eq v0, v1, :cond_247

    iget-object v0, p0, Ldev/pritam/prism/Prism;->options:[I

    aget v0, v0, v5

    const/16 v2, 0xb

    if-ne v0, v2, :cond_256

    :cond_247
    iget-object v0, p0, Ldev/pritam/prism/Prism;->options:[I

    aget v0, v0, v1

    if-nez v0, :cond_256

    iget-boolean v0, p0, Ldev/pritam/prism/Prism;->sweep:Z

    if-nez v0, :cond_256

    iget-boolean v0, p0, Ldev/pritam/prism/Prism;->breathing:Z

    if-nez v0, :cond_256

    goto :goto_257

    :cond_256
    move v3, v5

    .line 162
    :cond_257
    :goto_257
    if-nez v3, :cond_264

    iget-object v0, p0, Ldev/pritam/prism/Prism;->keys:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_264

    invoke-direct {p0, v6, v7}, Ldev/pritam/prism/Prism;->pressed(J)V

    .line 163
    :cond_264
    iget-boolean v0, p0, Ldev/pritam/prism/Prism;->dirty:Z

    if-nez v0, :cond_272

    if-nez v3, :cond_275

    iget-object v0, p0, Ldev/pritam/prism/Prism;->keys:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_275

    :cond_272
    invoke-virtual {p0}, Ldev/pritam/prism/Prism;->invalidateSelf()V

    .line 164
    :cond_275
    iput-boolean v5, p0, Ldev/pritam/prism/Prism;->dirty:Z

    .line 165
    iget-object v0, p0, Ldev/pritam/prism/Prism;->keys:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_290

    sget-object v0, Ldev/pritam/prism/Prism;->UI:Landroid/os/Handler;

    const/4 v1, 0x0

    if-eqz v1, :cond_28a

    const-wide/16 v1, 0x7d

    goto :goto_28c

    :cond_28a
    const-wide/16 v1, 0x12c

    :goto_28c
    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_29f

    .line 166
    :cond_290
    if-eqz v3, :cond_29a

    sget-object v0, Ldev/pritam/prism/Prism;->UI:Landroid/os/Handler;

    const-wide/16 v1, 0x190

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_29f

    .line 167
    :cond_29a
    iget-object v0, p0, Ldev/pritam/prism/Prism;->root:Landroid/view/View;

    invoke-virtual {v0, p0}, Landroid/view/View;->postOnAnimation(Ljava/lang/Runnable;)V

    .line 168
    :goto_29f
    goto :goto_2a8

    .line 121
    :cond_2a0
    :goto_2a0
    invoke-direct {p0}, Ldev/pritam/prism/Prism;->pause()V
    :try_end_2a3
    .catch Ljava/lang/RuntimeException; {:try_start_199 .. :try_end_2a3} :catch_2a4

    return-void

    .line 168
    :catch_2a4
    move-exception v0

    invoke-direct {p0}, Ldev/pritam/prism/Prism;->stop()V

    .line 169
    :goto_2a8
    return-void
.end method

.method public setAlpha(I)V
    .registers 2

    .line 291
    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .registers 2

    .line 292
    return-void
.end method
