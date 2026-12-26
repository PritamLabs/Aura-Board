.class public final synthetic Ldev/pritam/prism/Studio$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Ldev/pritam/prism/Studio;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Ldev/pritam/prism/Studio;I)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldev/pritam/prism/Studio$$ExternalSyntheticLambda5;->f$0:Ldev/pritam/prism/Studio;

    iput p2, p0, Ldev/pritam/prism/Studio$$ExternalSyntheticLambda5;->f$1:I

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    .line 0
    iget-object v0, p0, Ldev/pritam/prism/Studio$$ExternalSyntheticLambda5;->f$0:Ldev/pritam/prism/Studio;

    iget v1, p0, Ldev/pritam/prism/Studio$$ExternalSyntheticLambda5;->f$1:I

    invoke-virtual {v0, v1, p1}, Ldev/pritam/prism/Studio;->lambda$open$8$dev-pritam-prism-Studio(ILandroid/view/View;)V

    return-void
.end method
