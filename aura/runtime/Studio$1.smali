.class Ldev/pritam/prism/Studio$1;
.super Ljava/lang/Object;
.source "Studio.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/pritam/prism/Studio;->attach(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$host:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 21
    iput-object p1, p0, Ldev/pritam/prism/Studio$1;->val$host:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$run$0(Landroid/app/Activity;Landroid/view/View;)V
    .registers 3

    .line 31
    :try_start_0
    new-instance p1, Ldev/pritam/prism/Studio;

    invoke-direct {p1, p0}, Ldev/pritam/prism/Studio;-><init>(Landroid/app/Activity;)V

    invoke-virtual {p1}, Ldev/pritam/prism/Studio;->open()V
    :try_end_8
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_8} :catch_9

    goto :goto_14

    :catch_9
    move-exception p1

    const-string p1, "RGB panel unavailable"

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :goto_14
    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    .line 24
    const-string v0, "dev.pritam.prism.studio"

    :try_start_2
    iget-object v1, p0, Ldev/pritam/prism/Studio$1;->val$host:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    .line 25
    iget-object v2, p0, Ldev/pritam/prism/Studio$1;->val$host:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->isFinishing()Z

    move-result v2

    if-nez v2, :cond_cb

    iget-object v2, p0, Ldev/pritam/prism/Studio$1;->val$host:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->isDestroyed()Z

    move-result v2

    if-nez v2, :cond_cb

    invoke-virtual {v1, v0}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_24

    goto/16 :goto_cb

    .line 26
    :cond_24
    new-instance v2, Landroid/widget/TextView;

    iget-object v3, p0, Ldev/pritam/prism/Studio$1;->val$host:Landroid/app/Activity;

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 27
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    const-string v0, "RGB"

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v0, 0x41600000    # 14.0f

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setTextSize(F)V

    sget-object v0, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 28
    const/4 v0, -0x1

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 v0, 0x11

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setGravity(I)V

    const-string v0, "Aura Board RGB lighting"

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 29
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    sget-object v3, Landroid/graphics/drawable/GradientDrawable$Orientation;->TL_BR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v4, -0xa79a01

    const v5, -0x79a601

    const v6, -0x4bb201

    filled-new-array {v4, v5, v6}, [I

    move-result-object v4

    invoke-direct {v0, v3, v4}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 30
    iget-object v3, p0, Ldev/pritam/prism/Studio$1;->val$host:Landroid/app/Activity;

    const/16 v4, 0x12

    invoke-static {v3, v4}, Ldev/pritam/prism/Studio;->dp(Landroid/content/Context;I)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v0, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 31
    iget-object v0, p0, Ldev/pritam/prism/Studio$1;->val$host:Landroid/app/Activity;

    new-instance v3, Ldev/pritam/prism/Studio$1$$ExternalSyntheticLambda0;

    invoke-direct {v3, v0}, Ldev/pritam/prism/Studio$1$$ExternalSyntheticLambda0;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 32
    iget-object v0, p0, Ldev/pritam/prism/Studio$1;->val$host:Landroid/app/Activity;

    const/16 v3, 0x35

    invoke-static {v0, v3}, Ldev/pritam/prism/Studio;->dp(Landroid/content/Context;I)I

    move-result v0

    iget-object v3, p0, Ldev/pritam/prism/Studio$1;->val$host:Landroid/app/Activity;

    const/16 v4, 0x24

    invoke-static {v3, v4}, Ldev/pritam/prism/Studio;->dp(Landroid/content/Context;I)I

    move-result v3

    .line 33
    new-instance v4, Ldev/pritam/prism/Studio$1$1;

    invoke-direct {v4, p0, v1}, Ldev/pritam/prism/Studio$1$1;-><init>(Ldev/pritam/prism/Studio$1;Landroid/view/View;)V

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 42
    iget-object v1, p0, Ldev/pritam/prism/Studio$1;->val$host:Landroid/app/Activity;

    invoke-static {v1, v2, v0, v3}, Ldev/pritam/prism/ToolbarSlot;->place(Ljava/lang/Object;Landroid/view/View;II)Z

    move-result v0

    if-eqz v0, :cond_99

    return-void

    .line 43
    :cond_99
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    iget-object v1, p0, Ldev/pritam/prism/Studio$1;->val$host:Landroid/app/Activity;

    const/16 v3, 0x3e

    invoke-static {v1, v3}, Ldev/pritam/prism/Studio;->dp(Landroid/content/Context;I)I

    move-result v1

    iget-object v3, p0, Ldev/pritam/prism/Studio$1;->val$host:Landroid/app/Activity;

    const/16 v4, 0x2a

    invoke-static {v3, v4}, Ldev/pritam/prism/Studio;->dp(Landroid/content/Context;I)I

    move-result v3

    const v4, 0x800055

    invoke-direct {v0, v1, v3, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 44
    iget-object v1, p0, Ldev/pritam/prism/Studio$1;->val$host:Landroid/app/Activity;

    const/16 v3, 0x10

    invoke-static {v1, v3}, Ldev/pritam/prism/Studio;->dp(Landroid/content/Context;I)I

    move-result v1

    iget-object v3, p0, Ldev/pritam/prism/Studio$1;->val$host:Landroid/app/Activity;

    const/16 v4, 0x40

    invoke-static {v3, v4}, Ldev/pritam/prism/Studio;->dp(Landroid/content/Context;I)I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {v0, v4, v4, v1, v3}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    iget-object v1, p0, Ldev/pritam/prism/Studio$1;->val$host:Landroid/app/Activity;

    invoke-virtual {v1, v2, v0}, Landroid/app/Activity;->addContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_ca
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_ca} :catch_cc

    goto :goto_cd

    .line 25
    :cond_cb
    :goto_cb
    return-void

    .line 45
    :catch_cc
    move-exception v0

    :goto_cd
    nop

    .line 46
    return-void
.end method
