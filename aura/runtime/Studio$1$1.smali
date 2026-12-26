.class Ldev/pritam/prism/Studio$1$1;
.super Ljava/lang/Object;
.source "Studio.java"

# interfaces
.implements Landroid/view/View$OnAttachStateChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ldev/pritam/prism/Studio$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ldev/pritam/prism/Studio$1;

.field final synthetic val$decor:Landroid/view/View;


# direct methods
.method constructor <init>(Ldev/pritam/prism/Studio$1;Landroid/view/View;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 33
    iput-object p1, p0, Ldev/pritam/prism/Studio$1$1;->this$0:Ldev/pritam/prism/Studio$1;

    iput-object p2, p0, Ldev/pritam/prism/Studio$1$1;->val$decor:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$onViewDetachedFromWindow$0(Landroid/app/Activity;Landroid/view/View;)V
    .registers 3

    .line 37
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1d

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_1d

    invoke-virtual {p1}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 38
    const-string v0, "dev.pritam.prism.studio"

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p1

    if-nez p1, :cond_1d

    invoke-static {p0}, Ldev/pritam/prism/Studio;->attach(Landroid/app/Activity;)V

    .line 39
    :cond_1d
    return-void
.end method


# virtual methods
.method public onViewAttachedToWindow(Landroid/view/View;)V
    .registers 2

    .line 34
    return-void
.end method

.method public onViewDetachedFromWindow(Landroid/view/View;)V
    .registers 5

    .line 36
    iget-object p1, p0, Ldev/pritam/prism/Studio$1$1;->val$decor:Landroid/view/View;

    iget-object v0, p0, Ldev/pritam/prism/Studio$1$1;->this$0:Ldev/pritam/prism/Studio$1;

    iget-object v0, v0, Ldev/pritam/prism/Studio$1;->val$host:Landroid/app/Activity;

    iget-object v1, p0, Ldev/pritam/prism/Studio$1$1;->val$decor:Landroid/view/View;

    new-instance v2, Ldev/pritam/prism/Studio$1$1$$ExternalSyntheticLambda0;

    invoke-direct {v2, v0, v1}, Ldev/pritam/prism/Studio$1$1$$ExternalSyntheticLambda0;-><init>(Landroid/app/Activity;Landroid/view/View;)V

    invoke-virtual {p1, v2}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 40
    return-void
.end method
