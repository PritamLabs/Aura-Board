.class public final synthetic Ldev/pritam/prism/Studio$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ldev/pritam/prism/Studio;

.field public final synthetic f$1:Landroid/widget/HorizontalScrollView;


# direct methods
.method public synthetic constructor <init>(Ldev/pritam/prism/Studio;Landroid/widget/HorizontalScrollView;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/pritam/prism/Studio$$ExternalSyntheticLambda6;->f$0:Ldev/pritam/prism/Studio;

    iput-object p2, p0, Ldev/pritam/prism/Studio$$ExternalSyntheticLambda6;->f$1:Landroid/widget/HorizontalScrollView;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Ldev/pritam/prism/Studio$$ExternalSyntheticLambda6;->f$0:Ldev/pritam/prism/Studio;

    iget-object v1, p0, Ldev/pritam/prism/Studio$$ExternalSyntheticLambda6;->f$1:Landroid/widget/HorizontalScrollView;

    invoke-virtual {v0, v1}, Ldev/pritam/prism/Studio;->lambda$open$9$dev-pritam-prism-Studio(Landroid/widget/HorizontalScrollView;)V

    return-void
.end method
